#!/bin/sh -e

##########################################################################
#   Description:
#       
##########################################################################

usage()
{
    printf "Usage: $0 [--check]\n"
    exit 64     # sysexits(3) EX_USAGE
}


##########################################################################
#   Main
##########################################################################

check=no
if [ $# == 1 ] && [ $1 == --check ]; then
    check=yes
elif [ $# != 0 ]; then
    usage
fi

cat << EOM > scripts.md
# port-dev script list

Each script below is documented by a man page.  To view the documentation,
install port-dev using your chosen package manager and run \`man script\`
(e.g. \`man port-dev\`).

| Script | Purpose |
|--------|---------|
EOM

# Man page
cat << EOM > Man/port-dev.1
.TH port-dev 8

.SH NAME
.PP
port-dev - Portable scripts for Unix systems management

\" Convention:
\" Underline anything that is typed verbatim - commands, etc.
.SH SYNOPSIS
.PP
.nf 
.na
port-dev
.ad
.fi

.SH ARGUMENTS
.nf
.na
None
.ad
.fi

.SH DESCRIPTION

.B Port-dev
provides a set of scripts for developing FreeBSD ports.  This includes
creating new ports, generating patches, testing, listing and installing
dependencies using binary packages, committting finished ports,
searching the ports tree, and installing and running poudriere.

.SH SEE ALSO

.nf
.na
EOM

# auto-man2man is available in wip/auto-dev (FreeBSD ports and pkgsrc)
auto-man2man Man/*.1 >> Man/port-dev.1

cat << EOM >> Man/port-dev.1
.ad
.fi
EOM

# Debug
man Man/port-dev.1

# For github
for file in Man/*; do
    if [ $file != Man/port-dev.1 ] && ! echo $file | grep -q "_[gs]et_"; then
	name_line=$(auto-man2man $file)
	if [ -n "$name_line" ]; then
	    printf "| ${name_line% - *} | ${name_line#* - } |\n" >> scripts.md
	fi
    fi
done

# Debug
if [ $check = yes ]; then
    more scripts.md
    grip --export scripts.md
    firefox ./scripts.html
fi
