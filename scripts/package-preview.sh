#!/bin/bash
# Build an ad-hoc-signed Apple Silicon preview without a developer certificate.
set -euo pipefail

project_dir="$(cd "$(dirname "$0")/.." && pwd)"
output_dir="${1:-$project_dir/build/preview}"
mkdir -p "$output_dir"
output_dir="$(cd "$output_dir" && pwd)"
derived_data="${JUSTSAYIT_DERIVED_DATA_PATH:-$project_dir/DerivedData}"

cd "$project_dir"
source_revision="$(git rev-parse HEAD)"
if ! git diff --quiet "$source_revision" --; then
    echo "Commit tracked source changes before packaging a preview." >&2
    exit 1
fi

xcodebuild -project Fluid.xcodeproj -scheme Fluid -configuration Release \
    -destination 'platform=macOS,arch=arm64' -derivedDataPath "$derived_data" \
    ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO build

app="$derived_data/Build/Products/Release/Just Say It.app"
helper="$app/Contents/Helpers/fv-serve"
frameworks="$app/Contents/Frameworks"
transcribe="$frameworks/CTranscribe.framework"

test -x "$app/Contents/MacOS/Just Say It"
test -x "$helper"

# The binary Swift package has copies in place of the framework's normal symlinks.
test -f "$transcribe/Versions/A/CTranscribe"
test -d "$transcribe/Versions/A/Resources"
staging="$(mktemp -d "$derived_data/preview-staging.XXXXXX")"
normalized="$staging/CTranscribe.framework"
mkdir -p "$normalized/Versions"
ditto "$transcribe/Versions/A" "$normalized/Versions/A"
ln -s A "$normalized/Versions/Current"
for item in CTranscribe Resources Headers Modules PrivateHeaders; do
    if [ -e "$normalized/Versions/A/$item" ]; then
        ln -s "Versions/Current/$item" "$normalized/$item"
    fi
done
codesign --force --sign - "$normalized"
codesign --verify --strict "$normalized"
mv "$transcribe" "$staging/original.framework"
mv "$normalized" "$transcribe"

for framework in "$frameworks"/*.framework; do
    codesign --force --sign - "$framework"
done
for library in "$frameworks"/*.dylib; do
    if [ -f "$library" ] && [ ! -L "$library" ]; then
        codesign --force --sign - "$library"
    fi
done
cp LICENSE "$app/Contents/Resources/JustSayIt-LICENSE.txt"
printf 'Repository source snapshot: Just-Say-It-source.tar.gz beside this app in the preview ZIP.\nRevision: %s\nUpstream: https://github.com/altic-dev/FluidVoice\n' \
    "$source_revision" > "$app/Contents/Resources/JustSayIt-SOURCE.txt"
codesign --force --sign - "$helper"
codesign --force --sign - --entitlements Fluid.entitlements "$app"
codesign --verify --deep --strict "$app"

test "$(plutil -extract CFBundleIdentifier raw "$app/Contents/Info.plist")" = com.kierantrestain.justsayit
test "$(lipo -archs "$app/Contents/MacOS/Just Say It")" = arm64
"$helper" --help >/dev/null

archive="$output_dir/Just-Say-It-macOS-arm64.zip"
# Leave Finder metadata out so the extracted app retains its verifiable signature.
staged_archive="$staging/Just-Say-It-macOS-arm64.zip"
mkdir "$staging/package"
ditto "$app" "$staging/package/Just Say It.app"
git archive --format=tar.gz --prefix=Just-Say-It-source/ \
    -o "$staging/package/Just-Say-It-source.tar.gz" "$source_revision"
ditto -c -k --norsrc --noextattr "$staging/package" "$staged_archive"
ditto -x -k "$staged_archive" "$staging/unpacked"
codesign --verify --deep --strict "$staging/unpacked/Just Say It.app"
cmp "$staging/package/Just-Say-It-source.tar.gz" "$staging/unpacked/Just-Say-It-source.tar.gz"
mv -f "$staged_archive" "$archive"
printf '%s\n' "$archive"
