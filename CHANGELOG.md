# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [0.2.8] - 2026-12-22

### Changed

- Updated react and react-dom to 19.3.1
- Updated react-router-dom to 7.18.8
- Updated recharts to 3.11.3
- Updated vite to 8.4.5
- Updated @vitejs/plugin-react to 6.3.1
- Updated TypeScript to 7.1.2 and type definitions (@types/node, @types/react)
- Updated the build image to node 24.24.0 on Debian trixie (security release)

### Removed

- Unused `jest` and `@types/jest` dev dependencies

### Security

- The react-router-dom and vite updates resolve published advisories (GHSA-2rq8-3rm6-2w8f, GHSA-qhgm-jj2j-75wj, GHSA-p4f5-76q4-ffq7)
- Updated es-toolkit (used by recharts) to resolve GHSA-mc5p-3gj7-h877
- The runtime image is now distroless `static-debian12:nonroot` and runs as a non-root user
- Base images are pinned by digest
- CI scans the image and lockfile with Trivy, and Dependabot proposes updates

### Fixed

- The log viewer now stops its `docker logs` process when you leave the page, and no longer restarts it in a loop after an error
- The log viewer now also shows what a container writes to stderr
- `make push-extension` no longer overwrites a tag when the existence check fails, and exits non-zero when it does not push

## [0.2.7] - 2026-10-15

### Changed

- Updated react and react-dom to 19.3.0
- Updated react-router-dom to 7.18.4
- Updated vite to 8.3.4
- Updated @vitejs/plugin-react to 6.1.2
- Updated TypeScript type definitions (@types/node, @types/react, @types/react-dom)
- Updated jest to 30.5.2
- Updated node to 24.22.0

## [0.2.6] - 2026-08-27

### Changed

- Updated react and react-dom to 19.2.8
- Updated react-router-dom to 7.18.2
- Updated recharts to 3.10.1
- Updated vite to 8.2.2
- Updated TypeScript type definitions (@types/node, @types/react, @types/react-dom)

## [0.2.2] - 2026-07-16

### Added

- Network I/O and Block I/O charts on detail page
- Container actions: stop, restart, pause, resume buttons
- Search/filter containers by name
- Auto theme detection (dark/light) with manual toggle
- Aggregate stats banner (total CPU/memory, container count)
- Visual threshold warning (red border when CPU/memory > 90%)
- Historical data persistence (localStorage, up to 2000 entries)
- Live/history toggle on detail page
- Container grouping by Docker Compose project
- Log viewer page (`/logs/:id`) with streaming output

### Changed

- Sort now creates a copy before sorting (immutable)
- Improved card layout with action buttons

### Fixed

- Removed debug console.log statements
- Fixed container labels fetch using `docker inspect`

## [0.1.1] - 2024-09-27

### Changed

- update dependencies
- update node to latest LTS 24.18.0

## [0.0.9] - 2023-05-23

### Added 

- simple sorting

### Changed 

- some small refactoring

### Fixed

- extract the Header to component and add it to detail page 

## [0.0.8] - 2023-05-16

### Added

- added Max CPU and Max Mem per session

### Changed

- upgradet dependencies

## [0.0.7] - 2023-05-03

### Changed

- change extension icon
- upgradet dependencies

## [0.0.6] - 2023-04-27

### Fixed

- used createMemoryRouter instead of createBrowserRouter (#9)

## [0.0.5] - 2023-04-24

### Added

- add details page
- add empty state page

### Changed

- add useMemo and useCallback to reduce rerender
- resize the screenshot to reduce the size
- upgradet dependencies
- use a smaller base docker image to reduze the size

## [0.0.4] - 2023-04-13

### Added

- add Changelog (#1)
- better layout for the cardlist (#2)
- optimize the table card style (#5)

### Changed

- upgradet dependencies

[unreleased]: https://github.com/Julian-B90/tachometer/compare/v0.0.4...HEAD
