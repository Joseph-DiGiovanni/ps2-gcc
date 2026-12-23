# ps2-gcc

Compilers for the PlayStation 2's two processors, as shipped with the console's development tools,
built from GCC: C and C++ for the Emotion Engine (EE, MIPS R5900, target `ee`) and C for the I/O
processor (IOP, MIPS R3000A, target `mipsel-scei-elfl`).

This branch holds only this file and the licence. Each of the other branches builds one
release and builds the way GCC of that time did: `configure`, `make`, `make install` from a
build directory.

## Branches

### Emotion Engine

| Branch | Release | Based on | Host | Installs |
|---|---|---|---|---|
| `gcc-990721` | GNU 2.9-ee-990721 | egcs mainline of 1999-03-15 (`70c532b51d8`) | Linux | `bin/ee-gcc`, `ee-g++`, `ee-c++`, `ee-c++filt`; `lib/gcc-lib/ee/2.9-ee-990721/{cpp,cc1,cc1plus}` |
| `gcc-991111` | GNU 2.9-ee-991111 | the same | Linux | the same programs; `lib/gcc-lib/ee/2.9-ee-991111/{cpp,cc1,cc1plus}` |
| `gcc-991111a` | GNU 2.9-ee-991111a, which calls itself 2.9-ee-991111-01 | the same | Linux | the same programs; `lib/gcc-lib/ee/2.9-ee-991111-01/{cpp,cc1,cc1plus}` |
| `gcc-991111b` | GNU 2.9-ee-991111b | the same | Windows (or Linux, `--enable-win32-compat`) | the same programs; `lib/gcc-lib/ee/2.9-ee-991111/{cpp,cc1,cc1plus,specs}` |
| `gcc-991111-01` | GNU 2.9-ee-991111-01 | the same | Linux | the same programs; `lib/gcc-lib/ee/2.9-ee-991111-01/{cpp,cc1,cc1plus}` |
| `gcc-2.96-001003-1` | GNU 2.96-ee-001003-1 | GCC mainline of 2000-08-22 (`3b67968071`) | Linux | the same programs, `ee-cpp`; `lib/gcc-lib/ee/2.96-ee-001003-1/{cpp0,tradcpp0,cc1,cc1plus,collect2,specs}` |
| `gcc-3.2-030926` | GNU 3.2-ee-030926 | GCC mainline of 2002-03-16 (`be09037bdd8`) | Linux | the same programs, `ee-cpp`, `ee-gcov`, `ee-gccbug`; `lib/gcc-lib/ee/3.2-ee-030926/{cpp0,tradcpp0,cc1,cc1plus,collect2,specs,include}` |
| `gcc-3.2-040921` | GNU 3.2-ee-040921 | the same | Linux | the same, in `lib/gcc-lib/ee/3.2-ee-040921` |
| `gcc-sn-2.73a` | SN Systems' GCC 2.95.2 SN BUILD 2.73a | GCC 2.95.2 release (`17b916df3`) | Windows (or Linux, `--enable-win32-compat`) | `lib/gcc-lib/ee/2.95.2/{cpp,cc1,cc1plus}` |
| `gcc-sn-2.74` | SN Systems' GCC 2.95.2 SN BUILD 2.74 | the same | the same | the same |
| `gcc-sn-1.07` | SN Systems' GCC 2.95.3 SN BUILD 1.07 | GCC 2.95.3 release (`7f236610e99`) | the same | `lib/gcc-lib/ee/2.95.3/{cpp,cc1,cc1plus}` |
| `gcc-sn-1.14` | SN Systems' GCC 2.95.3 SN BUILD 1.14 | the same | the same | the same |
| `gcc-sn-1.36` | SN Systems' GCC 2.95.3 SN BUILD 1.36 | the same | the same | the same |

Programs for Windows hosts get `.exe` names. The branches with a driver also install
`lib/libiberty.a` and manual pages. The drivers of `gcc-990721`, `gcc-991111`, `gcc-991111a` and
`gcc-991111-01` have their specs built in and install no `specs` file.

2.9-ee-991111 and 991111a generate the same code and differ in their version strings;
2.9-ee-991111-01 also puts two nops before single-precision divides and square roots.

The branches reproduce the output of the releases, and with it their bugs. They were compared with
the releases on random C files of one to three functions, at least 46,000 for each branch; on
4,000 to 16,000 random C++ files each; on 5,900 preprocessed source files; and on the 5,200 files of
GCC's own testsuite of 2002, with four or more sets of options. The I/O processor's C compiler was
compared on about 100,000 random functions. That does not cover everything. Known differences:

- In about one of a thousand random C++ files, an exception table of GNU 2.9 or of an SN release lacks
  an entry that the branch has. The releases drop a handler if the memory of its label has been used
  again, which can depend on the length of the source file's name.
- `gcc-990721`, `gcc-sn-2.73a` and `gcc-sn-2.74` can differ in a loop that is counted down by a variable
  amount: the releases take the amount from memory that they have not set.
