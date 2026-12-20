[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (-------------------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025  Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (-------------------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the GNU Affero)
[comment]: <> (General Public License as published by the Free)
[comment]: <> (Software Foundation, either version 3 of the License.)

[comment]: <> (This program is distributed in the hope that it will be useful,)
[comment]: <> (but WITHOUT ANY WARRANTY; without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the)
[comment]: <> (GNU Affero General Public License for more details.)

[comment]: <> (You should have received a copy of the GNU Affero General Public)
[comment]: <> (License along with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# Ethereum Virtual Machine (EVM) Library (`libevm`)

<div
   align="center">
  <img
     src="https://libevm.data.humaninstrumentalityproject.org/libevm.png"
     width="500"
  />
</div>

A Bash and JavaScript library providing useful functions
to write native applications interacting with EVM-compatible
blockchain networks.

The library depends on
[Crash Bash](
  https://crash-bash.humaninstrumentalityproject.org),
[EVM Chains Info](
  https://evm-chains-info.humaninstrumentalityproject.org),
[EVM Chains Explorers](
  https://evm-chains-explorer.humaninstrumentalityproject.org),
the
[EVM Contracts Tools](
  https://evm-contracts-tools.humaninstrumentalityproject.org)
and it is supposed to be used with
[EVM Wallet](
  https://evm-wallet.humaninstrumentalityproject.org)
and
[Solidity Compiler](
  https://solidity-compiler.humaninstrumentalityproject.org).

The build reference tool for applications using the library
is
[EVM Make](
  https://evm-make.humaninstrumentalityproject.org).

Together with the aforementioned applications
as well as others, libEVM makes up the EVM Toolchain.

EVM stands for *Ethereum Virtual Machine*.

Significant applications developed using the library are
the
[Ethereum Virtual Machine File System](
  https://evmfs.humaninstrumentalityproject.org)
(EVMFS), the
[Ur](
  https://ur.humaninstrumentalityproject.org)
uncensorable Life and DogeOS user repository
and application store and its reference
[pub](
  https://pub.humaninstrumentalityproject.org)
publishing tool and source retrieval tool
[aspe](
  https://aspe.humaninstrumentalityproject.org),
the
[EVM OpenPGP Key Server](
  https://evm-openpgp-keyserver.humaninstrumentalityproject.org),
the uncensorable, undeletable, distributed, network-neutral,
decentralized
[Twitter](
  https://github.com/themartiancompany/twitter)
(whose sources are entirely hosted on
the EVMFS) and many others currently in development.

LibEVM is a core component of the
[Human Instrumentality Project](
  http://www.humaninstrumentalityproject.org)
(HIP).

## Documentation

You can immediately start using this library into your Bash program by
pasting the following at its beginning:

```bash
_bin="$(
  dirname \
    "$(command \
         -v \
	     "env")")"
_lib="${_bin}/../lib"
source \
  "${_lib}/libevm/libevm"
```

For a Javascript program or library you can use a similarly styled
import:

```javascript
const
  _libevm_module =
    await import(
      "../libevm/libevm-js");
```

Full documentation in HTML format is made available on
[`libevm.docs.humaninstrumentalityproject.org`](
  https://libevm.docs.humaninstrumentalityproject.org).

A mirror of the documentation submodule source code is
on The Martian Company's Github namespace on
[`themartiancompany/libevm-docs`](
  https://github.com/themartiancompany/libevm-docs).

A mirror of the documentation in HTML format is on its
[Github Pages](
  https://themartiancompany.github.io/libevm-docs).

You are actively recommended to look at existing programs
depending on the library to speed up the library usage
understanding.

### Manuals

A small library usage primer is made available a as
manual page and can be consulted with

```bash
man \
  libevm
```

The manuals are published in HTML format on
[`libevm.man.humaninstrumentalityproject.org`](
  https://libevm.man.humaninstrumentalityproject.org).

A mirror of the manuals' source code is on
[`themartiancompany/libevm-man`](
  https://github.com/themartiancompany/libevm-man).

A mirror for the HTML build is on its
[Github pages](
  https://themaritancompany.github.io/libevm-man).


## Installation

The library in this source repo
can be installed from source using GNU Make.

```bash
make \
  install
```

LibEVM has officially published on the
the uncensorable
[Ur](
  https://ur.humaninstrumentalityproject.org)
user repository and application store as
`libevm`.
The source code is published on the
[Ethereum Virtual Machine File System](
  https://evmfs.humaninstrumentalityproject.org)
so it can't possibly be taken down.

To install it from there just type

```bash
ur \
  libevm
```

A censorable HTTP Github mirror of the recipe published there,
containing a full list of the software dependencies needed to run the
tools is hosted on
[libevm-ur](
  https://github.com/themartiancompany/libevm-ur).

A censorable binary build for the GNU and Android bases of
Life and DogeOS, also compatible with the Arch Linux distribution
and the Termux pacman-based environment can be found on the
[Fur](
  https://fur.humaninstrumentalityproject.org)
and it can be installed by typing

```bash
fur \
  libevm
```

Direct links to the binary package can be directly accessed
through
[Github](
  https://github.com/themartiancompany/fur/tree/libevm)
web interface.

Be aware, differently than the Ur and EVMFS
sources, these mirrors could go offline any time
as Github and more in general all HTTP resources
are inherently unstable and censorable.

## License

The libEVM library is released by Pellegrino Prevete
under the terms of the GNU Affero General Public License version 3.0

- [Authors](
    AUTHORS.rst).
