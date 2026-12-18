# minix15hd_howto
Howto's for Atari ST Minix 1.5

A few basic step by step instructions and notes while exploring minix 1.5, some of it is also described in the manuals.

It is assumed that the baseline 1.5 harddisk image is used.

## Recompile the kernel and commands

Start minix and login as root.

In order to be able to compile the kernel the stack size of cem needs to be increased to 110000.  
Check the current size: `size /usr/lib/cem`  
Change the size: `chmem =110000 /usr/lib/cem`

To compile commands increase the stack size of make to 35000: `chmem =35000 /usr/bin/make`

Compile the kernel:
```
# cd /usr/src/mm
# make
# cd /usr/src/fs
# make
# cd /usr/src/kernel
# make
# cd /usr/src/tools
# make
```
The new kernel image /usr/tools/minix.img should be 88576 bytes. 

The content is exactly the same as the kernel on the original boot diskette. With the toswrite command you can write the new minix image file to a TOS diskette, and in TOS from diskette to the boot partition of the harddisk.

## Read and write to TOS diskettes

As an example copy the kernel `minix.img` file to a TOS formatted diskette:
`toswrite /dev/dd0 minix.img </usr/src/tools/minix.img`  

To read a file from a TOS diskette:
`tosread /dev/dd0 minix.img >/usr/src/tools/minix1.img`

TOS directory command:
`tosdir -l /dev/dd0` 

>[!NOTE]  
> The toswrite command by default uses the console input as source and tosread uses the console output as target.  
> It's not possible to read from or write to a TOS harddisk partition unless you update the tos command with the 1.6.25 version.

## Change the size of the ramdisk

Following commands will set the ramdisk size to 300KB.

Start minix and login as root.  

```
# /etc/umount /dev/dd0
# /etc/umount /dev/hd4
# mkfs /dev/hd3 300
# /etc/mount /dev/hd3 /user
# cpdir -msv / /user
```  

Logout with `Ctrl-D`

Reboot system.

## RS232 Terminal login and Zmodem file transfer

Enable RS232 terminal by editing the /etc/ttys file:
```
100
1f1
```
The 2nd line `1f1` enables the shell at 9600 8N1 on device /dev/tty1 (rs232 port)  
See comments in the kernel source code: /usr/src/tools/init.c

To test with hatari enable rs232 emulation and set the rs232 write/read file e.g. /dev/ttyS0 or /dev/ttyUSB0  
Connect the PC RS232 port to the Atari ST with a null-modem cable.  
There are 9-pin to 25-pin adapters for the ST-side and RS232 to USB adapters for the PC-side

>[!NOTE]  
> In theory you can create a virtual serial port on the pc-side with socat and connect to it with minicom, I couldn't make this work with Hatari yet.  
> The maximum baudrate in minix is 9600, the Atari ST RS232 port hardware should be able to support 19200 baud.

Using zmodem to transfer a file from minix to the pc:  
`# sz -be file`

Using zmodem to transfer a file from pc to minix:  
`# rz -be`  
Type `Ctrl-S` in minicom and select file to transmit.  

>[!NOTE]  
Use option -y to overwrite existing file(s).

As an alternative to zmodem, enable printer output to file in the hatari configuration, copy the file to the lp device in minix: `# cp file /dev/lp` then disable printer output to file again.
