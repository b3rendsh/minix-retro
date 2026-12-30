# minix16hd_cmd
Upgrade minix 1.5.10 commands to 1.6.25

- 1.6.25 commands upgrade
- normalized make recipes for commands
- updated fixbin script
- backup of 1.5 commands in /old

>[!NOTE]  
> Not all commands are tested or work correctly, see TODO section below.

## Step 1 - Create commands upgrade archive

Create a 16_cmd.tar archive of the latest commands sources in the 1.6.25.kr work directory with relative paths from usr/src.

[1.6.25 Commands sources](../usr/1.6.25.kr/src/commands/)


## Step 2 - Upload and extract archive on the minix /usr/src filesystem 

Copy minix16hd_kr.img to minix16_cmd.img

Upload the 16_cmd.tar archive to the 2nd TOS harddisk drive D:

Start minix and login as root.

Remove the commands sources in the /usr/src directory:
```
# cd /usr/src
# rm -rf commands
```

Get and extract the 1.6 commands sources:  
```
# tosread /dev/hd2 16_cmd.tar >16_cmd.tar
# tar xv 16_cmd.tar
# rm 16_cmd.tar
```

## Step 3 - Backup 1.5 commands

Permanent backup of the 1.5 bin utils in /usr/local/bin  
Temporary backup of all 1.5 commands in /old (superuser access only)
Remove linked files in /old
```
# for i in chmem nm size strip; do cp /usr/bin/$i /usr/local/bin/$i.15; done
# mkdir /old
# cp /bin/* /old
# cp /usr/bin/* /old
# chmod 700 /old
# cd /old
# rm -f chip uncompress zcat ex vi view
# rm -f tosdir tosread toswrite
```

## Step 4 - Build compiler utilities

#### Build chmem and size for the new binary header format
```
# cd /usr/src/commands/simple
# make chmem
# cp chmem /usr/bin
# make size
# cp size /usr/bin
```
>[!NOTE]  
>Right after the new chmem binary is created in the make recipe, it is used to change it's own stacksize.

#### Rebuild cc and cv again with the 1.6 lib
```
# cd /usr/src/commands/atari
# make cc
# cp cc /usr/bin
# make cv
# cp cv /usr/lib
```

#### Build the new chown

The new chown command can change both owner and group.
```
# cd /usr/src/commands/simple
# make chown
# cp chown /usr/bin
# cd /usr/bin
# rm -f chgrp
# ln chown chgrp
```

#### Build make
```
# cd /usr/src/commands/make
# make install
```

## Step 5 - Build all commands
```
# cd /usr/src/commands
# make
#
# make install
```
>[!NOTE]  
> Building all commands can take 5 hours or more to complete.  
> Review the Makefile(s) if you want to install commands incrementally.  
> The new ls -l displays (non blocking) errors while the old /etc/mtab format is used.  
> The new zmodem file transfer fails with large files (1MB+).

## Step 6 - Configure environment

#### Update psdatabase
```
# ps -U
```
#### Update terminal configuration

If the kernel was compiled with two consoles then update /etc/ttys:
```
100
101
1f2
```
Create the tty2 device:
```
# cd /dev
# mknod tty2 c 4 2
# chmod 666 tty2
```
Also add the tty2 entry in the /dev/Makedev script.

#### Configuration file uname

Create a text file /etc/uname:
```
MINIX
retro
1.6
25
ATARI_ST
N/A
```
The second line `retro` can also be any other name to your liking. See simple/uname.c for an explanation.

#### Convert binaries without source
```
# cd /usr/bin
# binconv as
# binconv elle
# binconv ellec
#
# cd /usr/lib
# binconv cem
# binconv cg
# binconv cpp
# binconv ld
# binconv opt
```

#### Cleanup and backup disk image

Remove obsolete 1.5 binaries:
```
# cd /usr/bin
# rm -f stterm read_tty write_tty format virecover weidertc
```

Logout with `Ctrl-D`

Boot into TOS  
Remove D:\16_CMD.TAR

Save disk image: minix16hd_cmd.img

## TEST

To test the integrity of the new system build and run the test programs.

Login as root.

While we are on a V1 filesystem, a compiler flag must be added to test/Makefile.  
Replace:  
`CFLAGS= -O -D_MINIX -D_POSIX_SOURCE -I/include`  
with:  
`CFLAGS= -O -D_MINIX -D_POSIX_SOURCE -DV1_FILESYSTEM -I/include`

Test 8,9 and 35 won't work (yet) with K&R. Remove them from the list in the test/run script.

Build the test programs as root and then run the tests as user `ast`.
```
$ cd /usr/src/test
$ run
```
All tests should run ok.

>[!NOTE]
> Building all test programs takes appr. 1 hour to complete.  
> Running all tests can take 1 hour or more to complete.  
> The test programs themselves are known to have many little bugs, if an error is reported then retry that individual failed test after a reboot.

**Backup disk image**

Save disk image: minix16hd_test.img

## TODO

#### Build and test new programs

advent: adventure game  
bc: gnu calculator  
life: Conway's game of life  
gomoku: 5 in a row game

#### Resolve known issues

1. K&R compiler/lib errors when compiling `mdb` and `de` commands.  
2. Zmodem receive file (rz) fails with very large files: "longj error"
3. Test errors, probably related to the K&R library: test 8,9 and 35

#### Cleanup old commands

Remove the temporary backup of old 1.5 commands in the /old directory.
