#! /bin/bash -norc
# This file is an input file used by the GNU "autoconf" program to
# generate the file "configure", which is run during Tk installation
# to configure the system for the local environment.
#
# RCS: @(#) $Id: configure.ac,v 1.47 2002/09/27 18:09:53 dgp Exp $

AC_INIT([tk-win],[8.4.1],[BUG-REPORT-ADDRESS])
AC_CONFIG_SRCDIR([../generic/tk.h])
AC_PREREQ([2.13])

TK_VERSION=8.4
TK_MAJOR_VERSION=8
TK_MINOR_VERSION=4
TK_PATCH_LEVEL=".1"
VER=${TK_MAJOR_VERSION}${TK_MINOR_VERSION}

#------------------------------------------------------------------------
# Handle the --prefix=... option
#------------------------------------------------------------------------

if test "${prefix}" = "NONE"; then
    prefix=/usr/local
fi
if test "${exec_prefix}" = "NONE"; then
    exec_prefix=$prefix
fi
# libdir must be a fully qualified path and (not ${exec_prefix}/lib)
eval libdir="$libdir"

#------------------------------------------------------------------------
# Standard compiler checks
#------------------------------------------------------------------------

# If the user did not set CFLAGS, set it now to keep
# the AC_PROG_CC macro from adding "-g -O2".
if test "${CFLAGS+set}" != "set"; then
    CFLAGS=""
fi

AC_PROG_CC

# To properly support cross-compilation, one would
# need to use these tool checks instead of
# the ones below them and reconfigure with
# autoconf 2.50+. You can also just set
# the CC, AR, RANLIB, and RC environment
# variables if you want to cross compile.
if test "x${cross_compiling}" = "xyes"; then
    AC_CHECK_TOOL([AR],[ar],[:])
    AC_CHECK_TOOL([RANLIB],[ranlib],[:])
    AC_CHECK_TOOL([RC],[windres],[:])
elif test "x${GCC}" = "xyes"; then
    AC_CHECK_PROG([AR],[ar],[ar])
    AC_CHECK_PROG([RANLIB],[ranlib],[ranlib])
    AC_CHECK_PROG([RC],[windres],[windres])
else
    AC_PROG_AR
    AC_PROG_RANLIB
    AC_PROG_INSTALL
fi

#--------------------------------------------------------------------
# Checks to see if the make progeam sets the $MAKE variable.
#--------------------------------------------------------------------

AC_PROG_MAKE_SET

#--------------------------------------------------------------------
# Autoupdating has replaced the original macros here:
#--------------------------------------------------------------------

AC_CANONICAL_HOST
case "${host_os}" in
  *cygwin* ) CYGWIN=yes;;
	 * ) CYGWIN=no;;
esac

#--------------------------------------------------------------------
# Determines the correct binary file extension (.o, .obj, .exe etc.)
#--------------------------------------------------------------------

AC_OBJEXT
AC_EXEEXT

#--------------------------------------------------------------------
# Check whether --enable-threads or --disable-threads was given.
#--------------------------------------------------------------------

SC_ENABLE_THREADS

#--------------------------------------------------------------------
# The statements below define a collection of symbols related to
# building libtk as a shared library instead of a static library.
#--------------------------------------------------------------------

SC_ENABLE_SHARED

#--------------------------------------------------------------------
# The statements below define a collection of compile flags.  This 
# macro depends on the value of SHARED_BUILD, and should be called
# after SC_ENABLE_SHARED checks the configure switches.
#--------------------------------------------------------------------

SC_CONFIG_CFLAGS

#--------------------------------------------------------------------
# man2tcl needs this so that it can use errno.h
#--------------------------------------------------------------------

AC_CHECK_HEADER([errno.h],[],[MAN2TCLFLAGS="-DNO_ERRNO_H"])
AC_SUBST([MAN2TCLFLAGS])dnl

#--------------------------------------------------------------------
# Check for other headers.
#--------------------------------------------------------------------
AC_CHECK_HEADERS([fcntl.h malloc.h])dnl

#--------------------------------------------------------------------
# Check for various functions.
#--------------------------------------------------------------------
AC_CHECK_FUNCS([memset setlocale strcasecmp strchr strncasecmp \
                strrchr strstr strtol strtoul])dnl

#--------------------------------------------------------------------
# Check for X11.
#--------------------------------------------------------------------
AC_PATH_X

#--------------------------------------------------------------------
# Set the default compiler switches based on the --enable-symbols 
# option.  This macro depends on C flags, and should be called
# after SC_CONFIG_CFLAGS macro is called.
#--------------------------------------------------------------------

