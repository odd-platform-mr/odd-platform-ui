# AGENTS.md

`odd-platform-ui` is one repository of the ODD Platform multi-repository workspace split from opendatadiscovery/odd-platform; [README.md](README.md) says what it holds.

- Build and test: `./gradlew testUI buildUI`.
- Sibling repositories live next to this one (`../<name>`): `odd-platform-contract`. A change to the API contract (`odd-platform-contract/odd-platform-specification/openapi.yaml`) affects both the backend and the UI; build both.
