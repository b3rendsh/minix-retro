# minix15hd_ref
Harddisk reference image with Minix 1.5 for the Atari ST

- UK keyboard mapping
- No ramdisk
- Root is /dev/hd3 (30MB)
- /usr is /dev/hd4 (30MB)
- RS232 terminal enabled
- Updated tos command

## Rebuild kernel

Copy the image file minx15hd_base.img to minix15hd_test.img

Start minix with the new harddisk image and login as root.

Configure the kernel with keyboard mapping set to uk and no ramdisk as described in the reference manual chapter 7 (page 104).

Recompile the kernel.

Copy the new minix.img to the TOS boot partition:  
first write the file with "toswrite" to a scratch TOS floppy,  
logout and reboot into TOS,   
copy the minix.img from drive A: to C:\MINIXUK.IMG

Start MINIX.PRG.

At the prompt to insert ROOT diskette, press `[RETURN]`

Login as root.

Create new 30MB root filesystem on harddisk partition 3 and copy the root files from the ramdisk:
```
# mkfs /dev/hd3 30720
# for i in cpdir mkfs chmod; do cp /usr/bin/$i /bin; done
# /etc/umount /dev/hd4
# /etc/mount /dev/hd3 /user
# cpdir -msv / /user
```  

Logout with `Ctrl-D`  

Restart the machine with the TOS 1.04 UK ROM

Rename C:\MINIX.IMG to C:\MINIXBKP.IMG  
Copy C:\MINIXUK.IMG to C:\MINIX.IMG

Start MINIX.PRG, this should load the new kernel with UK keyboard and no ramdisk.
At boot there won't be an insert ROOT diskette prompt anymore.

## Test the kernel update

**Fix test errors when /usr/src/test is installed on a harddisk**

Modify the make recipe for test11 to set the s-bit on the binary:
```
test11:	test11.c
	$(CC) $(CFLAGS) $@.c -o $@; $(CHMEM) =8192 $@
	@chmod +s $@
```
In test21.c comment out line 216:
```
/* if (errno != EINVAL) e(91); */     
```
Set write permissions for all users on the test directory:
```
# chmod +w /usr/src/test
```

**Create test programs as root**

With the 30MB partition /dev/hd3 mounted on root it is now possible to compile all test programs on the system with 1MB RAM.
```
# cd /usr/src/test
# make clobber
# make
```

**Run tests**

Logout and login as user `ast` with password `Wachtwoord`.
```
$ cd /usr/src/test
$ run
$ sh1
$ sh2
```
All tests should run ok.

**Backup disk image**

Logout with `Ctrl-D`

Save the disk image as: minix15hd_test.img

## Install the tos command update

Minix ST 1.5 doesn't have a /usr/local directory or package manager.  
It is still recommended to keep updated utilities separate.
```
# mkdir /usr/local
# mkdir /usr/local/bin
# mkdir /usr/local/src
```

The tos command update adds support for TOS harddisk partitions.

Archive usr/1.5.10.upd to 15_upd.tar  
copy 15_upd.tar to a TOS diskette.

Start minix and login as root.

```
# cd /usr/local/src
# tosread /dev/dd0 15_upd.tar >15_upd.tar
# tar xv 15_upd.tar
# rm 15_upd.tar

# cd tos
# make
# cp tos /usr/bin
```

The command `tosdir /dev/hd1` should now display the directory of drive C:


## Enable RS232 login

Modify /etc/ttys to enable RS232 terminal login:  
```
100
1f1
```

See tools/init.c source code for further explanation.

## Minix 1.5 reference disk image

After completing all steps above, save the disk image as: minix15hd_ref.img

