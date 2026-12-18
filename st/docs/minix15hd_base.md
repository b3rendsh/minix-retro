# minix15hd_base
Instructions to create a harddisk image with minix 1.5.10 for the Atari ST.

The 106MB harddisk is split into following partitions:  
- 15MB TOS minix boot and utility programs  
- 30MB TOS minix source files  
- 30MB minix root directory  
- 30MB minix usr directory  
- 1MB unused / scratch area at the end of the disk

The default Minix kernel will boot with the root directory on a 256KB ramdisk.

The minix kernel can be rebuilt from source e.g. with changed keyboard mapping and/or no ramdisk.

>[!NOTE]
> 1. The minix v1 filesystem for ST is not compatible with the minix v1 filesystem for PC because multi-byte values are stored in big endian instead of little endian.
> 2. The Minix v1 filesystem has a limitation of 14 character filenames and maximum 64MB partition size.
> 3. It is generally recommended for TOS 1.00 and TOS 1.02 to have a harddisk boot partition of less than 16MB, although this probably depends on what harddisk driver is used.

## Prerequisites

- Atari ST with 1MB RAM, TOS 1.04, 106MB harddisk, 720KB DD diskdrive  
- Atari Minix 1.5 for ST 10 diskettes (st images provided)
- Minix 1.5 reference manual (pdf provided)
- Hatari 2.4.1 or newer and TOS 1.04US ROM image  
- ICDPRO 6.5.5 harddisk driver and utility diskette image  
- Modern PC with recent Linux distribution or equivalent  
- Basic user knowledge of Atari ST and Unix  

## Step 1 - Create a bootable partitioned harddisk image

Create a blank harddisk image of 106MB:  
`dd if=/dev/zero of=minix15hd_blank.img count=106 bs=1M`

#### Start Hatari with following configuration

- System: ST  
- Memory: 1Mib  
- ROM: TOS1.04US  
- Floppy: icdpro655.st  
- Harddisk: minix15hd_blank.img
	
The machine should boot with the ICDPRO driver.

#### Use A:\ICDFMT.PRG to partition the disk

![partitions](images/minix15hd_partitions.png)

    Partition entire hard disk and quit
	
#### Use A:\HDUTIL.PRG to set the boot configuration  

    Select [Boot] Set Harddisk Auto Boot  
    Select drive C  
    Use A:\ICDBOOT.PRG

    Select [Config] Set Up Options on ICDBOOT  
    Select C:\ICDBOOT.SYS  
    Uncheck enable write caching  
    (uncheck enable write verify)

![icdboot](images/minix15hd_icdboot.png)

    Save and exit
    Select [Quit] Return to desktop
    The system will reboot
	
#### Configure TOS desktop

Install disk drive D: HARD DISK  
Configure windows and view settings  
Save desktop  

![desktop](images/minix15hd_desktop.png)
	
#### Backup disk image

Save disk image: minix15hd_blank.img

## Step 2 - Copy minix TOS and BOOT files to harddisk

Copy the image file minix15hd_blank.img to minix15hd_boot.img

#### Start Hatari with following configuration

- System: ST  
- Memory: 1Mib  
- ROM: TOS1.04US  
- Floppy: disk00_tos.st  
- Harddisk: minix15hd_boot.img  
- Select option to boot from harddisk

#### Copy files from TOS diskette

Copy A:\MINIX.PRG to C:\  
Copy all files and folders (except the AUTO folder) on drive A: to D:\MINIX15\

#### Copy minix from BOOT diskette

Change floppy to: disk01_boot.st

Start D:\MINIX15\COMMAND.TOS and type following commands:
```
rflop a: c:\minix.img 100000
exit
```

![command](images/minix15hd_command.png)

![boot](images/minix15hd_boot.png)

#### Backup disk image

Save disk image: minix15hd_boot.img

## Step 3 - Copy content of minix ROOT and USR diskettes to harddisk

Copy the image file minx15hd_boot.img to minix15hd_base.img

#### Start Hatari with following configuration

- System: ST  
- Memory: 1Mib  
- ROM: TOS1.04US  
- Floppy: disk02_root.st  
- Harddisk: minix15hd_base.img  
- Select option to boot from harddisk

#### Start C:\MINIX.PRG to boot into minix

At the prompt to insert ROOT diskette, press `[RETURN]`  
At the prompt to insert /usr diskette, change floppy to disk03_usr1.st and press `[RETURN]`  
At the prompt to enter the date, press `[RETURN]`  
Login as `root` with password `Geheim`

![login](images/minix15hd_login.png)

#### Copy the root filesystem from ramdisk to harddisk partition 3

```
# mkfs /dev/hd3 256
# for i in cpdir mkfs chmod; do cp /usr/bin/$i /bin; done
# /etc/umount /dev/dd0
# /etc/mount /dev/hd3 /user
# cpdir -msv / /user
```  
Logout with `Ctrl-D`  

>[!NOTE]   
> The first mkfs command creates a filesystem of 256KB, which will be the size of the ramdisk. If you set the size to 512KB as mentioned in the reference manual then there is insufficient memory left to uncompress and compile the minix sources on a system with only 1MB RAM.

#### Copy the content of the USR diskettes to harddisk partition 4

Reboot the system and start C:\MINIX.PRG  
At the prompt to insert ROOT diskette, type `3,3[RETURN]`  
At the prompt to insert /usr diskette, check that floppy is disk03_usr1.st and press `[RETURN]`  
Login as `root`	  
```
# mkfs /dev/hd4 30720
# for i in cpdir test echo; do cp /usr/bin/$i /bin; done
# /etc/umount /dev/dd0
# /etc/mount /dev/hd4 /usr
# /etc/setup_usr
```
Follow instructions, note that the first next disk 3 is already in the drive!  
Disk 3 to 9 contents will be copied and uncompressed on /usr

#### Modify the rc startup script

`# mined /etc/rc`  
Comment out the lines:  
    `/bin/getlf "Please insert /usr diskette in drive 0. Then hit RETURN."`  
    `/etc/mount /dev/fd0 /usr`  
Add following line:  
    `/etc/mount /dev/hd4 /usr`  

Press `Ctrl-X` to save and exit  

#### Copy the modified rc file from the ramdisk to the root partition

```
# /etc/mount /dev/hd3 /user
# cp /etc/rc /user/etc/rc
# /etc/umount /dev/hd3
```

Press `Ctrl-D` to logout

#### Backup disk image

Save disk image: minix15hd_base.img
	
## Step 4 - Test the baseline harddisk image

#### Start Hatari with following configuration

- System: ST  
- Memory: 1Mib  
- ROM: TOS1.04US  
- Floppy: none or blank_720kb.st  
- Harddisk: minix15hd_base.img  

#### Start minix with C:\MINIX.PRG

At the prompt to insert ROOT diskette, press`[RETURN]`  
At the prompt to insert /usr diskette, press `[RETURN]`  
At the prompt to enter the date, type the current date and time and press `[RETURN]`  
Login as `root`	  
Logout with `Ctrl-D`  
Login as user `ast` with password `Wachtwoord`

Explore the filesystem and commands, see reference manual.
	
>[!TIP]  
> At boot the system will first try to load the root filesystem from floppy, if there is no floppy in the drive then several messages "fd0: timeout" will be displayed before the system continues to load the root filesystem from harddisk partition 3 into the ramdisk. Putting a blank/scratch TOS diskette in the floppy drive will speed up the boot process.
