# A small CMake helper for C++20 modules

I’ve been experimenting with C++ modules across different compilers and build systems, and ended up writing a small CMake helper script that makes the whole thing much less painful.

It doesn’t try to reinvent module support — it relies on CMake’s native named-module features and only adds a thin layer of convenience (shorter target definitions, optional header-unit helpers, and clean presets for Clang/GCC/MSVC).

If you’re playing with modules or want a minimal, practical setup without extra tooling, you might find it useful.

If you want to see larger example, you can check my older project, fully rewritten to use C++ modules:
👉 https://github.com/basvas-jkj/oul (it fails to compile currently)

I also tried to create newer script which requires manually declare modules and they dependencies.
It was supposed to allow faster compilation without dependency scanning but it would be very unnatural
to use. I generally lost interest in C++ modules in CMake so it's not finished.
You can find my results in branch `manual_modules`.

## Recommended tools

- GCC or Clang on Linux (either libc++ or libstdc++) - Ninja generator only
- MSVC on Windows with Visual Studio generator
- MinGW-based Clang toolchain

Most common Clang distribution of Windows won't work because CMake doesn't support module std
from MSVC STL - only MSVC with Visual Studio generator can handle this because it has it's own
support of modules. Other combinations (MSVC + Ninja or ClangCl + Visual Studio) cannot be used.
So if you want to try using Clang on Windows with C++ modules, try [LLVM-MinGW](https://github.com/mstorsjo/llvm-mingw). You can also check [my own LLVM distribution](https://github.com/projekt-jkj/llvm_moduly)
but it is still in development and is definitely less mature then other distributions.

## More info

- [Czech version](https://github.com/basvas-jkj/cpp_modules/blob/main/info.cs.txt)
- [English version](https://github.com/basvas-jkj/cpp_modules/blob/main/info.en.txt)