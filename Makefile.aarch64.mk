# Copyright 2023 Stephan Friedl. All rights reserved.
# Use of this source code is governed by a BSD-style
# license that can be found in the LICENSE file.

include Makefile.toolchain.aarch64.mk

MINIMALCLIB_DIR ?= ../minimalclib

C_SRC_DIR := src/c

OBJ_DIR := build/aarch64
LIB_DIR := lib/aarch64

LIB := $(LIB_DIR)/libminimalstdio.a
C_SRC := $(wildcard $(C_SRC_DIR)/*.c)
C_OBJ := $(C_SRC:$(C_SRC_DIR)/%.c=$(OBJ_DIR)/%.o)

C_DEFINES := 
INCLUDE_DIRS := -I$(MINIMALCLIB_DIR)/include -Iinclude $(INCLUDE_DIRS)


$(LIB) : $(C_OBJ)
	$(AR) rcs $(LIB) $(C_OBJ)

$(OBJ_DIR)/%.o: $(C_SRC_DIR)/%.c 
	@/bin/mkdir -p $(OBJ_DIR) $(LIB_DIR)
	$(CC) $(INCLUDE_DIRS) $(C_FLAGS) $(OPTIMIZATION_FLAGS) -c $< -o $@


lib: clean $(LIB)

clean:
	/bin/rm $(LIB_DIR)/*.* $(OBJ_DIR)/*.o > /dev/null 2> /dev/null || true
	/bin/mkdir -p $(OBJ_DIR) > /dev/null 2> /dev/null || true
	/bin/mkdir -p $(LIB_DIR) > /dev/null 2> /dev/null || true

