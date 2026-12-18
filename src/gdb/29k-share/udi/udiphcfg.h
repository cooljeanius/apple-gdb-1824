/* udiphcfg.h -*- C -*-
   This file just picks the correct udiphxxx.h depending on the host.
   The two hosts that are now defined are UNIX and MSDOS.

   Copyright 1993 Free Software Foundation, Inc.

   This file is part of GDB.

   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program; if not, write to the Free Software
   Foundation, Inc., 59 Temple Pl., Suite 330, Boston, MA 02111-1307, USA.  */

#ifndef UDIPHCFG_H
#define UDIPHCFG_H 1

/*
 * For the moment, we will default to BSD_IPC; this might change if/when
 * another type of IPC (Mach? SysV?) is implemented.
 */

#if 0
/* We do NOT seem to have a copy of udiphdos.h. Furthermore, all the
 * things in udiphunix.h are pretty much generic 32-bit machine defines
 * which do NOT have anything to do with IPC.  */
# ifdef DOS_IPC
#  include "udiphdos.h"
# else
#  if defined(BSD_IPC) || defined(__unix__) || defined(unix) || defined(__BSD__)
#   include "udiphunix.h"
#  endif /* BSD_IPC || __unix__ || unix || __BSD__ */
# endif /* DOS_IPC */
#else /* !0 */
# include "udiphunix.h"
#endif /* 0 */

#endif /* !UDIPHCFG_H */

/* EOF */