- `gcc-2.96-001003-1` can differ in source files so large that the compiler collects garbage while it
  compiles them, as in 16 of the 5,900 source files. The output of the release itself changes there with
  the name of the source file.
- The 3.2 releases can write two different outputs for the same file from one run to the next, because
  the loop optimizer reads memory that it has not set. The `gcc-3.2` branches do the same.
- With `-g`, GNU 2.9, 2.96 and 3.2 and the SN releases give a variable-length array without a register a
  number read from past the end of a table; the branches give 0.
- With `-mips16`, which the EE does not support, `gcc-990721`, the `gcc-991111` branches and
  `gcc-2.96-001003-1` differ in a few functions of a hundred. With `-mint64`, the `gcc-3.2` branches
  differ in some calls of `memcpy`, and with `-mabicalls`, `gcc-2.96-001003-1` in some functions with
  nonlocal labels.
- Some internal errors and crashes of the releases do not occur here, and the line of the compiler's
  source in the message of an internal error can differ. GNU 2.9-ee-991111 crashes, with `-O`, at calls of
  library functions for arithmetic in a C++ function that destroys objects; SN BUILD 1.07 and later stop
  at most `float` code with `-msoft-float`; and the 3.2 releases stop at every use of
  `__builtin_mips5900_vrxor`, for which the `gcc-3.2` branches give an error.
- The preprocessors of GNU 2.9 and of SN use a line number that they have not set for an unterminated
  `L"..."`, and write past the end of a buffer at a character constant of more than about eight characters
  in `#if`.

The SN releases are compilers only; SN shipped no driver of its own. A driver for them is built
from `gcc-991111b` with `--with-driver-version=2.95.3` (below).

### I/O processor

| Branch | Release | Based on | Host | Installs |
|---|---|---|---|---|
| `iop-gcc-2.8.1` | GNU 2.8.1 for `mipsel-scei-elfl` | GCC 2.8.1 release (`d0ec45ebce6`) | Linux | `bin/iop-elf-gcc`; `lib/gcc-lib/mipsel-scei-elfl/2.8.1/{cpp,cc1}` |

Only the C compiler is built. The driver has its specs built in, and no `libgcc` or headers are
installed.

### Related repositories

