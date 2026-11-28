---
name: elizoscog
description: Develop and troubleshoot cogpy/elizoscog, a GnuCash fork with Python and Scheme integrations for ElizaOS and OpenCog. Use for native GnuCash CMake builds and tests, cognitive-financial bridges, ElizaOS configuration, BeastMode inference, or the repository discovery and integration workflow.
---

# ElizaOS + OpenCog + GnuCash (elizoscog)

**Repository:** `cogpy/elizoscog`. Run the commands below from its checkout, not from the repository that contains this skill.

## Architecture Overview

- **Native GnuCash:** `libgnucash/` contains the accounting engine and storage backends; `gnucash/` contains the desktop app, GUI, reports and import/export. The root CMake project builds these components and registers native tests with CTest.
- **Cognitive-financial integration:** `HybridCognitiveFinancialFramework` in `src/integration/master_integration.py` coordinates financial data access, AtomSpace-style data structures, bridges, and the Python ElizaOS framework. The root CMake file does not build the Python integration in `src/`.
- **Inference experiments:** `beastmode/` has an inference engine, backends, and benchmarking; its demo is separate from the native app.

## Repository Layout

| Path                                               | Purpose                                                  |
| -------------------------------------------------- | -------------------------------------------------------- |
| `gnucash/`                                         | Desktop app, UI, reports, and import/export              |
| `libgnucash/`                                      | Accounting engine and XML/SQL backends                   |
| `bindings/`, `common/cmake_modules/`               | Bindings and shared native build/test helpers            |
| `src/core/`, `src/financial/`                      | Data access, AtomSpace-style storage, financial analysis |
| `src/elizaos/`, `src/bridges/`, `src/integration/` | Agent features, adapters, orchestration                  |
| `src/hypergraph/`, `src/schemes/`, `src/plugins/`  | Scheme integration and TypeScript plugin sources         |
| `beastmode/`                                       | Python inference engine, optimizers, and benchmarks      |
| `doc/`, `docs/`                                    | Native documentation inputs and integration guides       |
| `scripts/`, `.github/workflows/`                   | Repository discovery, generation, and CI                 |
| `demo_*.py`, `test_*.py`                           | Standalone integration demos and tests                   |

## Development Workflow

### Native build and tests

Install native dependencies using `README.dependencies` and the package lists in `.github/workflows/ci-tests.yml` (WebKitGTK packages differ by distro). Use a separate build directory; CMake 3.14.5 or newer is required.

```bash
cmake -S . -B build -G Ninja
cmake --build build
cmake --build build --target check
```

The `check` target builds `testbuild` before running CTest. For test selection and release checks, see the native reference below.

### Python integration

Start with the mock-backed bridge smoke test. It exercises in-process behavior, not a live OpenCog server or a GnuCash build.

```bash
python3 -B test_integration_basic.py
bash "{baseDir}/scripts/dev-check.sh" /path/to/elizoscog
```

For broader Python tests, use a virtual environment and inspect `requirements.txt` and the imports of the specific test or demo. These dependencies are separate from the native build.

## Configuration

| Surface                   | Where to look                                                                                                                                                     |
| ------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Native build              | Root `CMakeLists.txt`: options such as `WITH_PYTHON`, `WITH_GNUCASH`, `WITH_SQL`, `WITH_AQBANKING`, and `WITH_OFX`                                                |
| Python runtime            | `create_default_elizaos_config()` in `src/elizaos/integration.py`, and the `elizaos` and `gnucash` entries passed to `HybridCognitiveFinancialFramework`          |
| Discovery/config examples | `.env.template` documents example settings. The discovery script reads `GITHUB_TOKEN` from the process environment; do not assume the runtime loads the template. |

Use sample or disposable SQLite data for integration work. Keep credentials out of the checkout.

## Task Decision Tree

- **Editing accounting, UI, imports, bindings, or native tests?** → Read `{baseDir}/references/native-development.md`.
- **Changing a bridge, financial reasoning, Scheme code, or BeastMode inference?** → Read `{baseDir}/references/cognitive-architecture.md`.
- **Configuring ElizaOS models, connectors, memory, dashboard, or a GnuCash data source?** → Read `{baseDir}/references/integration-config.md`.
- **Updating catalogs, generating integration files, or debugging discovery CI?** → Read `{baseDir}/references/repository-discovery.md`.

## Troubleshooting

- **CMake cannot find a library:** compare the error with `README.dependencies` and the CI packages. Disable an option only if it covers functionality the change does not need.
- **CTest finds tests but cannot launch them:** build the `check` target before running filtered CTest commands. Look at `build/Testing/Temporary/LastTest.log` for failures.
- **Python import fails:** run the intended entry point from the checkout root with the environment for that test; use the bridge smoke test to separate a lightweight regression from optional runtime dependencies.
- **Discovery output looks incomplete:** check whether the script printed that it used fallback data. Check that `data/repositories/` contains both input JSON files before regenerating docs.
