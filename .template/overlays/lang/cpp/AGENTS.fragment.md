### C / C++ (CMake)

- Configure/build/test only through presets: `cmake --preset dev`, `cmake --build --preset dev`, `ctest --preset dev`.
- Needs a system C++ compiler plus clang-format and clang-tidy on PATH (from your OS or LLVM).
- Warnings are errors (`-Werror`); `compile_commands.json` is generated in `build/dev` for tools.
