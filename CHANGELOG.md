# Changelog

## Unreleased

* Restore the dark navy and blue app identity and refresh the README screenshots to match.
* Restore the keyboard Skip to content link omitted by the React migration.
* Document the v0.8.0 visual redesign, retained booking flows, and compatibility changes.

## [0.8.13](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.12...lake-pass-bot-v0.8.13) (2026-12-28)


### Bug Fixes

* **deps:** patch parse5 in frontend test tooling ([#179](https://github.com/jaysqvl/lake-pass-bot/issues/179)) ([651bdb9](https://github.com/jaysqvl/lake-pass-bot/commit/651bdb93ef830cdaee77cb0853f92ca16cc0ed49))

## [0.8.12](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.11...lake-pass-bot-v0.8.12) (2026-12-21)


### Bug Fixes

* **deps:** patch Ubuntu shadow packages in runtime image ([#174](https://github.com/jaysqvl/lake-pass-bot/issues/174)) ([88db8ec](https://github.com/jaysqvl/lake-pass-bot/commit/88db8ecf47f1441f3de353d88e8d9d1c1764535d))
* **deps:** patch Vite frontend tooling ([#170](https://github.com/jaysqvl/lake-pass-bot/issues/170)) ([b4d2652](https://github.com/jaysqvl/lake-pass-bot/commit/b4d265276e0c22f7c7a52f1264d4a2369d01da9a))

## [0.8.11](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.10...lake-pass-bot-v0.8.11) (2026-12-14)


### Bug Fixes

* **deps:** patch Go and Noble runtime vulnerabilities ([#168](https://github.com/jaysqvl/lake-pass-bot/issues/168)) ([ba9a627](https://github.com/jaysqvl/lake-pass-bot/commit/ba9a627014e52b71dd97c280c6434803ed658f42))

## [0.8.10](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.9...lake-pass-bot-v0.8.10) (2026-12-07)


### Bug Fixes

* **deps:** patch React Router and repair release metadata ([307b935](https://github.com/jaysqvl/lake-pass-bot/commit/307b93580c10afeeb857a3a7170eb9ea8a7e316f))

## [0.8.9](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.8...lake-pass-bot-v0.8.9) (2026-11-30)


### Bug Fixes

* **deps:** keep Playwright and bundled Chromium in sync ([#154](https://github.com/jaysqvl/lake-pass-bot/issues/154)) ([ba39201](https://github.com/jaysqvl/lake-pass-bot/commit/ba39201580bb0cbfad274f615cf165d4aefb67b7))

## [0.8.8](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.7...lake-pass-bot-v0.8.8) (2026-11-16)


### Bug Fixes

* **security:** patch Go and Ubuntu APT ([#146](https://github.com/jaysqvl/lake-pass-bot/issues/146)) ([4d4c13d](https://github.com/jaysqvl/lake-pass-bot/commit/4d4c13d300269a8f9ff5d2e4967df7521ad3481f))

## [0.8.7](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.6...lake-pass-bot-v0.8.7) (2026-11-02)


### Bug Fixes

* **security:** patch Brotli runtimes with supported browser packages ([#134](https://github.com/jaysqvl/lake-pass-bot/issues/134)) ([8da457c](https://github.com/jaysqvl/lake-pass-bot/commit/8da457c26983a153d2655ae0091d00e4ebba787d))

## [0.8.6](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.5...lake-pass-bot-v0.8.6) (2026-10-26)


### Bug Fixes

* **security:** patch toolchains and remove unused runtime helpers ([#129](https://github.com/jaysqvl/lake-pass-bot/issues/129)) ([5525995](https://github.com/jaysqvl/lake-pass-bot/commit/55259951a7f906c617b8229914ba728cd5e24115))

## [0.8.5](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.4...lake-pass-bot-v0.8.5) (2026-10-19)


### Bug Fixes

* **actions:** bound version probes by primary process exit ([#123](https://github.com/jaysqvl/lake-pass-bot/issues/123)) ([3570cb5](https://github.com/jaysqvl/lake-pass-bot/commit/3570cb56374a6055602721e7103cc3df749cf791))
* **ci:** use the pinned Chromium sandbox in integration tests ([#125](https://github.com/jaysqvl/lake-pass-bot/issues/125)) ([dcb88be](https://github.com/jaysqvl/lake-pass-bot/commit/dcb88be05feac236d9516d3b0c12030aee1f527d))

## [0.8.4](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.3...lake-pass-bot-v0.8.4) (2026-10-19)


### Build System

* **deps:** bump astral-sh/setup-uv from 10.2.0 to 10.3.0 ([#120](https://github.com/jaysqvl/lake-pass-bot/issues/120)) ([7cbb480](https://github.com/jaysqvl/lake-pass-bot/commit/7cbb48043b0669d86c90fe69ca73ef5ab427c986))

## [0.8.3](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.2...lake-pass-bot-v0.8.3) (2026-10-12)


### Bug Fixes

* **frontend:** preserve contracts across toolchain updates ([#116](https://github.com/jaysqvl/lake-pass-bot/issues/116)) ([de337a2](https://github.com/jaysqvl/lake-pass-bot/commit/de337a28289612895aa9b8c7bb82493e75decab1))

## [0.8.2](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.1...lake-pass-bot-v0.8.2) (2026-10-10)


### Bug Fixes

* **ci:** cover frontend dependencies and reconcile obsolete alerts ([#111](https://github.com/jaysqvl/lake-pass-bot/issues/111)) ([30536a5](https://github.com/jaysqvl/lake-pass-bot/commit/30536a58aee499559dc3b481b1b5c471a026bfed))

## [0.8.1](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.8.0...lake-pass-bot-v0.8.1) (2026-10-10)


### Bug Fixes

* **ui:** restore blue identity and document React migration ([#108](https://github.com/jaysqvl/lake-pass-bot/issues/108)) ([f0c1a3b](https://github.com/jaysqvl/lake-pass-bot/commit/f0c1a3b849f0e991aa279ef8e73a3da7f9dc8035))

## [0.8.0](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.7.3...lake-pass-bot-v0.8.0) (2026-10-09)


### Features

* migrate application UI to React ([#106](https://github.com/jaysqvl/lake-pass-bot/issues/106)) ([2492f93](https://github.com/jaysqvl/lake-pass-bot/commit/2492f9305d8762c7151b1c402d9e6c92879f346f))

### Interface and compatibility

This release also redesigns the interface: a new sidebar and mobile menu,
updated typography, cards, forms, sign-in screen, and live job presentation.
It is a visible design change as well as a frontend framework migration.

The booking workflow remains OTP source → lake account and preferences → visit
date and ranked passes → job progress → final approval. Booking admission,
release timing, job cancellation, saved job settings, the database schema, and
Yodel browser automation retain their v0.7.3 behavior.

Browser page URLs remain available, but the UI now requires JavaScript and
direct HTTP integrations must use `/api/...`. Member deletion adds a confirmation
reveal before entering the username; the server still requires a disabled
account with no active jobs. See the [interface changes and flow comparison](docs/frontend.md#v080-interface-changes-and-flow-compatibility)
for details and verification limits.

## [0.7.3](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.7.2...lake-pass-bot-v0.7.3) (2026-10-05)


### Bug Fixes

* apply supported OpenSSL runtime security updates ([#105](https://github.com/jaysqvl/lake-pass-bot/issues/105)) ([c51d653](https://github.com/jaysqvl/lake-pass-bot/commit/c51d6535954b051a75a1510e2bb52568771046c9))
* **deps:** coordinate Playwright, Go, and CI dependency updates ([#102](https://github.com/jaysqvl/lake-pass-bot/issues/102)) ([0da89cb](https://github.com/jaysqvl/lake-pass-bot/commit/0da89cbced4662d2c9d5486242c2b9ac358dde0e))

## [0.7.2](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.7.1...lake-pass-bot-v0.7.2) (2026-09-14)

### Maintenance

* remove the unused saved-request deletion message and obsolete scheduler mutation when disabling an account; retain existing jobs and reservation history ([#89](https://github.com/jaysqvl/lake-pass-bot/pull/89)).
* clarify the supported booking lifecycle and contributor requirements for complete workflow cleanup and review.

This patch has no database migration or deployment configuration changes.

## [0.7.1](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.7.0...lake-pass-bot-v0.7.1) (2026-09-14)


### Bug Fixes

* retire obsolete saved-request UI and automatic queueing ([27d679e](https://github.com/jaysqvl/lake-pass-bot/commit/27d679e5b9d9e537770ffbef4e1e1cb36873be9c))
* keep retired requests out of upcoming visits; show pending booking jobs and successful immutable visits without treating historical saved inputs as completed visit details.

## [0.7.0](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.6.2...lake-pass-bot-v0.7.0) (2026-09-14)


### Features

* book visits from lake setup and preserve history when deleting requests ([ff58f8c](https://github.com/jaysqvl/lake-pass-bot/commit/ff58f8cb49ad31290b5fc500f430209f713d7976))


### Bug Fixes

* preserve OTP redaction and explicit worker error boundaries ([96b1ba3](https://github.com/jaysqvl/lake-pass-bot/commit/96b1ba31b323598d5b2a0ec91d80fcfaffe554ab))

## [0.6.2](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.6.1...lake-pass-bot-v0.6.2) (2026-09-13)


### Bug Fixes

* manage hostname checks from network settings ([#82](https://github.com/jaysqvl/lake-pass-bot/issues/82)) ([284f063](https://github.com/jaysqvl/lake-pass-bot/commit/284f063ace888ab40c9f0f7d86e956030a3e9702))

## [0.6.1](https://github.com/jaysqvl/lake-pass-bot/compare/lake-pass-bot-v0.6.0...lake-pass-bot-v0.6.1) (2026-09-13)


### Bug Fixes

* make private hostname checks configurable ([#80](https://github.com/jaysqvl/lake-pass-bot/issues/80)) ([0faf6a5](https://github.com/jaysqvl/lake-pass-bot/commit/0faf6a5032b5850c75e04168a5c314e5b6b9a9d7))

## [0.6.0](https://github.com/jaysqvl/lake-pass-bot/compare/buntzen-pass-bot-v0.5.3...lake-pass-bot-v0.6.0) (2026-09-13)


### Features

* rebrand as Lake Pass Bot and organize lake connections ([#78](https://github.com/jaysqvl/lake-pass-bot/issues/78)) ([d8f3ce0](https://github.com/jaysqvl/lake-pass-bot/commit/d8f3ce0f60b415ebe15283f3095b1af19f1e6b2c))

## [0.5.3](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.5.2...buntzen-pass-bot-v0.5.3) (2026-09-08)


### Bug Fixes

* select and verify saved Yodel vehicles and preserve booking failure details ([2a21572](https://github.com/jaysqvl/buntzen-pass-bot/commit/2a21572c69dfa1db2eaa51f67b18ca61e17b1f62))

## [0.5.2](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.5.1...buntzen-pass-bot-v0.5.2) (2026-09-08)


### Bug Fixes

* **release:** support latest images and Portainer-managed updates ([#73](https://github.com/jaysqvl/buntzen-pass-bot/issues/73)) ([1217160](https://github.com/jaysqvl/buntzen-pass-bot/commit/1217160ed2536c512ff3a9421082c5d8e2fbf1f9))

## [0.5.1](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.5.0...buntzen-pass-bot-v0.5.1) (2026-09-07)


This release hardens invited-user access through public HTTPS using Buntzen's own accounts. It includes operator-owned browser executables, removal of raw authenticated diagnostics, trusted connector and Secure-cookie enforcement, private bootstrap, bounded authentication and streams, and idle session expiry with reliable revocation.

Before upgrading, review [public HTTPS and migration settings](docs/public-exposure.md). Existing BlueBubbles sources require an explicit operator endpoint policy; old member executable overrides must be cleared. Public mode requires completed private bootstrap and the exact public origin/connector configuration. Containers now have finite resource limits and a read-only root. Failed or ambiguous Portainer updates stop for operator recovery instead of issuing an unsafe automatic rollback.

### Bug Fixes

* **security:** bound container resources and verify browser runtime ([e41aadb](https://github.com/jaysqvl/buntzen-pass-bot/commit/e41aadb2c2a9a11561a2426bd1554f1d6d240567))
* **security:** bound persistent profile storage inspection and growth ([2763424](https://github.com/jaysqvl/buntzen-pass-bot/commit/27634246ef3d74fa970c41769f2e4dcaed6bc7f9))
* **security:** bound worker execution and preserve verified outcomes ([68ddf26](https://github.com/jaysqvl/buntzen-pass-bot/commit/68ddf266a8e4e6bd97e265c814bbbfdcabd8110f))
* **security:** harden public HTTPS operation and release verification ([de97582](https://github.com/jaysqvl/buntzen-pass-bot/commit/de975829c79cc5fd890200f85829dfcc5a8c1913))
* **security:** pin build inputs and remove vulnerability waivers ([6ef2f5b](https://github.com/jaysqvl/buntzen-pass-bot/commit/6ef2f5b3357f9c9510110fab0b7fdcd756c03d59))
* **security:** preserve and validate existing encryption keys ([b48fc8f](https://github.com/jaysqvl/buntzen-pass-bot/commit/b48fc8f17ef0e9fbbe9443336f13695ff3c0ba02))
* **security:** restrict provider destinations and resolved peers ([280d719](https://github.com/jaysqvl/buntzen-pass-bot/commit/280d719ee35b7723d631a6aa76b5156c93cee451))
* **security:** verify running deployment identity and stop unsafe compensation ([4564bea](https://github.com/jaysqvl/buntzen-pass-bot/commit/4564beaea07cc2c2ada268a1ddf576e9d51c7b36))


### Documentation

* **security:** define public HTTPS posture and recovery boundaries ([745e60c](https://github.com/jaysqvl/buntzen-pass-bot/commit/745e60cc59934a107f63fea3070a551a5870b6db))

## [0.5.0](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.4.3...buntzen-pass-bot-v0.5.0) (2026-09-07)


### Features

* **web:** show the deployed release and build in the app ([#69](https://github.com/jaysqvl/buntzen-pass-bot/issues/69)) ([c1b4bb9](https://github.com/jaysqvl/buntzen-pass-bot/commit/c1b4bb9df29064f382364e3094edc6401c2c0b4e))

## [0.4.3](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.4.2...buntzen-pass-bot-v0.4.3) (2026-09-07)


### Bug Fixes

* **web:** keep action failures inside the application ([#67](https://github.com/jaysqvl/buntzen-pass-bot/issues/67)) ([52c4ec7](https://github.com/jaysqvl/buntzen-pass-bot/commit/52c4ec74d96d618bfdc018e1ee301daf53b11b4f))

## [0.4.2](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.4.1...buntzen-pass-bot-v0.4.2) (2026-09-06)


### Bug Fixes

* **web:** clarify queued bookings and automatic confirmation ([#65](https://github.com/jaysqvl/buntzen-pass-bot/issues/65)) ([7aa52ea](https://github.com/jaysqvl/buntzen-pass-bot/commit/7aa52ea81e2489c47f3e9b6af4292797d12f27cf))

## [0.4.1](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.4.0...buntzen-pass-bot-v0.4.1) (2026-09-06)


### Bug Fixes

* **web:** return source and profile flows to Setup ([#63](https://github.com/jaysqvl/buntzen-pass-bot/issues/63)) ([e4f312e](https://github.com/jaysqvl/buntzen-pass-bot/commit/e4f312e04c416c3a605c154e6bc7dbde952c6346))

## [0.4.0](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.3.2...buntzen-pass-bot-v0.4.0) (2026-09-06)


### Features

* clarify setup and enable immediate manual checkout ([#61](https://github.com/jaysqvl/buntzen-pass-bot/issues/61)) ([32f602a](https://github.com/jaysqvl/buntzen-pass-bot/commit/32f602af52323b36b228e0b6bd4f118db717b795))

## [0.3.2](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.3.1...buntzen-pass-bot-v0.3.2) (2026-09-05)


### Bug Fixes

* drain action pipes before waiting ([6278a65](https://github.com/jaysqvl/buntzen-pass-bot/commit/6278a65dc3bf151a7a072350239a94142368409e))
* drain action pipes before waiting ([2b0f8b0](https://github.com/jaysqvl/buntzen-pass-bot/commit/2b0f8b085ecd00a46a9a26abc328e6e0ef16d211))
* verify bookings and simplify runtime ownership ([#60](https://github.com/jaysqvl/buntzen-pass-bot/issues/60)) ([19b3ad7](https://github.com/jaysqvl/buntzen-pass-bot/commit/19b3ad78e0ac093e5cb32dd9e47d5552f690f5da))

## [0.3.1](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.3.0...buntzen-pass-bot-v0.3.1) (2026-08-25)


### Bug Fixes

* accept SLSA v1 build provenance ([205c2aa](https://github.com/jaysqvl/buntzen-pass-bot/commit/205c2aa61f530b435097c93b4451a64ea0d9c048))
* accept SLSA v1 build provenance ([167ecd5](https://github.com/jaysqvl/buntzen-pass-bot/commit/167ecd5037de1a5a5c478046e9a067eaf83da8fd))
* keep draining oversized action stderr ([8b2c16c](https://github.com/jaysqvl/buntzen-pass-bot/commit/8b2c16c7cee474ecb5125e49ad062991b97aaa1d))
* keep draining oversized action stderr ([8133aed](https://github.com/jaysqvl/buntzen-pass-bot/commit/8133aed76d9f30628acd6b3ad88990cf1030103c))
* publish component-prefixed releases ([107cc58](https://github.com/jaysqvl/buntzen-pass-bot/commit/107cc58572a00a152ecf5c4723f7f98b653e8385))
* publish component-prefixed releases ([1d06aaf](https://github.com/jaysqvl/buntzen-pass-bot/commit/1d06aaf5a4389906c28ff02c3cf99cdd8531af3b))

## [0.3.0](https://github.com/jaysqvl/buntzen-pass-bot/compare/buntzen-pass-bot-v0.2.0...buntzen-pass-bot-v0.3.0) (2026-08-25)


### Features

* add development observability and current Yodel OTP flow ([99d1404](https://github.com/jaysqvl/buntzen-pass-bot/commit/99d1404b5d40a91c465675544ca0556536f1f3fc))
* add isolated user accounts ([c842c37](https://github.com/jaysqvl/buntzen-pass-bot/commit/c842c37d0984569f8cd68a03ec096657bbfd3fb8))
* add isolated user accounts ([c3cf06c](https://github.com/jaysqvl/buntzen-pass-bot/commit/c3cf06c828486f117b881d26560f13a8dd478b55))
* add safe development observability ([0211639](https://github.com/jaysqvl/buntzen-pass-bot/commit/0211639260c7e67ebd9fbd4b2771a1506bbe62a9))
* rebuild Buntzen as Go control plane ([35f5407](https://github.com/jaysqvl/buntzen-pass-bot/commit/35f5407ee568e4c0a526e3e85d4c06b89b05912e))


### Bug Fixes

* align Yodel mobile login and diagnostics ([6ab0006](https://github.com/jaysqvl/buntzen-pass-bot/commit/6ab0006f8244d9b9203d4dc1a6feabc41fc043bf))
* keep release metadata consistent ([553b40e](https://github.com/jaysqvl/buntzen-pass-bot/commit/553b40e2557de889a7ba0996239263a9ad476f62))
* keep release metadata consistent ([e863819](https://github.com/jaysqvl/buntzen-pass-bot/commit/e863819725ee4283e178668d216c9376b221acb3))
* make release keepalive independent of uptime ([a9c2696](https://github.com/jaysqvl/buntzen-pass-bot/commit/a9c26963ec260a77cf280cfc2621b55d917df8ae))
