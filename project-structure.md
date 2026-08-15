# Project Structure Guide

This project has been migrated to a new structure where I am going to maintain it as per below structure

## structure

CGProject/
├─ src/
├─ include/
├─ libs/
├─ build/
├─ tests/
└─ docs/

### src/

- heart of the project where all `.cpp` files live.
- contains implementation details, body of function and definitions of class methods and core logic of application

### include/

- as `src/` is how then `include/` is what
- contains public header files `.h or .hpp` or part defines public API

### libs/

- place of external libraries for the project
- place for compiled files (`.a`, `.lib`, `.so`, `.dll`) and their header keep them in dedicated folder prevent third-part code from getting mixed in project core logic code

### build/

- all the output of build process should go.
- Includes:
  - Object files (`.o`, `.obj`)
  - Library files (`.a`, `.lib`, `.so`, `.dll`)
  - Executables
  - Build System files (e.g. Makefiles, Visual studio solutions)

### Other common directories

- `tests/` : for automated test scripts
- `docs/` : for documentation files, explaining how project works
- `assets/` or `data/`: for non-code resources application need at runtime. E.g: images, fonts, configs or 3D models
- `tools/`:  for utility scripts or small programs used during development, but not part of final product (e.g. : a script to format code or generate asset files)
