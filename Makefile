# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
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
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_DOMAIN ?= $(_PROJECT).$(_DOMAIN_ROOT)
_DATA_DOMAIN ?= $(_PROJECT).data.$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GHPAGES_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)
_GHPAGES_DATA_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)-data
_HTTP_URL ?= https://$(_DOMAIN)
_DATA_HTTP_URL ?= https://$(_DATA_DOMAIN)
HTML_GENERATOR ?= pandoc
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/$(_PROJECT)
NODE_DIR=$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man
DATA_DIR?=$(DESTDIR)$(PREFIX)/share/$(_PROJECT)
BUILD_DIR=build
BUILD_HTML_DIR=build-html

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_DIR=\
  install \
    -vdm755
_INSTALL_EXE=\
  install \
    -vDm755
_MAKE_EXE=\
  chmod \
    755
_MAKE_LINK=\
  ln \
    -sv

MD_FILES=\
  $(wildcard \
      *.md)
RST_FILES=\
  $(wildcard \
      *.rst)
DOC_FILES=\
  $(wildcard \
      *.rst)
SCRIPT_FILES=\
  $(wildcard \
      $(_PROJECT)/*)

_PUBLISH_TARGETS:=\
  gh-pages \
  publish-gh-pages
_PUBLISH_TARGETS_ALL:=\
  $(_PUBLISH_TARGETS_ALL) \
  publish
_UNINSTALL_TARGETS:=\
  uninstall-man
_UNINSTALL_TARGETS_ALL:=\
  $(_UNINSTALL_SCRIPTS_TARGETS_ALL) \
  uninstall
_PHONY_TARGETS:=\
  $(_BUILD_TARGETS_ALL) \
  $(_CHECK_TARGETS_ALL) \
  $(_CLEAN_TARGETS_ALL) \
  $(_INSTALL_TARGETS_ALL) \
  $(_PREPARE_TARGET_ALL) \
  $(_PUBLISH_TARGET_ALL) \
  $(_UNINSTALL_TARGETS_ALL)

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

clean:

	rm \
	  -rf \
	  "$(BUILD_DIR)" \
	  "$(BUILD_HTML_DIR)"

shellcheck:

	shellcheck \
	  -s \
	    "bash" \
	  $(SCRIPT_FILES)

html:

	mkdir \
	  -p \
	  "$(BUILD_HTML_DIR)"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	_HTTP_URL="$(_HTTP_URL)"; \
	_DATA_HTTP_URL="$(_DATA_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "false" ]]; then \
	  _HTTP_URL="$(_GHPAGES_HTTP_URL)"; \
	  _DATA_HTTP_URL="$(_GHPAGES_DATA_HTTP_URL)"; \
	fi; \
	sed \
	  "s|insert.domain.here|$${_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	sed \
	  "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	cp \
	  -r \
	  "COPYING" \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  *".html" \
	  *".tags" \
	  "data/favicon.ico" \
	  "data/dark-mode.html" \
	  "$(BUILD_HTML_DIR)"; \
	for _file \
	  in "favicon.html" \
	     *"tags.html" \
	     *".rst" \
	     *".md"; do \
	  sed \
	    "s|insert.domain.here|$${_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	  sed \
	    "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	done; \
	make \
	  build-html-md-$(HTML_GENERATOR); \
	make \
	  build-html-rst-$(HTML_GENERATOR); \
	cp \
	  "$(BUILD_HTML_DIR)/README.html" \
	  "$(BUILD_HTML_DIR)/index.html"; \
	rm \
	  -vf \
	  "$(BUILD_HTML_DIR)/favicon.html" \
	  "$(BUILD_HTML_DIR)/"*".tags.html" \
	  "$(BUILD_HTML_DIR)/"*".tags" \
	  "$(BUILD_HTML_DIR)/dark-mode.html" \
	  "$(BUILD_HTML_DIR)/"*.md \
	  "$(BUILD_HTML_DIR)/"*.rst;

build-html-md-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  sed \
	    "s/.rst)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -H \
	      "favicon.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done

build-html-rst-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file}" \
	    -H \
	      "$${PWD}/$${_file%.rst}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -H \
	      "favicon.html" \
	    -o \
	      "$${PWD}/$${_file%.rst}.html"; \
	done

build-npm:

	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  "build-npm"


install: install-scripts install-doc install-man

gh-pages:

	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)" \
	    --branch \
	      "gh-pages" \
	    "$(BUILD_HTML_DIR)" || \
	true; \
	git \
	  init \
	    "$(BUILD_HTML_DIR)" \
	    --initial-branch \
	      "gh-pages" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  remote \
	    add \
	      "origin-$(_GITHUB_NS)" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  pull \
	    "origin-$(_GITHUB_NS)" \
	      "gh-pages" || \
	true; \
	make \
	  html; \
	cd \
	  $(BUILD_HTML_DIR); \
	git \
	  add \
	    "COPYING" \
            "favicon.ico" \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML pages."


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

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "gh-pages"; \
	cd \
	  "$(BUILD_HTML_DIR)"; \
	git \
	  push \
	    "origin-$(_GITHUB_NS)" \
	    "gh-pages"

uninstall-man:

	make \
	  submodules
	cd \
	  "man"; \
	make \
	  uninstall

.PHONY: check install install-doc install-man install-scripts shellcheck submodules
