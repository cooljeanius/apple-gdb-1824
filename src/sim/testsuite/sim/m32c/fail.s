# check that the sim lives longer than an immediate death.
# mach: m32c
# ld: -T$srcdir/$subdir/sample.ld
# xerror:

.include "testutils.inc"

	start
	fail
