# OpenAL Soft package for Rekindled Viewer (Windows x64)

This is the official [OpenAL Soft](https://github.com/kcat/openal-soft) 1.24.3, **unmodified**, built for Windows x64 and packed as an autobuild package for [Rekindled Viewer](https://github.com/LuvinkaRekindled/rekindled-viewer). There is no fork and no patch here: only the build and packaging scripts, and the finished package under [Releases](../../releases).

## Using it

The viewer's `autobuild.xml` already points at the release package, so building the viewer downloads it for you. Nothing to do.

## What is in the package

- `include/AL/`: the OpenAL headers
- `lib/release/OpenAL32.dll` and `OpenAL32.lib`
- `LICENSES/openal-soft.txt`
- `VERSION.txt`

## Building it yourself

1. Get the OpenAL Soft 1.24.3 source (the release here carries a copy of it).
2. In a command prompt: `build.bat <source folder> <build folder>` (Visual Studio 2022 with its CMake and Ninja).
3. In a bash shell with `tar` and `zstd`: `./pack.sh <source folder> <build folder>`.

## License

OpenAL Soft is free software under the GNU Library General Public License, version 2 or later; its license text is in the package. The source of the binary is the unmodified 1.24.3 release, attached to the release here and available from the [OpenAL Soft project](https://github.com/kcat/openal-soft/tree/1.24.3).
