# vmdispxp-prebuilt

Prebuilt binaries of [`f1nalspace/vmdispxp`](https://github.com/f1nalspace/vmdispxp) (commit `d83d93a`) and small helper tools for Windows 2000/XP guests running on QEMU standard VGA (`-vga std`, `PCI\VEN_1234&DEV_1111`).

Provided as-is for convenience if you prefer not to cross-compile them yourself. No QEMU binaries, OpenGL ICD DLLs, or OS files are included.

## Contents

### `prebuilt/`
- `driver/qemump.sys` — Bochs VBE miniport driver (`Subsystem 5.1 NT native`, imports `ntoskrnl.exe`, `videoprt.sys`)
- `driver/qemudisp.dll` — XPDM display driver (`Subsystem 5.1 NT native`, imports only `win32k.sys`)
- `driver/fvm3dx.inf` — upstream INF (`fvm3dx32.dll`)
- `driver/fvm3dx-qmfxgl32.inf` — variant targeting `qmfxgl32.dll`
- `tools/instdrv.exe` — minimal PnP driver installer for `PCI\VEN_1234&DEV_1111`
- `tools/MODES.EXE` — lists available modes and sets/persists one (`CDS_UPDATEREGISTRY`)
- `tools/GDIBENCH.EXE` — guest GDI benchmark
- `tools/DDBENCH.EXE` — guest DirectDraw benchmark
- `install-vmdispxp.bat` — optional helper script for installing inside the guest

### `src/`
- `vmdispxp/` — unmodified source from `f1nalspace/vmdispxp` (`d83d93a`)
- `instdrv/instdrv.c` — source for `instdrv.exe`

Checksums for `prebuilt/` are in `SHA256SUMS.txt`.

## Usage

1. Boot your Windows 2000/XP guest with QEMU `-vga std`.
2. Copy `prebuilt/` into the guest (or mount it as an ISO).
3. Install `driver/fvm3dx.inf` (for `fvm3dx32.dll`) or `driver/fvm3dx-qmfxgl32.inf` (for `qmfxgl32.dll`) via Device Manager or `tools/instdrv.exe`.
4. Supply your own OpenGL ICD DLL in `C:\WINDOWS\SYSTEM32\` if you want system-wide OpenGL passthrough.
5. Optionally run `tools/MODES.EXE 1024 768 32` to persist a default display mode in the registry (otherwise fullscreen mode changes may revert to `640x480`).

Alternatively, place `qmfxgl32.dll` at `prebuilt/icd/qmfxgl32.dll` and run `prebuilt/install-vmdispxp.bat` as Administrator inside the guest.

## Building from Source

With `i686-w64-mingw32-gcc` (GCC 13, `gcc-mingw-w64-i686` + `binutils-mingw-w64-i686`):

```bash
cd src/vmdispxp
make
```

For `instdrv.exe`:

```bash
i686-w64-mingw32-gcc -O2 -march=i686 -o instdrv.exe src/instdrv/instdrv.c -lnewdev -lsetupapi
```

## License

GPL-2.0-or-later. See `LICENSE` and `src/vmdispxp/README.md` for upstream credits.
