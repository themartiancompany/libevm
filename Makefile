# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL ?= bash
_NPM ?= true
PREFIX ?= /usr/local
_PROJECT=libevm
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/$(_PROJECT)
NODE_DIR=$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man
DATA_DIR?=$(DESTDIR)$(PREFIX)/share/$(_PROJECT)

_MAKE_LINK=\
  ln \
    -sv
_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_EXE=\
  install \
    -vDm755
_INSTALL_DIR=\
  install \
    -vdm755

DOC_FILES=\
  $(wildcard \
      *.rst)
SCRIPT_FILES=\
  $(wildcard \
      $(_PROJECT)/*)

all: build-npm submodules

submodules:


	for _path in \
	      "$(_PROJECT)/nodejs" \
	      "data" \
	      "docs" \
	      "man"; do \
	  git \
	    submodule \
	      update \
	      --init \
	        "$${_path}"; \
	done

check: shellcheck

shellcheck:

	shellcheck \
	  -s \
	    "bash" \
	  $(SCRIPT_FILES)

build-npm:

	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  build-npm


install: install-scripts install-doc install-man


install-scripts:

	$(_INSTALL_EXE) \
	  "$(_PROJECT)/bash/$(_PROJECT)-requirements" \
	  "$(BIN_DIR)/$(_PROJECT)-requirements"
	$(_INSTALL_FILE) \
	  "$(_PROJECT)/bash/$(_PROJECT)" \
	  "$(LIB_DIR)/$(_PROJECT)"
	if [[ $(_NPM) == "true" ]]; then \
	  make \
	    install-npm; \
	  $(_MAKE_LINK) \
	   "$(PREFIX)/lib/node_modules/$(_PROJECT)/$(_PROJECT)" \
	   "$(LIB_DIR)/$(_PROJECT)-js"; \
	  $(_MAKE_LINK) \
	   "$(PREFIX)/lib/node_modules/$(_PROJECT)" \
	   "$(LIB_DIR)/nodejs"; \
	elif [[ "$(_NPM)" == "false" ]]; then \
	  $(_INSTALL_DIR) \
	    "$(LIB_DIR)/nodejs"; \
	  cp \
	    -r \
	    $$(printf \
	         "${PWD}/$(_PROJECT)/nodejs/%s " \
	         $$(cat \
	              "$(_PROJECT)/nodejs/package.json" | \
	              jq \
	                --raw-output \
	                '.files[]')) \
	    "$(LIB_DIR)/nodejs"; \
	  $(_MAKE_LINK) \
	   "$(PREFIX)/lib/$(_PROJECT)/nodejs/$(_PROJECT)" \
	   "$(LIB_DIR)/$(_PROJECT)-js" || \
	   true; \
	else \
	  echo \
	    "Invalid value '$(_NPM)' for variable" \
	    "'_NPM'." \
	  1>&2; \
	  exit \
	    1; \
	fi

install-npm:

	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  install-npm; \
	cd \
	  "../.."
	$(_INSTALL_DIR) \
	  "$(LIB_DIR)"
	$(_MAKE_LINK) \
	  "$(NODE_DIR)/$(_PROJECT)" \
	  "$(LIB_DIR)/$(_PROJECT)-js" || \
	  true

install-doc:

	$(_INSTALL_FILE) \
	  $(DOC_FILES) \
	  -t \
	  $(DOC_DIR)

install-data:

	make \
	  submodules
	$(_INSTALL_FILE) \
	  "data/$(_PROJECT).svg" \
	  "$(DATA_DIR)/icons/hicolor/scalable/apps/$(_PROJECT).svg"
	$(_INSTALL_FILE) \
	  "data/$(_PROJECT).png" \
	  "$(DATA_DIR)/icons/hicolor/512x512/apps/$(_PROJECT).png"

install-man:

	$(_INSTALL_DIR) \
	  "$(MAN_DIR)/man1"
	rst2man \
	  "man/$(_PROJECT).1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT).1"
	rst2man \
	  "man/$(_PROJECT).js.1.rst" \
	  "$(MAN_DIR)/man1/$(_PROJECT).js.1"

.PHONY: check install install-doc install-man install-scripts shellcheck submodules
