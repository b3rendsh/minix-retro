#This shell script updates binary file properties and installs root binaries
#Modified version by HJB 2026
#Note: requires 1.6 version of chmem and chown

if test `whoami` != "root"; then echo Must be superuser to run $0 ; exit 1; fi

#Each Makefile should contain an install recipe to copy the binaries to /usr/bin
#Use 'make install' before invoking fixbin
dst=/usr/bin

echo --- set owner and rights ---
cd $dst
chown bin:bin *
chmod 755 *

echo --- setuid root ---
chown root:root $dst/at
chown root:root $dst/df
chown root:root $dst/login
chown root:root $dst/mail
chown root:root $dst/mv
chown root:root $dst/ncheck
chown root:root $dst/passwd
chown root:root $dst/recover
chown root:root $dst/su
chmod 4755 $dst/at
chmod 4755 $dst/df
chmod 4755 $dst/login
chmod 4755 $dst/mail
chmod 4755 $dst/mv
chmod 4755 $dst/ncheck
chmod 4755 $dst/passwd
chmod 4755 $dst/recover
chmod 4755 $dst/su

echo --- change default stacksize ---
#Change default stack size (10K) for selected simple commands
#The stacksize for other commands is set in their Makefile
chmem =55000 $dst/cdiff
chmem =64000 $dst/compress
chmem =16000 $dst/cp
chmem =4096  $dst/cron
chmem =40000 $dst/dd
chmem =32000 $dst/du
chmem =55000 $dst/diff
chmem =50000 $dst/diskusage
chmem =60000 $dst/ed
chmem =20000 $dst/fgrep
chmem =50000 $dst/file
chmem =50000 $dst/find
chmem =60000 $dst/fix
chmem =60000 $dst/fsck
chmem =60000 $dst/fsck2
chmem =40000 $dst/ls
chmem =40000 $dst/mkfs
chmem =40000 $dst/mkproto
chmem =15000 $dst/mref
chmem =65000 $dst/nm
chmem =40000 $dst/ncheck
chmem =32000 $dst/pr
chmem =30000 $dst/proto
chmem =16384 $dst/ps
chmem =50000 $dst/readfs
chmem =30000 $dst/rm
chmem =30000 $dst/rmdir
chmem =16000 $dst/roff
chmem =16384 $dst/sed
chmem =60000 $dst/sort
chmem =16000 $dst/strip
chmem =16000 $dst/strings
chmem =32000 $dst/tail
chmem =60000 $dst/tar
chmem =5120  $dst/term
chmem =60000 $dst/treecmp
chmem =20000 $dst/unshar
chmem =2560  $dst/update

echo --- update linked files ---
#Remove old linked files and make new ones
cd $dst
rm -f chip uncompress zcat ex vi view
ln machine chip
ln compress uncompress
ln compress zcat
ln elvis ex
ln elvis vi
ln elvis view
rm -f tosdir tosread toswrite 
ln tos tosdir
ln tos tosread
ln tos toswrite
#Replace ar with link to aal
if test -f aal; then rm -f ar; ln aal ar; fi
#Replace cpdir with a copy of cp 
#Note: a link is tricky if you want to move cp and cpdir to /bin
if test -f cp; then cp cp cpdir; fi

echo --- update root binaries ---
cd $dst
for i in cat chmod cp cpdir getlf kill login mkdir mkfs rm sh sync; do mv $i /bin 2>/dev/null; done
for i in ls mount umount printroot; do mv $i /bin 2>/dev/null; done
mv update /etc 2>/dev/null
cd /bin
#Create mount links for 1.5 compatibility
if test -f mount; then rm -f /etc/mount; ln mount /etc/mount; fi
if test -f umount; then rm -f /etc/umount; ln umount /etc/umount; fi
