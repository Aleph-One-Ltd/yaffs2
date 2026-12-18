# Makefile for YAFFS direct test
#
#
# YAFFS: Yet another Flash File System. A NAND-flash specific file system.
#
# Copyright (C) 2002-2018 Aleph One Ltd.
#
#
# Created by Charles Manning <charles@aleph1.co.uk>
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License version 2 as
# published by the Free Software Foundation.
#
# NB Warning this Makefile does not include header dependencies.
#




YDI_DIR = ../../
YDI_FRAMEWORK_DIR = ../

TARGETS = directtest2k reldevtest unlinkfilltest relblocktest

all: $(TARGETS)

DIRECTTESTOBJS = $(COMMONTESTOBJS) dtest.o
RELDEVOBJS =  $(COMMONTESTOBJS) reldevtest.o
UNLINKFILLOBJS =  $(COMMONTESTOBJS) unlinkfilltest.o
RELBLOCKOBJS =  $(COMMONTESTOBJS) relblocktest.o

ALL_UNSORTED_OBJS += $(DIRECTTESTOBJS) $(RELDEVOBJS) $(UNLINKFILLOBJS) $(RELBLOCKOBJS)

include ../FrameworkRules.mk

directtest2k: $(FRAMEWORK_SOURCES) $(DIRECTTESTOBJS) Makefile
	gcc -o $@ $(DIRECTTESTOBJS) -lpthread -lmbedtls -lmbedcrypto

reldevtest: $(FRAMEWORK_SOURCES) $(RELDEVOBJS) Makefile
	gcc -o $@ $(RELDEVOBJS) -lpthread -lmbedtls -lmbedcrypto

unlinkfilltest: $(FRAMEWORK_SOURCES) $(UNLINKFILLOBJS) Makefile
	gcc -o $@ $(UNLINKFILLOBJS) -lpthread -lmbedtls -lmbedcrypto

relblocktest: $(FRAMEWORK_SOURCES) $(RELBLOCKOBJS) Makefile
	gcc -o $@ $(RELBLOCKOBJS) -lpthread
