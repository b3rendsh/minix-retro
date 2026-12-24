# minix16hd_kr
Upgrade minix 1.5.10 to 1.6.25

- Uses K&R C compiler
- 1.6.25 kernel upgrade
- 1.6.25 atari commands upgrade (cc and cv)

## Step 1 - Create K&R upgrade archive

Create a 16_kr.tar archive of the kernel sources in the 1.6.25.kr work directory with relative paths only.  
Remove from the archive all src/commands subdirectories except the atari subdirectory!  
The commands will be upgraded to 1.6 later.

[1.6.25 K&R sources](../usr/1.6.25.kr)

[1.6.25 K&R archive](../img/16_kr.tar)

## Step 2 - Upload and extract archive on the minix /usr filesystem 

Copy the minix 1.5 reference disk image to minix16hd_kr.img.

Upload the 16_kr.tar archive to the 2nd TOS harddisk drive D:

Start minix and login as root.

Remove the 1.5 kernel and atari sources in the /usr/src directory:
```
# cd /usr/src
# rm -rf fs
# rm -rf kernel
# rm -rf lib
# rm -rf mm
# rm -rf test
# rm -rf tools

# rm -rf commands/atari
```

Get and extract the 1.6 kernel and atari sources:  
```
# cd /usr
# tosread /dev/hd2 16_kr.tar >16_kr.tar
# tar xv 16_kr.tar
# rm 16_kr.tar
```

## Step 3 - Configure kernel

#### Review /usr/include/minix/boot.h

```
#define DROOTDEV  (DEV_HD0 + 3)
```

#### Review /usr/include/minix/config.h

```
#define NR_BUFS       30
#define NR_BUF_HASH   32

#define ATARI_TYPE    ST

#define NR_ACSI_DRIVES  1
#define NR_SCSI_DRIVES  0
```

## Step 4 - Upgrade the compiler and lib

#### Create local subdirectory structure
```
# mkdir /usr/local
# mkdir /usr/local/bin
# mkdir /usr/local/lib-1.5
# mkdir /usr/local/root
```

#### Backup 1.5 lib and cc
```
# cpdir -msv /usr/lib /usr/local/lib-1.5
# cp /usr/lib/libc.a /usr/lib/libc.a.15
# cp /usr/bin/cc /usr/local/bin/cc.15
```

#### Create 1.5 build command

Make build with 1.6 includes, 1.5 lib and 1.5 bin
```
# cd /usr/src/tools
# make build
# cp build /usr/local/bin/build.15
```

#### Create cv and cv with 1.6 includes
```
# chmem =70000 /usr/lib/opt
# cd /usr/src/commands/atari
# make cv
# chmem =50000 cv
# make cc
# chmem =20000 cc
# cp cv /usr/lib
# cp cc /usr/bin
# cp cv /usr/local/bin/cv.16i
# cp cc /usr/local/bin/cc.16i
```

#### Create new 1.6 lib
```
# cd /usr/src/lib
# make
# cp /usr/src/lib/*.a /usr/lib
# cp /usr/src/lib/*.o /usr/lib
```
>[!NOTE]  
> Building the new lib takes appr. 45 minutes to complete.

## Step 5 - Compile the 1.6.25 kernel

```
# chmem =140000 /usr/lib/cem
# cd /usr/src/fs
# make
# cd ../kernel
# make
# cd ../mm
# make
# cd ../tools	
# make
```

>[!NOTE]  
> 1. Building the kernel modules takes appr. 45 minutes to complete.
> 2. The 1.5 ps command will crash with the new kernel. Build the 1.6 version of ps and update the psdatabase with `ps -U`

You now have a new minix.img which can be copied to the TOS boot partition:
```
# toswrite /dev/hd1 minix16.img </usr/src/tools/minix.img
```

## Step 6 - Update environment

#### Increase stacksize for commands

Minix 1.6 requires appr. 2KB more stacksize for commands.
```
# for i in /bin/*; do chmem +2048 $i; done
# for i in /usr/bin/*; do chmem +2048 $i; done
# for i in mount umount update; do chmem +2048 /etc/$i; done

# chmem =40000 /bin/ls
```

#### Update floppy disk devices

From the INSTALL notes:

    The floppy minor numbers have been rearranged.
    minor 0 is now for an auto configuring drive A (the internal one)
    minor 1 is now for an auto configuring drive B (the external one)
    minor 16 is now for a 3.5'' 720 Kb drive internal.
    minor 28 is now for a 3.5'' 1.44 Mb drive internal.
    minor 32 is now for a 3.5'' 360 Kb (single sided) drive internal.
    Examine the source of stfloppy.c for the more exotic formats.
    
```
# cd /dev
# rm dd0
# mknod dd0 b 2 16 0; chmod 666 dd0
# rm dd1
# mknod dd1 b 2 17 0; chmod 666 dd1
```
Update the /dev/Makedev script with the changes above.

#### Prepare for new mtab

Prepare the etc/rc script for the new 1.6 mtab format.
```
# cp /usr/bin/printroot /bin
# mined /etc/rc
      replace line:
      >/etc/mtab
      with line:
      /bin/printroot >/etc/mtab
      remove line:
      /usr/bin/printroot >>/etc/mtab
```
Logout with `Ctrl-D`

## Step 7 - Update files on TOS partitions

Boot into TOS  
Rename C:\MINIX.IMG to C:\MINIX15.IMG  
Copy C:\MINIX16.IMG to C:\MINIX.IMG  
Remove C:\MINIXBKP.IMG  
Remove C:\MINIXUK.IMG  
Remove D:\16_KR.TAR

#### Backup disk image

Save disk image: minix16hd_kr.img