SC_ENABLE_SYMBOLS

TK_DBGX=${DBGX}

#--------------------------------------------------------------------
# Locate and source the tclConfig.sh file.
#--------------------------------------------------------------------

SC_PATH_TCLCONFIG([${TK_PATCH_LEVEL}])
SC_LOAD_TCLCONFIG

SC_PROG_TCLSH

#------------------------------------------------------------------------
# tkConfig.sh refers to this by a different name
#------------------------------------------------------------------------

TK_SHARED_BUILD=${SHARED_BUILD}

#--------------------------------------------------------------------
# Perform final evaluations of variables with possible substitutions.
#--------------------------------------------------------------------

TK_SHARED_LIB_SUFFIX="\${NODOT_VERSION}${DLLSUFFIX}"
TK_UNSHARED_LIB_SUFFIX="\${NODOT_VERSION}${LIBSUFFIX}"
TK_EXPORT_FILE_SUFFIX="\${NODOT_VERSION}${LIBSUFFIX}"

eval "TK_SRC_DIR=`cd $srcdir/..; pwd`"

eval "TK_DLL_FILE=tk$VER${DLLSUFFIX}"
eval "TK_LIB_FILE=${LIBPREFIX}tk$VER${LIBSUFFIX}"

eval "TK_STUB_LIB_FILE=${LIBPREFIX}tkstub${VER}${LIBSUFFIX}"
# FIXME: All of this var junk needs to be done in tcl.m4 !!!!
# I left out the other vars that also need to get defined here.
# we also need to double check about including DBGX in lib names
# and spaces in file or directory names for the eval
eval "TK_STUB_LIB_FLAG=\"-ltkstub${VER}${TCL_DBGX}\""
eval "TK_BUILD_STUB_LIB_SPEC=\"-L`pwd` ${TK_STUB_LIB_FLAG}\""
TK_BUILD_LIB_SPEC="-L`pwd` -ltk${VER}${TCL_DBGX}"
eval "TCL_DLL_FILE=\"tcl$VER${DLLSUFFIX}\""
eval "TCL_LIB_FILE=\"${LIBPREFIX}tcl$VER${LIBSUFFIX}\""

eval "TCL_STUB_LIB_FILE=\"${LIBPREFIX}tclstub${VER}${LIBSUFFIX}\""
eval "TCL_STUB_LIB_FLAG=\"-ltclstub${VER}${TCL_DBGX}\""
eval "TCL_BUILD_STUB_LIB_SPEC=\"-L`pwd` ${TCL_STUB_LIB_FLAG}\""

eval "DLLSUFFIX=${DLLSUFFIX}"
eval "LIBPREFIX=${LIBPREFIX}"
eval "LIBSUFFIX=${LIBSUFFIX}"
eval "EXESUFFIX=${EXESUFFIX}"

CFG_TK_SHARED_LIB_SUFFIX=${TK_SHARED_LIB_SUFFIX}
CFG_TK_UNSHARED_LIB_SUFFIX=${TK_UNSHARED_LIB_SUFFIX}
CFG_TK_EXPORT_FILE_SUFFIX=${TK_EXPORT_FILE_SUFFIX}

# Add X include path, it must be in a format
# like -I"C:/Dir" and not -I"C:\Dir" or VC++ will puke.
# TCL_TOOL_PATH(XINCLUDES, `cd $srcdir/../xlib; pwd`)
TCL_TOOL_PATH(XINCLUDES, `cd $srcdir/../xlib; pwd`)
XINCLUDES="-I\"${XINCLUDES}\""

#--------------------------------------------------------------------
# Adjust the defines for how the resources are built depending
# on symbols and static vs. shared.
#--------------------------------------------------------------------

if test "$SHARED_BUILD" = 0 -o "$TCL_NEEDS_EXP_FILE" = 0; then
    if test "${DBGX}" = "d"; then
        RC_DEFINES="${RC_DEFINE} STATIC_BUILD ${RC_DEFINE} DEBUG"
    else
        RC_DEFINES="${RC_DEFINE} STATIC_BUILD"
    fi
    TK_RES=""
else
    if test "${DBGX}" = "d"; then
        RC_DEFINES="${RC_DEFINE} DEBUG"
    else
        RC_DEFINES=""
    fi
    TK_RES='tk.$(RES)'
fi

