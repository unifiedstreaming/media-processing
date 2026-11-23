#
# Copyright (C) 2022-2026 CodeShop B.V.
#
# This file is part of the usp-builder project.
#
# The usp-builder project is free software: you can redistribute it
# and/or modify it under the terms of version 2 of the GNU General
# Public License as published by the Free Software Foundation.
#
# The usp-builder project is distributed in the hope that it will be
# useful, but WITHOUT ANY WARRANTY; without even the implied warranty
# of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See version
# 2 of the GNU General Public License for more details.
#
# You should have received a copy of version 2 of the GNU General
# Public License along with the usp-builder project.  If not, see
# <http://www.gnu.org/licenses/>.
#

#
# This makefile updates a jamfile in the stage directory
#

include usp-builder/USPCommon.mki

override jamfile := $(call required-value,jamfile)
override jamfile-dir := $(patsubst %/,%,$(dir $(jamfile)))

override libname := $(call required-value,libname)
override libfile := $(strip $(libfile))
override incdir := $(call required-value,incdir)
override prereq-libs := $(strip $(prereq-libs))
override required-defines := $(strip $(required-defines))
override required-syslibs := $(strip $(required-syslibs))

override prev-content := $(file <$(jamfile))
override next-content := $(call staged-jamfile-content,$(libname),$(libfile),$(incdir),$(prereq-libs),,,$(required-defines),$(required-syslibs))

.PHONY: all
all: $(jamfile)

$(jamfile): \
  $(if $(call strings-not-equal,$(prev-content),$(next-content)),update) \
  | $(jamfile-dir)
	$(file >$@,$(next-content))
	@echo updated $@

$(jamfile-dir):
	$(usp-mkdir-p) "$(call to-shell,$@)"

.PHONY: update
update:
