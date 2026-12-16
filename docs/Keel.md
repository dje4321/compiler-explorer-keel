# Keel

Keel is compiled by `keel`, a single binary with its runtime built in. It needs the GNU assembler and linker (`as`, `ld`,
`objcopy`) to build objects and executables, and `objdump` for the binary views.

## Compilers

`etc/config/keel.defaults.properties` defines one compiler per target triple, as `keel` always needs one:

| Compiler         | Target                          | Views                                                |
| ---------------- | ------------------------------- | ---------------------------------------------------- |
| `keel-linux`     | `x86_64-linux-none`             | assembly, binary object, binary, execution           |
| `keel-multiboot` | `x86_64-freestanding-multiboot` | assembly, binary object, binary (with `fn entry()`)  |
| `keel-uefi`      | `x86_64-uefi-none`              | assembly, binary object, binary (with `fn main(...)`) |

Only the Linux target executes: its programs are static executables with no C library. The other two need QEMU or UEFI
firmware.

The assembly and binary object views take any file, such as a few functions on their own: `keel asm` and
`keel build --compile-only` need no entry point, and keep the file's functions and what they use. The binary view and
execution link an executable, which needs the target's entry point (`fn main(*u64 argc, *[]*[]u8 argv) -> u8` on Linux).
A target given in the compiler options (`-t x86_64-uefi-none`) replaces the compiler's.

## Running it locally

Point the compilers at your `keel` in `etc/config/keel.local.properties`, which Git ignores:

```
compilers=&keel
defaultCompiler=keel-linux

group.keel.compilers=keel-linux:keel-multiboot:keel-uefi
group.keel.compilerType=keel
group.keel.instructionSet=amd64
group.keel.supportsBinary=true
group.keel.supportsBinaryObject=true
group.keel.supportsLibraryCodeFilter=true
group.keel.objdumper=/usr/bin/objdump
group.keel.versionFlag=--version
group.keel.versionRe=^keel \S+

compiler.keel-linux.exe=/usr/local/bin/keel
compiler.keel-linux.name=keel (x86_64-linux-none)
compiler.keel-linux.target=x86_64-linux-none
compiler.keel-linux.supportsExecute=true
# compiler.keel-linux.binutils=/opt/binutils/bin
```

and likewise for `keel-multiboot` and `keel-uefi`. `compiler.<id>.binutils` names the directory of `as`, `ld` and
`objcopy` when they are not on the `PATH` CE runs `keel` with. The UEFI target needs a `ld` that can write PE images
(`i386pep`), such as binutils built with all targets.

Then start CE with only Keel:

```
make dev EXTRA_ARGS="--language keel"
```

## Limitations

- A compilation is one file: `#use` finds no libraries, so code that uses keel-tests' `lib/` has to bring what it needs
  along.
- Symbols are shown as `keel` writes them (`ne_u64___square___ne_u64`); there is no demangler yet.