AC_SUBST([TK_VERSION])dnl
AC_SUBST([TK_MAJOR_VERSION])dnl
AC_SUBST([TK_MINOR_VERSION])dnl
AC_SUBST([TK_PATCH_LEVEL])dnl
AC_SUBST([TK_DBGX])dnl
AC_SUBST([TK_LIB_FILE])dnl
AC_SUBST([TK_DLL_FILE])dnl
AC_SUBST([TK_STUB_LIB_FILE])dnl
AC_SUBST([TK_STUB_LIB_FLAG])dnl
AC_SUBST([TK_BUILD_STUB_LIB_SPEC])dnl
AC_SUBST([TK_SRC_DIR])dnl
AC_SUBST([TK_BIN_DIR])dnl

AC_SUBST([TCL_VERSION])dnl
AC_SUBST([TCL_MAJOR_VERSION])dnl
AC_SUBST([TCL_MINOR_VERSION])dnl
AC_SUBST([TCL_PATCH_LEVEL])dnl
AC_SUBST([TCL_LIB_FILE])dnl
AC_SUBST([TCL_DLL_FILE])dnl
AC_SUBST([TCL_STUB_LIB_FILE])dnl
AC_SUBST([TCL_STUB_LIB_FLAG])dnl
AC_SUBST([TCL_BUILD_STUB_LIB_SPEC])dnl
AC_SUBST([TCL_SRC_DIR])dnl
AC_SUBST([TCL_BIN_DIR])dnl
AC_SUBST([TCL_DBGX])dnl
AC_SUBST([CFG_TK_SHARED_LIB_SUFFIX])dnl
AC_SUBST([CFG_TK_UNSHARED_LIB_SUFFIX])dnl
AC_SUBST([CFG_TK_EXPORT_FILE_SUFFIX])dnl
AC_SUBST([TK_SHARED_BUILD])dnl

AC_SUBST([CYGPATH])dnl
AC_SUBST([DEPARG])dnl
AC_SUBST([CFLAGS_DEFAULT])dnl
AC_SUBST([EXTRA_CFLAGS])dnl
AC_SUBST([STLIB_LD])dnl
AC_SUBST([SHLIB_LD])dnl
AC_SUBST([SHLIB_LD_LIBS])dnl
AC_SUBST([SHLIB_CFLAGS])dnl
AC_SUBST([SHLIB_SUFFIX])dnl
AC_SUBST([CC_OBJNAME])dnl
AC_SUBST([CC_EXENAME])dnl
AC_SUBST([LDFLAGS_DEFAULT])dnl
AC_SUBST([LDFLAGS_DEBUG])dnl
AC_SUBST([LDFLAGS_OPTIMIZE])dnl
AC_SUBST([LDFLAGS_CONSOLE])dnl
AC_SUBST([LDFLAGS_WINDOW])dnl
AC_SUBST([AR])dnl
AC_SUBST([RANLIB])dnl
AC_SUBST([RC])dnl
AC_SUBST([RC_OUT])dnl
AC_SUBST([RC_TYPE])dnl
AC_SUBST([RC_INCLUDE])dnl
AC_SUBST([RC_DEFINE])dnl
AC_SUBST([RC_DEFINES])dnl
AC_SUBST([TK_RES])dnl
AC_SUBST([RES])dnl
AC_SUBST([LIBS])dnl
AC_SUBST([LIBS_GUI])dnl
AC_SUBST([DLLSUFFIX])dnl
AC_SUBST([LIBPREFIX])dnl
AC_SUBST([LIBSUFFIX])dnl
AC_SUBST([EXESUFFIX])dnl
AC_SUBST([LIBRARIES])dnl
AC_SUBST([MAKE_LIB])dnl
AC_SUBST([POST_MAKE_LIB])dnl
AC_SUBST([MAKE_DLL])dnl
AC_SUBST([MAKE_EXE])dnl
AC_SUBST([TK_XINCLUDES])dnl
AC_SUBST([XINCLUDES])dnl

# undefined at this point for win
AC_SUBST([TK_BUILD_LIB_SPEC])dnl
AC_SUBST([TK_CC_SEARCH_FLAGS])dnl
AC_SUBST([TK_LD_SEARCH_FLAGS])dnl
AC_SUBST([TK_LIB_FLAG])dnl
AC_SUBST([TK_LIB_SPEC])dnl
AC_SUBST([TK_STUB_LIB_SPEC])dnl
AC_SUBST([TK_BUILD_STUB_LIB_PATH])dnl
AC_SUBST([TK_STUB_LIB_PATH])dnl

AC_CONFIG_FILES([Makefile tkConfig.sh])
AC_OUTPUT
