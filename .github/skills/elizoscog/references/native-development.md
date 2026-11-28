# Native GnuCash Development

## Where to make changes

- Accounting objects and engine tests: `libgnucash/engine/` and `libgnucash/engine/test/`.
- Storage: `libgnucash/backend/xml/`, `libgnucash/backend/sql/`, and `libgnucash/backend/dbi/`.
- Desktop: `gnucash/gnome/`, `gnucash/gtkbuilder/`, and `gnucash/ui/`. Reports live in `gnucash/report/`; imports and exports in `gnucash/import-export/`.
- Bindings: `bindings/`. Test registration helpers: `common/cmake_modules/GncAddTest.cmake`. Check the nearest `CMakeLists.txt` for the module's sources and tests.

## Build options

| Option           | Default | Effect                                                                                                           |
| ---------------- | ------- | ---------------------------------------------------------------------------------------------------------------- |
| `WITH_GNUCASH`   | ON      | Includes the `gnucash/` app subdirectory in the build.                                                           |
| `WITH_SQL`       | ON      | Enables the libdbi-based SQL backend.                                                                            |
| `WITH_AQBANKING` | ON      | Enables AqBanking support.                                                                                       |
| `WITH_OFX`       | ON      | Enables LibOFX support.                                                                                          |
| `WITH_PYTHON`    | OFF     | Enables the native Python plugin and bindings; it does not install the separate Python integration dependencies. |

See `README.dependencies` for prerequisites. To match the configure step in the Linux `ci-tests` workflow, explicitly enable Python bindings and set an installation prefix:

```bash
cmake -S . -B build -G Ninja -DWITH_PYTHON=ON -DCMAKE_INSTALL_PREFIX="$PWD/build/install"
cmake --build build
```

## Test and package targets

```bash
cmake --build build --target check
(cd build && ctest -N)
(cd build && ctest --output-on-failure -R 'pattern')
```

Use the listing to select a real test name for `-R` (a regular expression). The Ubuntu 22.04 job in `.github/workflows/ci-tests.yml` runs `ninja distcheck` after building; the Address Sanitizer job sets `CMAKE_BUILD_TYPE=Asan` and runs `ninja check`. Use `distcheck` for changes to distribution inputs, not in place of a focused test during iteration. Check `build/Testing/Temporary/LastTest.log` on failures.
