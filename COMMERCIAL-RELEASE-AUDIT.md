# Commercial release audit — 2026-12-02

Status: **NOT CLEARED FOR COMMERCIAL DISTRIBUTION**. This is a preliminary evidence review, not a certification.

Reviewed base commit: `0c3253299f7194f068f1b5a806bb435dfef38ac0`.

## Findings

Build and Test passed: https://github.com/kierantrestain/Justsayit/actions/runs/44951935632. Package.resolved contains 38 pinned packages; verify their licences and model/assets rights. Existing workflow packages an ad-hoc-signed preview with 30-day retention, not a verified durable corresponding-source delivery arrangement. Ensure exact build source and required dependencies/scripts/install information accompany each distribution.

## Mandatory remaining evidence

- Release-specific dependency and asset inventory with verified licence texts and notices; reconcile shipped binaries/images with source and lockfiles.
- Full repository history secret scan, including tags, branches, workflow artifacts/logs; rotate any exposed credentials. No full-history scan was performed in this review.
- Confirm legal entity, contributor/contractor rights and any assignments, prior grants, upstream terms and customer/service agreements. Do not assert unverified ownership.
- Execute clean install, critical end-to-end journeys, security and data protection checks for the exact deployable release. A workflow success alone is not a security clearance.
- Where copyleft applies, publish/offer complete corresponding source of the exact covered release, including required build materials; test the offer from a customer account. See https://www.gnu.org/licenses/gpl-faq.html and https://www.gnu.org/licenses/agpl-3.0.en.html.
- Record actual approval and evidence before distributing or making production-readiness claims. Do not mark any unverified item as passed.

No application or deployment settings were changed by this audit.
