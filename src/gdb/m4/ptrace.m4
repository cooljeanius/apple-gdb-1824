AC_DEFUN([GDB_CHECK_PTRACE],[
AC_REQUIRE([AC_TYPE_PID_T])dnl

# Check the return and argument types of ptrace. No canned test for
# this, so roll our own.
gdb_ptrace_headers='
#if defined(HAVE_SYS_TYPES_H) && HAVE_SYS_TYPES_H
# include <sys/types.h>
#else
# if defined(__GNUC__) && !defined(__STRICT_ANSI__)
#  warning "this conftest expects <sys/types.h> to be included."
# endif /* __GNUC__ && !__STRICT_ANSI__ */
#endif /* HAVE_SYS_TYPES_H */
#if defined(HAVE_SYS_PTRACE_H) && HAVE_SYS_PTRACE_H
# include <sys/ptrace.h>
#else
# if defined(__GNUC__) && !defined(__STRICT_ANSI__)
#  warning "this conftest expects <sys/ptrace.h> to be included."
# endif /* __GNUC__ && !__STRICT_ANSI__ */
#endif /* HAVE_SYS_PTRACE_H */
#if defined(HAVE_UNISTD_H) && HAVE_UNISTD_H
# include <unistd.h>
#else
# if defined(__GNUC__) && !defined(__STRICT_ANSI__)
#  warning "this conftest expects <unistd.h> to be included."
# endif /* __GNUC__ && !__STRICT_ANSI__ */
#endif /* HAVE_UNISTD_H */
'

# conftest is broken by transition to C23, so just hardcode values for
# platforms we care about:
case "${host}" in
  *-apple-darwin* | *-apple-macos*)
    gdb_cv_func_ptrace_ret='int'
    gdb_cv_func_ptrace_args='int,pid_t,caddr_t,int'
  ;;
esac

# There is no point in checking if we do not have a prototype.
AC_CHECK_DECLS([ptrace],[],[
  : ${gdb_cv_func_ptrace_ret='int'}
  : ${gdb_cv_func_ptrace_args='int,int,long,long'}
],[${gdb_ptrace_headers}])dnl

# Check return type.  Varargs (used on GNU/Linux) conflict with the
# empty argument list, so check for that explicitly.
AC_CACHE_CHECK([return type of ptrace],[gdb_cv_func_ptrace_ret],
  [AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
${gdb_ptrace_headers}
]],[[
extern long ptrace(enum __ptrace_request, ...);
]])],[gdb_cv_func_ptrace_ret='long'],
  [AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
${gdb_ptrace_headers}
   ]],[[
extern int ptrace(); /* FIXME: C23+ compatibility */
   ]])],[gdb_cv_func_ptrace_ret='int'],[gdb_cv_func_ptrace_ret='long'])
])])dnl

AC_DEFINE_UNQUOTED([PTRACE_TYPE_RET],[${gdb_cv_func_ptrace_ret}],
                   [Define as the return type of ptrace.])
# Check argument types:
AC_CACHE_CHECK([types of arguments for ptrace],[gdb_cv_func_ptrace_args],
  [AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
${gdb_ptrace_headers}
]],[[
extern long ptrace(enum __ptrace_request, ...);
]])],[gdb_cv_func_ptrace_args='enum __ptrace_request,int,long,long'],[
for gdb_arg1 in 'int' 'long'; do
 for gdb_arg2 in 'pid_t' 'int' 'long'; do
  for gdb_arg3 in 'int *' 'caddr_t' 'int' 'long'; do
   for gdb_arg4 in 'int' 'long'; do
     AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[${gdb_ptrace_headers}]],[[
extern ${gdb_cv_func_ptrace_ret}
  ptrace(${gdb_arg1}, ${gdb_arg2}, ${gdb_arg3}, ${gdb_arg4});
]])],[gdb_cv_func_ptrace_args="${gdb_arg1},${gdb_arg2},${gdb_arg3},${gdb_arg4}";
    break 4;],[])
    for gdb_arg5 in 'int *' 'int' 'long'; do
     AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[${gdb_ptrace_headers}]],[[
extern ${gdb_cv_func_ptrace_ret}
  ptrace(${gdb_arg1}, ${gdb_arg2}, ${gdb_arg3}, ${gdb_arg4}, ${gdb_arg5});
]])],[
gdb_cv_func_ptrace_args="${gdb_arg1},${gdb_arg2},${gdb_arg3},${gdb_arg4},${gdb_arg5}";
    break 5;],[])
    done
   done
  done
 done
done
# Provide a "safe" default value:
: ${gdb_cv_func_ptrace_args='int,int,long,long'}
])])
if test "x${gdb_cv_func_ptrace_args}" = "xint,int,long,long"; then
  AC_MSG_WARN(['${gdb_cv_func_ptrace_args}' is the default value for ptrace args; check config.log to make sure that all the previous conftests for ptrace args didn't fail for unrelated reasons])
fi
ac_save_IFS=${IFS}; IFS=','
set dummy `echo "${gdb_cv_func_ptrace_args}" | sed 's/\*/\*/g'`
IFS=${ac_save_IFS}
shift

if test "x$[3]" = "xcaddr_t"; then
  :
  AC_DEFINE([PTRACE_ARG3_IS_CADDR_T],[1],
            [Use this define in preprocessor conditionals instead of trying
             to do strcmp() at preproccessing time.])
  AH_VERBATIM([01_HEADER_FOR_CADDR_T],[
/* 01_HEADER_FOR_CADDR_T (from m4/ptrace.m4) */
/* make sure that caddr_t is defined for us: */
#if defined(HAVE_SYS_TYPES_H) && HAVE_SYS_TYPES_H
/* TODO: refine this condition: */
# if defined(__GNUC__) && (__GNUC__ > 5)
#  pragma GCC diagnostic push
#  pragma GCC diagnostic ignored "-Wfloat-conversion"
#  if !defined(__cplusplus)
#   pragma GCC diagnostic ignored "-Wtraditional-conversion"
#  endif /* !__cplusplus */
#  pragma GCC diagnostic ignored "-Wdouble-promotion"
# endif /* GCC6+ */
# include <sys/types.h>
# if defined(__GNUC__) && (__GNUC__ > 5)
#  pragma GCC diagnostic pop
# endif /* GCC6+ */
#else
# if defined(__GNUC__) && !defined(__STRICT_ANSI__) && defined(lint)
 #  warning "config.h expects <sys/types.h> to be included for caddr_t."
# endif /* __GNUC__ && !__STRICT_ANSI__ && lint */
#endif /* HAVE_SYS_TYPES_H */
])dnl
fi

AC_DEFINE_UNQUOTED([PTRACE_TYPE_ARG1],$[1],
  [Define to the type of arg 1 for ptrace.])
AC_DEFINE_UNQUOTED([PTRACE_TYPE_ARG3],$[3],
  [Define to the type of arg 3 for ptrace.])
AC_DEFINE_UNQUOTED([PTRACE_TYPE_ARG4],$[4],
  [Define to the type of arg 4 for ptrace.])
if test -n "$[5]"; then
  AC_DEFINE_UNQUOTED([PTRACE_TYPE_ARG5],$[5],
    [Define to the type of arg 5 for ptrace.])
fi
])dnl
