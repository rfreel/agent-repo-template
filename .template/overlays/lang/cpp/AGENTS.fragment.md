### C / C++ (CMake)

- Configure/build/test only through presets: `cmake --preset dev`, `cmake --build --preset dev`, `ctest --preset dev`.
- Needs a C++ compiler on PATH (clang-format and clang-tidy come from mise). `mise run gates` builds and tests under ASan + UBSan (`--preset asan`).
- Warnings are errors (`-Werror`); `compile_commands.json` is generated in `build/dev` for tools.
