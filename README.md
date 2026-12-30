# BentonOS

A hobby x86 operating system built from scratch, named after
Benton, an Australian Cattle Dog affectionately known as
"The Senator."

## About

BentonOS is a personal educational project exploring how
computers and operating systems work from the ground up.

I am not a software engineer by profession. I am using this
project to learn computer architecture, assembly language,
memory management, hardware interfaces, and kernel development.

AI serves as a tutor and technical reference throughout the
project, while I write, assemble, test, and debug the code.

## Current Version: v0.0.10

BentonOS currently runs as a 512-byte, 16-bit x86 BIOS
bootloader written in NASM assembly with a separate disk sector

Implemented features:

- Processor and stack initialization
- BIOS-based display and keyboard input
- Reusable string printing and comparison routines
- Bounded keyboard input buffer
- Interactive command prompt
- Command dispatcher
- `help` and `version` commands
- BIOS disk reading
- Disk error handling
- Loading data into RAM

## Building and Running

Requirements:
- NASM
- QEMU

Assemble and build disk image:

```bash
nasm -f bin boot.asm -o boot.bin
nasm -f bin sector2.asm -o sector2.bin
cat boot.bin sector2.bin > bentonos.img
```

Run:

```bash
qemu-system-i386 -drive format=raw,file=bentonos.img
```

## Development Environment

- Apple Mac Studio (ARM64)
- Visual Studio Code
- NASM
- QEMU
- Lenovo ThinkPad T430s (bare-metal test platform)

## Roadmap

- [x] Bootable x86 boot sector
- [x] Text output
- [x] Keyboard input
- [x] Basic command interpretation
- [X] Keyboard editing and backspace handling
- [X] Disk sector access
- [ ] Second-stage bootloader
- [ ] Protected mode
- [ ] C-based kernel
- [ ] Interrupt handling
- [ ] Memory management
- [ ] Hardware drivers
- [ ] Filesystem
- [ ] Process management
- [ ] Native command shell

## Development Philosophy

Understand every layer before moving to the next.

The objective is not to build the fastest or most sophisticated
operating system, but to understand how one works.

## Executive Leadership

- Benton (The Senator) — Commander in Chief
- Albus — Chief Technology Officer
- Frenchie — Chief Disruption Officer

The Senator is online.

## License

BentonOS is licensed under the MIT License.
See [LICENSE](LICENSE) for details.