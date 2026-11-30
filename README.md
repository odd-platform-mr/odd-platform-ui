# odd-platform-ui

ODD Platform frontend: the React/TypeScript single-page app (Vite), its generated API client and the Gradle wrapper that packages it for the backend.

Split from [opendatadiscovery/odd-platform](https://github.com/opendatadiscovery/odd-platform) at upstream commit
`015f6fa2dac9b6d0dfd00b6b6d9baab9329e6c4f`. The Git history of the retained files is preserved,
including their earlier paths; filtering rewrites commit IDs.

## Build

Install JDK 17 and Docker (the API client is generated with the openapi-generator image), then run:

```bash
./gradlew testUI buildUI
```

Gradle downloads the pinned Node.js and pnpm. With your own Node.js and pnpm: `pnpm install`, `pnpm test:ci`, `pnpm build`; see [DEVELOPMENT.md](DEVELOPMENT.md).

Sibling repositories are expected next to this one, under their repository names:

```text
workspace/
  odd-platform-contract/
  odd-platform-ui/
```

- [odd-platform-contract](https://github.com/odd-platform-mr/odd-platform-contract) - required.

## Used by

- [odd-platform-api](https://github.com/odd-platform-mr/odd-platform-api)
- [odd-platform-e2e](https://github.com/odd-platform-mr/odd-platform-e2e)

## Verification

See [build-verification.json](build-verification.json) for the local build and test results.

## Repository map

| Repository | Kind | Contents |
|---|---|---|
| [odd-platform-contract](https://github.com/odd-platform-mr/odd-platform-contract) | library | the HTTP API contract - the OpenAPI specification the backend and the UI generate code from, the generated Spring server interfaces and models (odd-platform-api-contract), and the shared Gradle version catalog. |
| [odd-platform-ui](https://github.com/odd-platform-mr/odd-platform-ui) | application | the React/TypeScript single-page app (Vite), its generated API client and the Gradle wrapper that packages it for the backend. |
| [odd-platform-api](https://github.com/odd-platform-mr/odd-platform-api) | service | the Spring Boot (WebFlux, R2DBC, jOOQ) application that ingests, indexes and serves metadata, its jOOQ generation plugin, Checkstyle rules and container image. |
| [odd-platform-deployment](https://github.com/odd-platform-mr/odd-platform-deployment) | deployment | the docker-compose demo environment, configuration examples (LDAP, OAuth2) and the metadata injector that loads sample metadata into a running platform. |
| [odd-platform-e2e](https://github.com/odd-platform-mr/odd-platform-e2e) | e2e-tests | the Playwright suite and its isolated docker-compose environment. |

## Origin

The original project overview is [UPSTREAM-README.md](https://github.com/odd-platform-mr/odd-platform-api/blob/main/UPSTREAM-README.md) in odd-platform-api; [split.json](split.json) records what this repository holds.

## License

Apache License 2.0; see [LICENSE.md](LICENSE.md).
