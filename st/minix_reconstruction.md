# Reconstruction of Minix ST

Reconstruction of minix for the Atari ST from the official 1.5 diskette release to a 1.6.25 K&R updated harddisk image.

The target system is an original Atari 1040ST with 1MB RAM, one DD diskette drive and 106MB ACSI2STM harddisk.

## Resources

- Minix Manual for the Atari ST (1988)
- Minix 1.5 reference manual (1991)
- Minix ST 1.5 diskettes (set of 10 ST disk images)
- Minix 1.6.25 tarball from Hans Ottevanger (beastielabs.net)
- Hatari 2.4.1 (or newer)
- Reference Atari ST hardware, nul-modem cable, diskettes and sd media
- Modern PC with posix compliant OS (e.g. Linux Mint 22.3)

A copy of the disk images can be found in the zip files in the [img](img/) folder.  
Reconstruction steps can be skipped by using one of these disk images.

## Disk images

| Version     | Description                                                   | Disk image     | Status         |
|-------------|---------------------------------------------------------------|----------------|----------------|
| 1.5.10      | [minix 1.5.10 on harddisk baseline](docs/minix15hd_base.md)   | minix15hd_base | done           |
| 1.5.10      | [update baseline to reference system](docs/minix15hd_ref.md)  | minix15hd_ref  | done           |
| 1.5.10      | update minix utilities                                        | minix15hd_upd  | in progress    |
| 1.6.25.kr   | [upgrade K&R compiler and kernel](docs/minix16hd_kr.md)       | minix16hd_kr   | done           |
| 1.6.25.kr   | build and test all commands on 1.6.25                         | minix16hd_cmd  | test           |
| 1.6.25.kr   | upgrade partitions from v1 to v2 fs                           | minix16hd_fs   | not started    |
| 1.6.25.kr   | minix enhancements for 1.6.25                                 | minix16hd_upd  | not started    |


## Documentation

[Minix 1.5 howto](docs/minix15hd_howto.md)

**Detailed changes from 1.5.10 to 1.6.25**  
(work in progress)

## Enhancement ideas

- PC minix v1 or v2 compliant filesystem for the Atari ST (little endian conversion)
- RS232 speed upgrade from 9600 to 19200 baud
- Port GNU utilties to Minix ST 1.5.10 / 1.6.25
- Port (parts of) newer 16-bit PC versions of minix to the Atari ST, up to 2.0.4

## Notes

#### Version numbers

Unless mentioned otherwise:  
Version 15 = 1.5 = 1.5.10  
Version 16 = 1.6 = 1.6.25

#### Make commands in 1.6.25

- the commands make recipes are normalized and a Makefile is added at the top level
- commands that won't compile (yet) with the K&R compiler are excluded from all
- the fixbin script is refactored

After you make and install the compiler utilities once, it is now possible to build all with one instruction.
