# MIDI player for x16-PRos

The simplest possible midi player for the [x16-PRos](https://github.com/PRoX2011/x16-PRos) operating system.

> [!CAUTION]
> The midi driver was NOT created by the PRos developer. 
> It was originally intended for Windows 3.1. 
> The source code for it was not found.

## Compilation 

```
chmod +x build-linux.sh
./build-linux.sh
```

## Installing 

```
chmod +x install.sh
./install.sh <path/to/x16pros.img
```

## Usage

On PRos terminal type:

```
MIDIPLAY.BIN <FILE.MID>
```

> [!NOTE] 
> QEMU isn't suitable for testing a MIDI player, as it can't properly emulate a sound blaster. Use DOSBox.
