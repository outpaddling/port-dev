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
.TH port-dev 1

.SH NAME
.PP
port-dev - Scripts for FreeBSD ports development

\" Convention:
\" Underline anything that is typed verbatim - commands, etc.
.SH DESCRIPTION

.B Port-dev
provides a set of scripts to facilitate FreeBSD ports development.
This includes
creating new ports, generating patches, testing, listing and installing
dependencies using binary packages, committting finished ports,
searching the ports tree, and installing and running poudriere.

The main goals are to simplify procedures for common ports developemt
tasks, to reduce user errors, and improve consistency.

.SH SEE ALSO

.nf
.na
EOM

# auto-man2man is available in wip/auto-dev (FreeBSD ports and pkgsrc)
for file in Man/*; do
    if [ $file != Man/port-dev.1 ]; then
	auto-man2man $file >> Man/port-dev.1
    fi
done

cat << EOM >> Man/port-dev.1
.ad
.fi
EOM

# Debug
man Man/port-dev.1

# For github
for file in Man/*; do
    if [ $file != Man/port-dev.1 ]; then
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
