# Keel

Keel is compiled by `keel`, a single binary with its runtime built in. It needs the GNU assembler and linker (`as`, `ld`,
`objcopy`) to build objects and executables, and `objdump` for the binary views.

## Compilers

`etc/config/keel.defaults.properties` defines one compiler per target triple, as `keel` always needs one:

| Compiler         | Target                          | Views                                                 |
| ---------------- | ------------------------------- | ----------------------------------------------------- |
| `keel-linux`     | `x86_64-linux-none`             | assembly, binary object, binary, execution            |
| `keel-multiboot` | `x86_64-freestanding-multiboot` | assembly, binary object, binary (with `fn main()`)    |
| `keel-bios`      | `x86_64-freestanding-bios`      | assembly, binary object (its image is a raw disk)     |
| `keel-uefi`      | `x86_64-uefi-none`              | assembly, binary object, binary (with `fn main(...)`) |

Only the Linux target executes: its programs are static executables with no C library. The others need QEMU or UEFI
firmware.

The assembly and binary object views take any file, such as a few functions on their own: `keel asm` and
`keel build --compile-only` need no entry point, and keep the file's functions and what they use. The binary view and
execution link an executable, which needs the target's entry point (`fn main(*u64 argc, *[]*[]u8 argv) -> u8` on Linux).
A target given in the compiler options (`-t x86_64-uefi-none`) replaces the compiler's.

## Demangling

`keel demangle` is the demangler: with the Demangle filter on, `ne_u64___square___ne_u64__ne_u64` reads
`square(u64, u64) -> u64`, `ne_Meters___ne_Meters__add___...` reads `Meters.add(...)`, and a big-endian `be_u16` reads
`be u16`. Symbols that are not Keel's, such as `_start`, stay as they are.

## Running it locally with Nix

With [keel-compiler](https://github.com/dje4321/keel-compiler) checked out beside this repository (or `KEEL_SRC`
naming it), `nix-shell` sets everything up and starts a local instance:

```
nix-shell
```

It installs CE's npm packages, builds `keel` into `.ce-local/bin`, writes `etc/config/keel.local.properties` for it
and the shell's binutils, and starts CE at http://localhost:10240. Leaving the shell stops it. Inside it, `ce-status`,
`ce-logs`, `ce-stop` and `ce-start` (which rebuilds `keel` first) manage the instance, and `ce-server` runs it in the
foreground. `CE_PORT`, `CE_HOST`, `CE_LANGUAGES` and `CE_AUTOSTART=0` change the defaults; `shell.nix` describes them.
CE runs the programs people send it, so it listens on localhost unless `CE_HOST` says otherwise.

## Running it locally by hand

Point the compilers at your `keel` in `etc/config/keel.local.properties`, which Git ignores:

```
compilers=&keel
defaultCompiler=keel-linux

group.keel.compilers=keel-linux:keel-multiboot:keel-bios:keel-uefi
group.keel.compilerType=keel
group.keel.instructionSet=amd64
group.keel.supportsBinary=true
group.keel.supportsBinaryObject=true
group.keel.supportsLibraryCodeFilter=true
group.keel.objdumper=/usr/bin/objdump
group.keel.versionFlag=--version
group.keel.versionRe=^keel \S+
group.keel.demangler=/usr/local/bin/keel
group.keel.demanglerArgs=demangle
group.keel.demanglerType=default

compiler.keel-linux.exe=/usr/local/bin/keel
compiler.keel-linux.name=keel (x86_64-linux-none)
compiler.keel-linux.target=x86_64-linux-none
compiler.keel-linux.supportsExecute=true
# compiler.keel-linux.binutils=/opt/binutils/bin
```

and likewise for `keel-multiboot`, `keel-bios` and `keel-uefi`. `compiler.<id>.binutils` names the directory of `as`, `ld` and
`objcopy` when they are not on the `PATH` CE runs `keel` with. The UEFI target needs a `ld` that can write PE images
(`i386pep`), such as binutils built with all targets.

Then start CE with only Keel:

```
make dev EXTRA_ARGS="--language keel"
```

## Limitations

- A compilation is one file and the standard library: `#use std/print` and the rest work, as the library is built into
  `keel`; other `#use`s find nothing.
