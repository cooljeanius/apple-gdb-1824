# Makefile for libcheckpoint library of helper functions for the inferior
# process.

AUTOMAKE_OPTIONS = foreign no-dist dejagnu no-define no-dependencies

SRCROOT = .
OBJROOT = $(SRCROOT)
SYMROOT = $(OBJROOT)
DSTROOT =

GDBDIR = /usr/libexec/gdb
DSTDIR = $(DSTROOT)$(GDBDIR)

LIB = libcheckpoint.$(acl_cv_shlibext)

CFILES = cpfork.c cpcg.c

OBJS = $(CFILES:%.c=$(OBJROOT)/%.o)

INSTALL = @INSTALL@

CC = @CC@

CFLAGS = @CFLAGS@

AM_CFLAGS = -gdwarf-2 $(RC_CFLAGS) -Wno-error=implicit-function-declaration

check_PROGRAMS = cptest
cptest_LDADD = $(LIB)

SUFFIXES = .c .h .o

.PHONY : all install-original-way clean-local

# Standard targets.

all : $(SYMROOT)/$(LIB)

# (Note that installsrc and installhdrs not needed)

install-original-way: all
	mkdir -p $(DSTDIR)
	dsymutil $(SYMROOT)/$(LIB)
	strip -S -o $(DSTDIR)/$(LIB) $(SYMROOT)/$(LIB)

clean-local:
	rm -f $(OBJS) $(SYMROOT)/$(LIB)

check-local: $(check_PROGRAMS)
	@echo "FIXME: need some install_name_tool hackery to get this to work:"
	if test -x ./cptest; then (./cptest || echo "FIXME"); fi

$(OBJROOT)/%.o : $(SRCROOT)/%.c
	mkdir -p $(OBJROOT)
	$(CC) -c $(CFLAGS) $(AM_CFLAGS) $< -o $@

$(SYMROOT)/$(LIB) : $(OBJS)
	$(CC) $(CFLAGS) $(AM_CFLAGS) -o $@ -dynamiclib \
		-install_name $(GDBDIR)/$(LIB) \
		-single_module -compatibility_version 1 \
		-current_version 1 $(OBJS) -framework ApplicationServices
