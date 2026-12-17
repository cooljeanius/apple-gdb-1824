dnl#                                               -*- Autoconf -*-
dnl# Process this file with autoconf to produce a configure script.

sinclude(acinlude.m4)

AC_PREREQ([2.5])dnl#

AC_INIT([sim-common],[0.0.1],[/dev/null])
AC_CONFIG_SRCDIR([Makefile.in])
AC_CONFIG_AUX_DIR([../..])
AC_CONFIG_MACRO_DIR([m4])
AC_CONFIG_HEADERS([config.h])
AC_SUBST([DEFS])
AC_COPYRIGHT([GPL-2])
AC_CANONICAL_TARGET
AC_SYS_LONG_FILE_NAMES

# This is intended for use by the target specific directories, and by us.
AC_DEFUN([AC_REQUIRE_SIM_AC_COMMON],[
  AC_REQUIRE([SIM_AC_COMMON])dnl
])dnl
AC_REQUIRE_SIM_AC_COMMON

# Compiler:
AC_DEFUN([AC_REQUIRE_COMPILER],[
  AC_REQUIRE([AC_PROG_CC])dnl
  AC_REQUIRE([AC_PROG_CPP])dnl
  AC_REQUIRE([AC_C_PROTOTYPES])dnl
])dnl
AC_REQUIRE_COMPILER

# Put a useful copy of CPP_FOR_TARGET in Makefile.
# This is only used to build the target values header files, which are
# shipped with distributions so that CPP_FOR_TARGET only needs to work in
# developer's trees. This value is borrowed from ../../Makefile.in.
CPP_FOR_TARGET="\` \
  if test -f \$\${rootme}/../../gcc/Makefile ; then \
    if test -f \$\${rootme}/../../\$(TARGET_SUBDIR)/newlib/Makefile ; then \
      echo \$\${rootme}/../../gcc/xgcc -B\$\${rootme}/../../gcc/ -idirafter \$\${rootme}/../../\$(TARGET_SUBDIR)/newlib/targ-include -idirafter \$(srcroot)/newlib/libc/include -nostdinc; \
    else \
      echo \$\${rootme}/../../gcc/xgcc -B\$\${rootme}/../../gcc/; \
    fi; \
  else \
    if test '\$(host_canonical)' = '\$(target_canonical)' ; then \
      echo \$(CC); \
    else \
      t='\$(program_transform_name)'; echo gcc | sed -e 's/x/x/' \$\$t; \
    fi; \
  fi\` -E"
AC_SUBST([CPP_FOR_TARGET])dnl

# Set TARGET_SUBDIR, needed by CPP_FOR_TARGET.
if test x"${host}" = x"${target}"; then
  TARGET_SUBDIR="."
else
  TARGET_SUBDIR=${target_alias}
fi
AC_SUBST([TARGET_SUBDIR])dnl

AC_MSG_CHECKING([additional directories to include headers from])
for includedir in $(echo "../../include ${srcdir} ../../bfd"); do
  if test -d "${includedir}"; then
    echo "${includedir} \c"
    export CPPFLAGS="${CPPFLAGS} -I${includedir}"
    export AM_CPPFLAGS="${AM_CPPFLAGS} -I${includedir}"
  else
    echo ""
    echo "Warning: ${includedir} is not a directory; not including files from it."
  fi
done

AC_SUBST([CPPFLAGS])dnl
AC_SUBST([AM_CPPFLAGS])dnl

echo ""
AC_CHECK_HEADERS([gdb/callback.h])dnl

# These are NOT all needed yet, but will be eventually.
AC_DEFUN([AC_REQUIRE_FUNC_MMAP],[
  AC_REQUIRE([AC_FUNC_MMAP])dnl
  AC_CHECK_HEADERS([sys/mman.h])dnl
])dnl
AC_REQUIRE_FUNC_MMAP
AC_CHECK_HEADERS([stdarg.h sys/times.h varargs.h])dnl

if test "x${ac_cv_header_strings_h}" = "x"; then
  test -z "${ac_cv_header_strings_h}" || unset ac_cv_header_strings_h
  AC_CHECK_HEADERS([strings.h])
fi
if test "x${ac_cv_header_unistd_h}" = "x"; then
  test -z "${ac_cv_header_unistd_h}" || unset ac_cv_header_unistd_h
  AC_CHECK_HEADERS([unistd.h])
fi

# Checks for library functions.
AC_CHECK_FUNCS([fprintf isascii])dnl

AC_SUBST([LDFLAGS])dnl

# Output.
AC_CONFIG_FILES([Makefile])
AC_CONFIG_COMMANDS([default],[case x${CONFIG_HEADERS} in xcconfig.h:config.in) echo > stamp-h ;; esac],[])
AC_OUTPUT