The GNU assemblers and linkers that go with these compilers are in
[ps2-binutils](https://github.com/Joseph-DiGiovanni/ps2-binutils), SN Systems' assembler in
[ps2eeas](https://github.com/Joseph-DiGiovanni/ps2eeas) and its linker in
[ps2ld](https://github.com/Joseph-DiGiovanni/ps2ld), and the programs that make IOP modules (IRX
files) in [iop-tools](https://github.com/Joseph-DiGiovanni/iop-tools).

### How the branches relate

Each release grows out of the one before it. A box named after a branch ends at its tip and names
the release it builds.

```mermaid
flowchart TD
  egcs["<b>master</b><br>egcs mainline<br>1999-03-15"]
  n72["<b>gcc-990721</b><br>2.9-ee-990721"]
  n["<b>gcc-991111</b><br>2.9-ee-991111"]
  a["<b>gcc-991111a</b><br>2.9-ee-991111a"]
  o1["<b>gcc-991111-01</b><br>2.9-ee-991111-01"]
  b["<b>gcc-991111b</b><br>2.9-ee-991111b"]
  m296["GCC mainline<br>2000-08-22"]
  g296["<b>gcc-2.96-001003-1</b><br>2.96-ee-001003-1"]
  m32["GCC mainline<br>2002-03-16"]
  g32["<b>gcc-3.2-030926</b><br>3.2-ee-030926"]
  g324["<b>gcc-3.2-040921</b><br>3.2-ee-040921"]
  rel2["GCC 2.95.2 release<br>1999-10-25"]
  s273["<b>gcc-sn-2.73a</b><br>SN BUILD 2.73a"]
  s274["<b>gcc-sn-2.74</b><br>SN BUILD 2.74"]
  rel["GCC 2.95.3 release<br>2001-03-16"]
  s107["<b>gcc-sn-1.07</b><br>SN BUILD 1.07"]
  s114["<b>gcc-sn-1.14</b><br>SN BUILD 1.14"]
  s136["<b>gcc-sn-1.36</b><br>SN BUILD 1.36"]
  r281["GCC 2.8.1 release<br>1998-03-02"]
  iop["<b>iop-gcc-2.8.1</b><br>2.8.1 for the IOP"]
  egcs --> n72 --> n
  n --> a --> o1
  n --> b
  egcs --> m296 --> g296
  egcs --> m32 --> g32 --> g324
  egcs --> rel2 --> s273 --> s274
  egcs --> rel --> s107 --> s114 --> s136
  r281 --> iop
```

- `gcc-990721` adds the ee target to the egcs mainline: the R5900, its optimizer and front end
  changes, and tests. `gcc-991111` takes that further, with load motion and edge based lazy code
  motion among others.
- `gcc-991111a` only changes the version, and `gcc-991111-01` adds the divide nops to it.
- `gcc-991111b` adds the VU0 registers, the Windows build, `--enable-win32-compat` and options to
  `gcc-991111`.
- `gcc-2.96-001003-1` and `gcc-3.2-030926` start from later points of the GCC mainline. They take a
  number of later public commits first, with their authors and dates, and then add the ee target and
  the changes the releases have of their own. `gcc-3.2-040921` adds the few changes of that release.
- The SN branches start from the GCC 2.95.2 and 2.95.3 releases, one line for each.
- `iop-gcc-2.8.1` starts from the GCC 2.8.1 release, which left the line of the others in 1997. It
  adds the files the release has and the repository lacks, the target, a build with current host
  compilers, and tests.

## Requirements

- GCC (any current version) able to build 32-bit x86 programs: `gcc -m32` with 32-bit C
  library development files.
- Bison 3 and flex for `gcc-2.96-001003-1`, whose parsers are made during the build. The other branches
  hold their parsers as C files.
- For Windows programs: the MinGW-w64 cross tools for i686 (`i686-w64-mingw32-gcc`, `-ar`,
  `-ranlib`, ...) on `PATH`. The programs run on Windows, or on Linux under a Win32 loader
  such as [wibo](https://github.com/decompals/wibo) or Wine. Under wibo they need one that
  starts each thread with an empty exception-handler chain, as Windows does (wibo 1.2.0 does
  not; the `teb-exception-list` branch of
  [Joseph-DiGiovanni/wibo](https://github.com/Joseph-DiGiovanni/wibo) does).

## Building

Every branch builds from a directory named `build` inside the source tree, with `configure`
run as `../configure`, or `../gcc/configure` on `iop-gcc-2.8.1` (some messages name the
compiler's sources relative to the build directory, `../../gcc/toplev.c`).
`contrib/gcc_update --touch` after a checkout gives the generated files their proper time stamps,
so that `make` does not try to regenerate them.
`PREFIX` is where `make install` puts the programs; the releases were configured with
`--prefix=/usr/local/sce/ee/gcc`. The installed programs find each other relative to their own
location, so the tree can be moved.

### `gcc-991111b` and the SN releases

Windows programs, as the originals were (a Canadian cross: built on Linux, running on Windows,
compiling for the EE):

```sh
git clone -b gcc-991111b https://github.com/Joseph-DiGiovanni/ps2-gcc.git ps2-gcc
cd ps2-gcc
contrib/gcc_update --touch
mkdir build && cd build
../configure --build=i686-pc-linux-gnu --host=i686-w64-mingw32 --target=ee --prefix=PREFIX
make
make install
```

Native Linux programs that behave like the Windows ones (Windows structure layout, libiberty's
obstack, CR LF text files, the Windows C library's number formatting):

```sh
CC="gcc -m32" ../configure --host=i686-pc-linux-gnu --target=ee --enable-win32-compat --prefix=PREFIX
```

For the SN releases, clone their branches, `-b gcc-sn-1.14` for example; the commands are the
same.

### A driver for SN's 2.95.3

On `gcc-991111b`, `--with-driver-version=2.95.3` builds the 2.9-ee-991111b driver alone, set up
to run the compilers of GCC 2.95.3: it installs only `bin/ee-gcc` and
`lib/gcc-lib/ee/2.95.3/specs`. Install it and one of the SN releases into the same `PREFIX`, in
either order, for a complete 2.95.3 tool chain:

```sh
../configure --build=i686-pc-linux-gnu --host=i686-w64-mingw32 --target=ee \
  --with-driver-version=2.95.3 --prefix=PREFIX
make
make install
```

### `gcc-990721`, `gcc-991111`, `gcc-991111a`, `gcc-991111-01`, `gcc-2.96-001003-1` and `gcc-3.2`

Native Linux programs. For `gcc-991111-01`, and likewise for the others:

```sh
git clone -b gcc-991111-01 https://github.com/Joseph-DiGiovanni/ps2-gcc.git ps2-gcc
cd ps2-gcc
contrib/gcc_update --touch
mkdir build && cd build
CC="gcc -m32" ../configure --host=i686-pc-linux-gnu --target=ee --prefix=PREFIX
make
make install
```

### `iop-gcc-2.8.1`

```sh
git clone -b iop-gcc-2.8.1 https://github.com/Joseph-DiGiovanni/ps2-gcc.git ps2-gcc
cd ps2-gcc
contrib/gcc_update --touch
mkdir build && cd build
CC="gcc -m32" ../gcc/configure --host=i686-pc-linux-gnu --target=mipsel-scei-elfl --prefix=PREFIX
make
make install
```

## Tests

Each EE branch has a testsuite in `gcc/testsuite/ee/`. It runs the native Linux programs
(`--enable-win32-compat` builds of `gcc-991111b` and the SN releases) after `make install`:

```sh
make -C build/gcc check-ee
```

That of `iop-gcc-2.8.1` is in `gcc/testsuite/iop/`: `make -C build check-iop`.

## Licence

GCC is free software, distributed under the GNU General Public License, version 2 or later
([COPYING](COPYING)); its libraries under the GNU Library General Public License
([COPYING.LIB](COPYING.LIB)). Both files are copied from the `master` branch.
