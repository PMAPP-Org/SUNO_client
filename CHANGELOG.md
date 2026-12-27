# Changelog

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/), versionado [SemVer](https://semver.org/lang/es/).

Cada release la genera automáticamente [release-please](https://github.com/googleapis/release-please) (`.github/workflows/release.yml`) a partir de los mensajes de commit en `master`, que siguen [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/). No se edita a mano: lo que deba aparecer aquí se describe en el título del PR (`feat: …`, `fix: …`), que con *Squash and merge* es el mensaje del commit.

## [0.14.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.13.2...v0.14.0) (2026-12-27)


### Agregado

* **inicio:** abrir con los proyectos de la cuenta ([#86](https://github.com/PMAPP-Org/SUNO_client/issues/86)) ([416ecf7](https://github.com/PMAPP-Org/SUNO_client/commit/416ecf7d7116df7be84bd1a741af3d2de202544a))

## [0.13.2](https://github.com/PMAPP-Org/SUNO_client/compare/v0.13.1...v0.13.2) (2026-12-27)


### Documentación

* architecture (C4), ADRs, bug history and known problems ([#71](https://github.com/PMAPP-Org/SUNO_client/issues/71)) ([7f36cf7](https://github.com/PMAPP-Org/SUNO_client/commit/7f36cf72c2cdfd9fde1c4b97b71255e33e9c5996))


### Dependencias y build

* **deps:** bump semgrep from 1.183.0 to 1.184.0 in /tool ([#59](https://github.com/PMAPP-Org/SUNO_client/issues/59)) ([523ada3](https://github.com/PMAPP-Org/SUNO_client/commit/523ada31ee598f6fa5900eaa81715cc9ba897afb))
* **deps:** bump semgrep from 1.184.0 to 1.189.0 in /tool ([#83](https://github.com/PMAPP-Org/SUNO_client/issues/83)) ([52cfa47](https://github.com/PMAPP-Org/SUNO_client/commit/52cfa47a63f4a640dbd012d58d0374131a50c7a8))
* **deps:** bump the actions group across 1 directory with 6 updates ([#60](https://github.com/PMAPP-Org/SUNO_client/issues/60)) ([667d901](https://github.com/PMAPP-Org/SUNO_client/commit/667d901a982a54b269e616a99aaae95ff7b82db8))
* **deps:** bump the actions group across 1 directory with 9 updates ([#84](https://github.com/PMAPP-Org/SUNO_client/issues/84)) ([dfd79b2](https://github.com/PMAPP-Org/SUNO_client/commit/dfd79b28ad5d8651c8d07d36eeb5d043efbf999d))
* **deps:** bump the dart group across 1 directory with 9 updates ([#85](https://github.com/PMAPP-Org/SUNO_client/issues/85)) ([92ad149](https://github.com/PMAPP-Org/SUNO_client/commit/92ad14994a8bfcb4e4cad4f0e58b0d620be34a5a))
* **deps:** ignore SDK-pinned packages in Dependabot ([#62](https://github.com/PMAPP-Org/SUNO_client/issues/62)) ([3869eed](https://github.com/PMAPP-Org/SUNO_client/commit/3869eed190761d56779619deaaa8cda2906e7802))

## [0.13.1](https://github.com/PMAPP-Org/SUNO_client/compare/v0.13.0...v0.13.1) (2026-11-12)


### Dependencias y build

* **deps:** bump semgrep from 1.182.1 to 1.183.0 in /tool ([#51](https://github.com/PMAPP-Org/SUNO_client/issues/51)) ([f43e655](https://github.com/PMAPP-Org/SUNO_client/commit/f43e655c5e7cc5adc3e0997b542c068a313f6e3b))
* **deps:** upgrade to Flutter 3.47.9 and freezed 4 ([#58](https://github.com/PMAPP-Org/SUNO_client/issues/58)) ([3c4d12b](https://github.com/PMAPP-Org/SUNO_client/commit/3c4d12b68c42675715bcf6a57b4ff47679ac49ff))

## [0.13.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.12.0...v0.13.0) (2026-11-11)


### Agregado

* **capture:** field quantities per item on quantity-measured tasks ([#54](https://github.com/PMAPP-Org/SUNO_client/issues/54)) ([d1850dc](https://github.com/PMAPP-Org/SUNO_client/commit/d1850dc49252da46c132490b59070c5129d84417))

## [0.12.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.11.0...v0.12.0) (2026-11-10)


### ⚠ BREAKING CHANGES

* SUNO app (com.suno.app) speaks of records ([#53](https://github.com/PMAPP-Org/SUNO_client/issues/53))

### Agregado

* **equipment:** field equipment: datasheet, readings, preoperational, usage, fuel, trips ([06de511](https://github.com/PMAPP-Org/SUNO_client/commit/06de511096204c3f4ae71f547a4cd8e20d5970bf))


### Refactorización

* SUNO app (com.suno.app) speaks of records ([#53](https://github.com/PMAPP-Org/SUNO_client/issues/53)) ([ac74efa](https://github.com/PMAPP-Org/SUNO_client/commit/ac74efaf693886da762e5e0edcf3dbb4678cf8c0))

## [0.11.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.10.0...v0.11.0) (2026-11-01)


### Agregado

* **capture:** avance de tareas del cronograma desde las visitas de campo (app) ([#46](https://github.com/PMAPP-Org/SUNO_client/issues/46)) ([2a95096](https://github.com/PMAPP-Org/SUNO_client/commit/2a950966c6b31ba1cf4e260e13c75325b87991ae))

## [0.10.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.9.0...v0.10.0) (2026-10-29)


### Agregado

* C5 formularios repetibles y QR, C6 exportación local ([#37](https://github.com/PMAPP-Org/SUNO_client/issues/37)) ([6b7be75](https://github.com/PMAPP-Org/SUNO_client/commit/6b7be759e2973cf107e199cee9dc4d8138f81d96))
* **navigation:** guide agents to assignment destinations (Fase C4) ([#36](https://github.com/PMAPP-Org/SUNO_client/issues/36)) ([2efdbdb](https://github.com/PMAPP-Org/SUNO_client/commit/2efdbdb0119826362d7c2b44ff7cb1ae9ab7caa2))


### Dependencias y build

* **deps:** fix new CVEs in the SAST lock ([#40](https://github.com/PMAPP-Org/SUNO_client/issues/40)) ([3b90ff1](https://github.com/PMAPP-Org/SUNO_client/commit/3b90ff1478471ad9800c8914f02b25946925d05d))

## [0.9.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.8.0...v0.9.0) (2026-10-18)


### Agregado

* **layers:** show the organization's reference layers on the map (Fase C) ([#34](https://github.com/PMAPP-Org/SUNO_client/issues/34)) ([cc5e002](https://github.com/PMAPP-Org/SUNO_client/commit/cc5e00263637935b17a6ca93f29b3aa2043a6e09))

## [0.8.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.7.0...v0.8.0) (2026-10-18)


### Agregado

* **forms:** draw lines and polygons on the map (Fase C) ([#31](https://github.com/PMAPP-Org/SUNO_client/issues/31)) ([ebf50d5](https://github.com/PMAPP-Org/SUNO_client/commit/ebf50d580ea4dc83619280c6997a70d40a1ae01f))
* **location:** choose the coordinate system coordinates are shown in (Fase C) ([#30](https://github.com/PMAPP-Org/SUNO_client/issues/30)) ([bcb5f57](https://github.com/PMAPP-Org/SUNO_client/commit/bcb5f573ed958a36f964579ad7785e626c18907d))
* **mobile:** align login with SUNO visual system ([#33](https://github.com/PMAPP-Org/SUNO_client/issues/33)) ([59f23fe](https://github.com/PMAPP-Org/SUNO_client/commit/59f23fe3954735e586151ca8be1a4dd653b8fecc))

## [0.7.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.6.0...v0.7.0) (2026-10-18)


### Agregado

* **basemaps:** download the organization's basemaps automatically (Fase B) ([#26](https://github.com/PMAPP-Org/SUNO_client/issues/26)) ([e631f0e](https://github.com/PMAPP-Org/SUNO_client/commit/e631f0e7c79953aea581c706290f4d2b9cf0ecc8))
* **basemaps:** resume interrupted basemap downloads (Range) ([#27](https://github.com/PMAPP-Org/SUNO_client/issues/27)) ([bb9df2d](https://github.com/PMAPP-Org/SUNO_client/commit/bb9df2dc6d414e26414e56c077507d0287156d99))
* **visits:** supervisors can edit and delete visits in the app too ([#29](https://github.com/PMAPP-Org/SUNO_client/issues/29)) ([12d7d96](https://github.com/PMAPP-Org/SUNO_client/commit/12d7d96db8a60efa08942ac1af180bbb21cdfa27))

## [0.6.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.5.0...v0.6.0) (2026-10-18)


### Agregado

* **assignments:** assignments from the server, start a visit from one (Fase B) ([#21](https://github.com/PMAPP-Org/SUNO_client/issues/21)) ([af17d00](https://github.com/PMAPP-Org/SUNO_client/commit/af17d003baa30282d7658ff71b0a69e44554eb78))
* **basemaps:** download offline basemaps and draw them on the map (Fase B) ([#24](https://github.com/PMAPP-Org/SUNO_client/issues/24)) ([fb8e535](https://github.com/PMAPP-Org/SUNO_client/commit/fb8e535ae282963f2ef55b50e766d773b0ada163))
* **map:** map of visits, assignments and live position (Fase B) ([#22](https://github.com/PMAPP-Org/SUNO_client/issues/22)) ([71e095d](https://github.com/PMAPP-Org/SUNO_client/commit/71e095de7a05f20af688c9d56b36040e61c24f95))

## [0.5.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.4.0...v0.5.0) (2026-10-18)


### Agregado

* **ui:** apply SUNO visual identity to the mobile app ([#12](https://github.com/PMAPP-Org/SUNO_client/issues/12)) ([ba19e94](https://github.com/PMAPP-Org/SUNO_client/commit/ba19e946e2a7636b52cbfd61cc32e3166f3cdc8a))

## [0.4.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.3.0...v0.4.0) (2026-10-18)


### Agregado

* **auth:** resume the session offline after a restart (Fase A) ([#14](https://github.com/PMAPP-Org/SUNO_client/issues/14)) ([d5e6746](https://github.com/PMAPP-Org/SUNO_client/commit/d5e674614def8e4169c3700c1871dde679e214a9))
* **location:** accurate GPS capture with live accuracy and averaging (Fase A) ([#17](https://github.com/PMAPP-Org/SUNO_client/issues/17)) ([9acefeb](https://github.com/PMAPP-Org/SUNO_client/commit/9acefeb844f4a129a2b83672966b0327f6412ff8))
* **privacy:** privacy notice and express consent before login (Ley 1581) ([#13](https://github.com/PMAPP-Org/SUNO_client/issues/13)) ([674dee3](https://github.com/PMAPP-Org/SUNO_client/commit/674dee3ce1416bef0c37b2179eba7160043ae139))
* **security:** TrustStore with SPKI pinning and TOFU, hardened secure storage (Paso 16) ([#8](https://github.com/PMAPP-Org/SUNO_client/issues/8)) ([2ed57bf](https://github.com/PMAPP-Org/SUNO_client/commit/2ed57bfd3ee5fb43a824703859cb43607f577220))
* **settings:** settings screen, logout and safe device handover (Fase A) ([#20](https://github.com/PMAPP-Org/SUNO_client/issues/20)) ([86fdf2a](https://github.com/PMAPP-Org/SUNO_client/commit/86fdf2a3ee38d5ce1612b3e4ce96d2507e8a1b35))
* **sync:** automatic sync while the app is open (Fase A) ([#15](https://github.com/PMAPP-Org/SUNO_client/issues/15)) ([f682585](https://github.com/PMAPP-Org/SUNO_client/commit/f682585b00527a73bca9d26c97113864c42b675a))
* **visits:** edit and delete visits offline, with ordered sync (Fase A) ([#19](https://github.com/PMAPP-Org/SUNO_client/issues/19)) ([172d328](https://github.com/PMAPP-Org/SUNO_client/commit/172d32803608ea5c685a21655b54cffbd625f990))
* **visits:** visit detail, search and paging (Fase A) ([#18](https://github.com/PMAPP-Org/SUNO_client/issues/18)) ([d0d7fca](https://github.com/PMAPP-Org/SUNO_client/commit/d0d7fca511497830d2c11d410cafc262c1923d3b))


### Corregido

* **deploy:** point mobile builds to the configured VPS domain ([#11](https://github.com/PMAPP-Org/SUNO_client/issues/11)) ([99e90fd](https://github.com/PMAPP-Org/SUNO_client/commit/99e90fd5bfe3a4ddc86c7fc51a4a32d805f45c1c))


### Dependencias y build

* **deps:** Dart minor/patch upgrades; drop unused cupertino_icons ([#5](https://github.com/PMAPP-Org/SUNO_client/issues/5)) ([054a555](https://github.com/PMAPP-Org/SUNO_client/commit/054a5554eb9b81828666621005cd63fcdb9e0bfc))

## [0.3.0](https://github.com/PMAPP-Org/SUNO_client/compare/v0.2.0...v0.3.0) (2026-10-17)


### ⚠ BREAKING CHANGES

* split the Flutter app out of the monorepo into SUNO_client

### Agregado

* **attachments:** background upload queue with retry (Paso 18) ([#3](https://github.com/PMAPP-Org/SUNO_client/issues/3)) ([041338f](https://github.com/PMAPP-Org/SUNO_client/commit/041338f5c68d80de495e67f5bc077a3ce75dddc8))
* offline visit capture with photos and signature (Paso 22) ([#21](https://github.com/PMAPP-Org/SUNO_client/issues/21)) ([08b767e](https://github.com/PMAPP-Org/SUNO_client/commit/08b767e59c31e67edd156797e62f164d7c3f5a4c))
* **sync:** review rejected and conflicting visits (Paso 23) ([#4](https://github.com/PMAPP-Org/SUNO_client/issues/4)) ([a9007c0](https://github.com/PMAPP-Org/SUNO_client/commit/a9007c004dc8d02cd3dc966f0056cbc39c5cc30a))


### Dependencias y build

* split the Flutter app out of the monorepo into SUNO_client ([3810cac](https://github.com/PMAPP-Org/SUNO_client/commit/3810cac5eaf6a9de20c8531f7c61f562da466f35))

## [0.2.0](https://github.com/PMAPP-Org/Seguimiento_Proyectos/compare/v0.1.0...v0.2.0) (2026-10-17)


### Agregado

* **app:** design system, Spanish l10n and a gate against hardcoded UI ([649eedb](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/649eedb680315d5733e4db4696c42f476e01ecad))
* **app:** dynamic form renderer with server parity (Paso 21) ([123fe00](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/123fe00ee0bbeb2ff45ff49f91ca8cea40b8b640))
* **app:** dynamic form renderer with server parity (Paso 21) ([b337ac2](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/b337ac25610e899a135300152f4fb9ad6a28619f))
* **app:** sistema de diseño, textos en ARB y gate contra UI hardcodeada ([e0d6839](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/e0d6839516cde6a2e07a5522b7ca6ea97f0c4d83))
* **ci:** add Semgrep OWASP SAST, PR template, CODEOWNERS and CHANGELOG baseline ([657968d](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/657968de1695f364bd81c48a3fd2ef2556634988))
* **ci:** Semgrep OWASP, plantilla de PR, CODEOWNERS y CHANGELOG ([81085a2](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/81085a2e83ca13a0763f56b5793ffaad7e4a9fb9))
* endurecimiento de prod, backups cifrados con simulacro, retención y monitoreo del servidor ([0084c34](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/0084c343c54503c819ba3cce9d5b3bd1c35d88fd))
* **infra:** encrypted, rotated backups with a restore drill in CI ([cd9382c](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/cd9382c981b5e4fb6637ca1b59508c105b1fce45))
* **infra:** hardened VPS provisioning and automated deploy with rollback ([3405f27](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/3405f27e55b0a321ba83875b9bb92809cb0db004))
* **infra:** hardened VPS provisioning and automated deploy with rollback ([bf2a15e](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/bf2a15efdfac487eeb427e62af10b22e39ec495d))
* **infra:** server health monitoring with tested alerts and external uptime checks ([2b9da59](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/2b9da59f87f10ea684ac2480f70e839b6fc9a848))
* merge app design system ([#8](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/8)) ([e0d6839](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/e0d6839516cde6a2e07a5522b7ca6ea97f0c4d83))
* merge auth audit and Android release ([#2](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/2)) ([47212de](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/47212deb1753937d8afba44ec1ca7a2a4a48e3e7))
* merge auth hardening and admin MFA ([#11](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/11)) ([219512b](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/219512b6c0e800b4dfdc7cf6b2530c83b7a8f43f))
* merge dynamic form renderer ([#13](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/13)) ([123fe00](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/123fe00ee0bbeb2ff45ff49f91ca8cea40b8b640))
* merge production hardening and backups ([#6](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/6)) ([0084c34](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/0084c343c54503c819ba3cce9d5b3bd1c35d88fd))
* merge provisioning and deployment ([#12](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/12)) ([3405f27](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/3405f27e55b0a321ba83875b9bb92809cb0db004))
* merge repository governance and Semgrep ([#7](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/7)) ([81085a2](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/81085a2e83ca13a0763f56b5793ffaad7e4a9fb9))
* **server:** enforce security-log retention and run the worker in compose ([d1ea48e](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/d1ea48ec53e7f325498649a76115362083191be5))
* **server:** mandatory MFA for Django Admin (TOTP + backup codes) ([4f85655](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/4f85655671f98237af51b7f9934422ac5c1b42de))
* **server:** Paso 15 (reuso de tokens, rate limiting) y MFA obligatorio en el Admin ([219512b](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/219512b6c0e800b4dfdc7cf6b2530c83b7a8f43f))
* **server:** refresh-token reuse detection, grace window and API rate limiting (Paso 15) ([661702b](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/661702b9d5b1c591c801a9c17e4689a7aed8a106))
* **server:** write an audit trail for authentication events ([14b3070](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/14b3070a187fb68cdf213d253a86ed80fedc220b))


### Corregido

* **app:** make the Android release build publishable and keep data on-device ([c0c1a41](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/c0c1a419607a295a62ad17aa977ea82079fc7849))
* **ci:** clear Semgrep OWASP findings and pin Semgrep with a hashed lock ([2256edd](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/2256edda6df1353daa10c4d45ebba49f82648502))
* **ci:** remove a stray ')' in the DAST login step and lint workflows with actionlint ([e757d82](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/e757d82acce6e2bd22e71e5f067b550bb2979bfa))
* **ci:** repair the worker check and compare restored data without pg_dump's restrict key ([2e58428](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/2e5842817c0c04fc7979bbd6d50f0679b662513d))
* **infra:** make the api healthcheck speak to gunicorn the way Caddy does ([b5cce2c](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/b5cce2c4421ca7868dfd5199e92ab48df6cf724a))
* **infra:** record the running image in infra/.env ([4b9994d](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/4b9994d5db34f132bb647bf946700706c4bad1e4))
* **infra:** run compose from infra/ so COMPOSE_FILE paths resolve; lint fixes ([710896d](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/710896d5a98d18c9acc748c5cbf27171c066e9d3))
* **infra:** stop sending HSTS twice and harden API response headers ([addface](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/addface0c6f488c026a728a32e8cd6f62357f5d8))
* **server:** harden production settings and lock /admin to allowed origins ([2d62da6](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/2d62da6359c9e81d6fecc934ad411c02bc0367df))
* **server:** make ruff, mypy and check --deploy pass on master ([d4d9fe2](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/d4d9fe2e9031b79c0c71dbe919615b7edb57241f))
* **server:** redact the credential after an Authorization scheme in logs ([c1dbb0e](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/c1dbb0e386d65e7f1c8c17386ca9b2bcce6e1588))


### Documentación

* document lockfile workflow and security gates in CONTRIBUTING ([df276dd](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/df276dd616572d351507ff4aef4ec195c8c513ab))
* map OWASP Top 10:2025 and ISO 27001 controls to automated gates ([82fb007](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/82fb007b2e492818220191c3bf035a19612fa9ca))
* merge ISMS package ([#9](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/9)) ([6016be3](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/6016be33c91192706207e0292f3cc4784a622bc0))
* merge operations runbooks ([#10](https://github.com/PMAPP-Org/Seguimiento_Proyectos/issues/10)) ([1ded006](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/1ded006198cb3a28c3ae719896170f694f7cb7ce))
* **ops:** runbooks de operación, SECURITY.md y seguimiento al día ([1ded006](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/1ded006198cb3a28c3ae719896170f694f7cb7ce))
* **ops:** runbooks, SECURITY.md and progress tracking brought up to date ([8105b28](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/8105b2802cda1bb5eafbecacb99a4004c7582ed5))
* **security:** draft ISMS pack - SoA, risk register, policies, assets and personal data ([7ae282c](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/7ae282c1c39e567b45536e5b6d408881b5fdb3c5))
* **security:** paquete del SGSI — SoA, riesgos, políticas, activos y datos personales ([6016be3](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/6016be33c91192706207e0292f3cc4784a622bc0))


### Dependencias y build

* force LF for shell scripts, Dockerfile, Caddyfile and lockfiles ([f568f0c](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/f568f0cd8125c4416a87184034e43530dd07d031))
* run the API as a numeric non-root user over read-only code ([92a048a](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/92a048aaa1cbbde6f38e383a4aa9461e8468a020))
* **server:** hash-locked dependencies and digest-pinned base image ([355e7bc](https://github.com/PMAPP-Org/Seguimiento_Proyectos/commit/355e7bc5d854bfe1eb7cd64c781d04f4e77823ce))

## [0.1.0] (2026-08-07)

Línea base de versionado: el estado del repositorio en el commit `dd2d536`, anterior a la línea base de seguridad ISO/IEC 27001 y OWASP Top 10:2025. No tiene tag publicado. La primera release automática enumerará, a partir de aquí, todos los cambios posteriores.

### Agregado

- Backend Django 5 + Django Ninja: autenticación con JWT EdDSA, refresh tokens hasheados (`selector.verifier`) con rotación y rate limiting de login (django-axes); sync push/pull con cursor incremental y tombstones; adjuntos direccionados por contenido con presign/commit verificado; formularios declarativos con meta-schema versionado; cola de trabajos con lease, heartbeat y reaper (Paso 19, sin revisión previa).
- App Flutter: almacén local cifrado (Drift + SQLCipher) con un único escritor, motor de sync (outbox, CAS, cursor), autenticación cliente con TLS estricto, login, captura con GPS y una foto, y sincronización manual.
- Infraestructura: Docker Compose con Caddy y PostgreSQL, imagen del backend, contrato OpenAPI 3.1 y CI inicial.

Para el detalle previo a esta versión, ver `git log`; no se reconstruye retroactivamente como changelog.
