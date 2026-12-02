# Commercial licence audit

**Release clearance: NO.** The checks below apply to the candidate source tree. A verified commercial package and complete release-specific inventory are pending.

## Candidate and evidence

- Default branch and PR base `main` at [`0c3253299f7194f068f1b5a806bb435dfef38ac0`](https://github.com/kierantrestain/Justsayit/tree/0c3253299f7194f068f1b5a806bb435dfef38ac0).
- Compliance candidate inspected at [`1ba5d5b51c1d0cfeec2cd8f6a9cdab7f542e2d1c`](https://github.com/kierantrestain/Justsayit/tree/1ba5d5b51c1d0cfeec2cd8f6a9cdab7f542e2d1c), [PR #1](https://github.com/kierantrestain/Justsayit/pull/1).
- Candidate source version `1.6.13`.
- [Earlier release audit](COMMERCIAL-RELEASE-AUDIT.md) and [product licensing policy](PRODUCT-LICENSING.md).

[GPL-3.0](LICENSE), [Swift pins](Package.resolved), [vendored WebRTC notices](Vendor/WebRTCAudioProcessing/Notices), and [preview packaging](scripts/package-preview.sh). The package script places a same-revision repository source archive beside the signed app in the preview ZIP. The pinned Swift licence evidence is recorded below.

## Commercial distribution permissions

| Hosted SaaS | Paid licence | Private deployment | White-label | Required notices | Overall |
| --- | --- | --- | --- | --- | --- |
| NO | NO | NO | NO | NO | NO |

Engineering must establish exact buildable source and bundled notices for the CTranscribe v0.1.2 XCFramework, its bundled libraries and other shipped Swift/native components, and verify model/asset rights. Verify all source and required build/install materials can be obtained by recipients, then test the package and any applicable installation information on macOS.

[Swift CycloneDX lockfile inventory](sbom.swift-lock.cdx.json) records 38 Swift pins and the separately downloaded CTranscribe XCFramework. The final binary link set and bundled assets require release reconciliation.

## Pinned Swift licence evidence

This table records licence texts retrievable at each exact Swift pin. Bundled notices, embedded dependencies and binary source closure require separate verification.

| Package | Version | Revision | Upstream licence |
| --- | --- | --- | --- |
| appupdater | 1.1.1 | [1b6016970048](https://github.com/mxcl/AppUpdater/tree/1b60169700489f16cfbe2feb6b1e32ca5c9464b8) | [LICENSE.md](https://raw.githubusercontent.com/mxcl/AppUpdater/1b60169700489f16cfbe2feb6b1e32ca5c9464b8/LICENSE.md) |
| async-http-client | 1.37.0 | [d2dfb39bcb0f](https://github.com/swift-server/async-http-client/tree/d2dfb39bcb0fafd1834ec6e6334c1755360f856e) | [LICENSE.txt](https://raw.githubusercontent.com/swift-server/async-http-client/d2dfb39bcb0fafd1834ec6e6334c1755360f856e/LICENSE.txt) |
| dynamicnotchkit | Commit pin | [50dc8565469c](https://github.com/altic-dev/DynamicNotchKit/tree/50dc8565469cc80bbbe3c0d5dd902585a2d67986) | [LICENSE](https://raw.githubusercontent.com/altic-dev/DynamicNotchKit/50dc8565469cc80bbbe3c0d5dd902585a2d67986/LICENSE) |
| eventsource | 1.4.1 | [a3a85a85214c](https://github.com/mattt/EventSource/tree/a3a85a85214caf642abaa96ae664e4c772a59f6e) | [LICENSE.md](https://raw.githubusercontent.com/mattt/EventSource/a3a85a85214caf642abaa96ae664e4c772a59f6e/LICENSE.md) |
| fluidaudio | Commit pin | [386f7195670b](https://github.com/altic-dev/FluidAudio/tree/386f7195670b77f2954c7ee143ec63fcb50b6c3b) | [LICENSE](https://raw.githubusercontent.com/altic-dev/FluidAudio/386f7195670b77f2954c7ee143ec63fcb50b6c3b/LICENSE) |
| foundation | 3.4.0 | [985f17fa69ee](https://github.com/PromiseKit/Foundation/tree/985f17fa69ee0e5b7eb3ff9be87ffc4e05fc0927) | [LICENSE](https://raw.githubusercontent.com/PromiseKit/Foundation/985f17fa69ee0e5b7eb3ff9be87ffc4e05fc0927/LICENSE) |
| hummingbird | 2.28.1 | [341e11f65d8e](https://github.com/hummingbird-project/hummingbird/tree/341e11f65d8e24cf87e9aae427c040f0084ada4e) | [LICENSE.txt](https://raw.githubusercontent.com/hummingbird-project/hummingbird/341e11f65d8e24cf87e9aae427c040f0084ada4e/LICENSE.txt) |
| path.swift | 1.4.1 | [8e355c28e939](https://github.com/mxcl/Path.swift/tree/8e355c28e9393c42e58b18c54cace2c42c98a616) | [LICENSE.md](https://raw.githubusercontent.com/mxcl/Path.swift/8e355c28e9393c42e58b18c54cace2c42c98a616/LICENSE.md) |
| promisekit | 6.22.1 | [8a98e31a4785](https://github.com/mxcl/PromiseKit/tree/8a98e31a47854d3180882c8068cc4d9381bf382d) | [LICENSE](https://raw.githubusercontent.com/mxcl/PromiseKit/8a98e31a47854d3180882c8068cc4d9381bf382d/LICENSE) |
| swift-algorithms | 1.2.1 | [87e50f483c54](https://github.com/apple/swift-algorithms/tree/87e50f483c54e6efd60e885f7f5aa946cee68023) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-algorithms/87e50f483c54e6efd60e885f7f5aa946cee68023/LICENSE.txt) |
| swift-asn1 | 1.7.1 | [a9a5efd40eaf](https://github.com/apple/swift-asn1/tree/a9a5efd40eaf558a2bcd48d64b1d1646be686008) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-asn1/a9a5efd40eaf558a2bcd48d64b1d1646be686008/LICENSE.txt) |
| swift-async-algorithms | 1.1.3 | [9d349bcc328a](https://github.com/apple/swift-async-algorithms/tree/9d349bcc328ac3c31ce40e746b5882742a0d1272) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-async-algorithms/9d349bcc328ac3c31ce40e746b5882742a0d1272/LICENSE.txt) |
| swift-atomics | 1.3.1 | [0442cb5a3f98](https://github.com/apple/swift-atomics/tree/0442cb5a3f98ab802acb777929fdb446bda11a34) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-atomics/0442cb5a3f98ab802acb777929fdb446bda11a34/LICENSE.txt) |
| swift-certificates | 1.21.1 | [84f03fafeca2](https://github.com/apple/swift-certificates/tree/84f03fafeca28c19f5fc4b528df3d22ce8896bd7) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-certificates/84f03fafeca28c19f5fc4b528df3d22ce8896bd7/LICENSE.txt) |
| swift-collections | 1.3.0 | [7b847a3b7008](https://github.com/apple/swift-collections/tree/7b847a3b7008b2dc2f47ca3110d8c782fb2e5c7e) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-collections/7b847a3b7008b2dc2f47ca3110d8c782fb2e5c7e/LICENSE.txt) |
| swift-configuration | 1.5.0 | [0b0c23215764](https://github.com/apple/swift-configuration/tree/0b0c23215764302f7db752b079c024fbaff12e62) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-configuration/0b0c23215764302f7db752b079c024fbaff12e62/LICENSE.txt) |
| swift-crypto | 4.5.1 | [47d3869a7291](https://github.com/apple/swift-crypto/tree/47d3869a7291f085c1fb9fb1e6d3b97a793f45c6) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-crypto/47d3869a7291f085c1fb9fb1e6d3b97a793f45c6/LICENSE.txt) |
| swift-distributed-tracing | 1.7.4 | [9f982a7ec8dd](https://github.com/apple/swift-distributed-tracing/tree/9f982a7ec8dd815bf57024e39de592813ca14399) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-distributed-tracing/9f982a7ec8dd815bf57024e39de592813ca14399/LICENSE.txt) |
| swift-http-structured-headers | 1.7.0 | [933538faa42c](https://github.com/apple/swift-http-structured-headers/tree/933538faa42c432d385f02e07df0ace7c5ecfc47) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-http-structured-headers/933538faa42c432d385f02e07df0ace7c5ecfc47/LICENSE.txt) |
| swift-http-types | 1.8.0 | [bff4b6903cdc](https://github.com/apple/swift-http-types/tree/bff4b6903cdc99dda49649dd52f46c11cfd3ed50) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-http-types/bff4b6903cdc99dda49649dd52f46c11cfd3ed50/LICENSE.txt) |
| swift-huggingface | 0.9.0 | [b721959445b6](https://github.com/huggingface/swift-huggingface/tree/b721959445b617d0bf03910b2b4aced345fd93bf) | [LICENSE](https://raw.githubusercontent.com/huggingface/swift-huggingface/b721959445b617d0bf03910b2b4aced345fd93bf/LICENSE) |
| swift-jinja | 2.3.1 | [d81197f35f41](https://github.com/huggingface/swift-jinja/tree/d81197f35f41445bc10e94600795e68c6f5e94b0) | [LICENSE](https://raw.githubusercontent.com/huggingface/swift-jinja/d81197f35f41445bc10e94600795e68c6f5e94b0/LICENSE) |
| swift-log | 1.17.0 | [e3da04078777](https://github.com/apple/swift-log/tree/e3da04078777e6a1b72ce19981fbd6539b0847d8) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-log/e3da04078777e6a1b72ce19981fbd6539b0847d8/LICENSE.txt) |
| swift-metrics | 2.13.0 | [2c13e7385089](https://github.com/apple/swift-metrics/tree/2c13e7385089ea705ee3009ea6cbe41db843930e) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-metrics/2c13e7385089ea705ee3009ea6cbe41db843930e/LICENSE.txt) |
| swift-nio | 2.101.3 | [0b18836bd8b0](https://github.com/apple/swift-nio/tree/0b18836bd8b0162e7e17a995a3fbee20ed8f3b2b) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-nio/0b18836bd8b0162e7e17a995a3fbee20ed8f3b2b/LICENSE.txt) |
| swift-nio-extras | 1.35.2 | [8e1249b29f92](https://github.com/apple/swift-nio-extras/tree/8e1249b29f92574e05e0d91637f239e378a9a95b) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-nio-extras/8e1249b29f92574e05e0d91637f239e378a9a95b/LICENSE.txt) |
| swift-nio-http2 | 1.46.0 | [0f3e54e29c94](https://github.com/apple/swift-nio-http2/tree/0f3e54e29c944c2e835ad52159da7d9e1c94ac69) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-nio-http2/0f3e54e29c944c2e835ad52159da7d9e1c94ac69/LICENSE.txt) |
| swift-nio-ssl | 2.37.6 | [15e0b9e49578](https://github.com/apple/swift-nio-ssl/tree/15e0b9e495786807272dd4891fa4bac76aa43034) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-nio-ssl/15e0b9e495786807272dd4891fa4bac76aa43034/LICENSE.txt) |
| swift-nio-transport-services | 1.28.0 | [67787bb645a5](https://github.com/apple/swift-nio-transport-services/tree/67787bb645a5e67d2edcdfbe48a216cc549222d5) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-nio-transport-services/67787bb645a5e67d2edcdfbe48a216cc549222d5/LICENSE.txt) |
| swift-numerics | 1.1.1 | [0c0290ff6b24](https://github.com/apple/swift-numerics/tree/0c0290ff6b24942dadb83a929ffaaa1481df04a2) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-numerics/0c0290ff6b24942dadb83a929ffaaa1481df04a2/LICENSE.txt) |
| swift-service-context | 1.5.1 | [853ba3d9ce78](https://github.com/apple/swift-service-context/tree/853ba3d9ce78851b9cc20108e8bd4f13f7fa546c) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-service-context/853ba3d9ce78851b9cc20108e8bd4f13f7fa546c/LICENSE.txt) |
| swift-service-lifecycle | 2.13.0 | [a18ee16b8039](https://github.com/swift-server/swift-service-lifecycle/tree/a18ee16b8039866fd919bdb4e8e906882d4ecc75) | [LICENSE.txt](https://raw.githubusercontent.com/swift-server/swift-service-lifecycle/a18ee16b8039866fd919bdb4e8e906882d4ecc75/LICENSE.txt) |
| swift-system | 1.7.4 | [b5544ba79a70](https://github.com/apple/swift-system/tree/b5544ba79a70a0cb3563e75bf26dc198d6b40ed3) | [LICENSE.txt](https://raw.githubusercontent.com/apple/swift-system/b5544ba79a70a0cb3563e75bf26dc198d6b40ed3/LICENSE.txt) |
| swift-transformers | 1.3.3 | [2fa33e1f5e71](https://github.com/huggingface/swift-transformers/tree/2fa33e1f5e7131a7fc64c28e6d161dcec0d24820) | [LICENSE](https://raw.githubusercontent.com/huggingface/swift-transformers/2fa33e1f5e7131a7fc64c28e6d161dcec0d24820/LICENSE) |
| transcribe-cpp-swift | 0.1.2 | [a16df2905f9c](https://github.com/altic-dev/transcribe-cpp-swift/tree/a16df2905f9c715344374fd2d8dd97c2712a6d96) | [LICENSE](https://raw.githubusercontent.com/altic-dev/transcribe-cpp-swift/a16df2905f9c715344374fd2d8dd97c2712a6d96/LICENSE) |
| version | 1.2.0 | [200046c93f6d](https://github.com/mxcl/Version/tree/200046c93f6d5d78a6d72bfd9c0b27a95e9c0a2b) | [LICENSE](https://raw.githubusercontent.com/mxcl/Version/200046c93f6d5d78a6d72bfd9c0b27a95e9c0a2b/LICENSE) |
| yyjson | 0.12.0 | [8b4a38dc994a](https://github.com/ibireme/yyjson/tree/8b4a38dc994a110abaec8a400615567bd996105f) | [LICENSE](https://raw.githubusercontent.com/ibireme/yyjson/8b4a38dc994a110abaec8a400615567bd996105f/LICENSE) |
| zeppelin-embed | 0.4.1 | [69b488e3a697](https://github.com/zepdb/zeppelin-embed/tree/69b488e3a697ae22ebe2115c69ce2989b505dfe2) | [LICENSE](https://raw.githubusercontent.com/zepdb/zeppelin-embed/69b488e3a697ae22ebe2115c69ce2989b505dfe2/LICENSE) |

The [pinned Swift wrapper manifest](https://github.com/altic-dev/transcribe-cpp-swift/blob/a16df2905f9c715344374fd2d8dd97c2712a6d96/Package.swift) references [TranscribeCpp.xcframework.zip v0.1.2](https://github.com/handy-computer/transcribe.cpp/releases/tag/v0.1.2) with SHA-256 `4092276cd295860ae9637a2913cf2d8747f39d454bb7fb3c79d6af9f858a4bb8`. The repository source archive contains tracked app sources and build scripts. Complete corresponding source also needs the exact buildable source and build materials for covered linked components.
