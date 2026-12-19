# -*- tab-width : 4 -*-
#=============================================================================
#   @file
#	@brief  SH-1/SH-2/SH-DSP DisAssembler
#	@author 平松邦仁 (hira@rvf-rc45.net)
#	@copyright	Copyright (C) 2026 Kunihito Hiramatsu @n
#				Released under the MIT license @n
#				https://github.com/hirakuni45/glfw3_app/blob/master/LICENSE
#=============================================================================
TARGET		=	shxdis

# 'debug' or 'release'
BUILD		=	release

VPATH		=

CSOURCES	=

PSOURCES	=	main.cpp \
				file_io.cpp

# C++ version
CPP_VER		=	-std=c++20

# C++ include path for application
PINC_APP	=	.
# C include path for application
CINC_APP	=	.

# User include path
INC_USR		=
# User(optional) link library
LIBS_USR	=
# User library path 
LIB_DIR_USR	=
# cmpiler flags (-Dxxx)
CFLAGS		=
PFLAGS		=

# RUN_PARA	=	-2 -org 200000 -area L:200054,200077 -area S:200080,23394F TMOTION.SH2 > boot.s
# RUN_PARA	=	-2 -org 6010000 -area S:6010000,601001F -area l:6010058,601007F -area A:6010080,6010133 -area l:6010214,601027F -area A:6010280,6010287 TMOTION.SH2 > list.s
RUN_PARA	=	-2 -org 6010000 -af area.txt TMOTION.SH2 > list.s

-include makefile.base

-include $(DEPENDS)
