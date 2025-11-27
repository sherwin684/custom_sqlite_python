#!/usr/bin/env bash

PYTHON_VERSION="3.13.0"
PYTHON_PREFIX="/opt/python-3.13"

mkdir -p ~/build/python
cd ~/build/python

wget "https://www.python.org/ftp/python/${PYTHON_VERSION}/Python-${PYTHON_VERSION}.tgz"
tar xvf "Python-${PYTHON_VERSION}.tgz"
cd "Python-${PYTHON_VERSION}"

# Use custom SQLite
# export CPPFLAGS="-I/opt/sqlite/include"
# export LDFLAGS="-L/opt/sqlite/lib"
# export LD_LIBRARY_PATH="/opt/sqlite/lib:$LD_LIBRARY_PATH"
# export PKG_CONFIG_PATH="/opt/sqlite/lib/pkgconfig:$PKG_CONFIG_PATH"

export CPPFLAGS="-I/opt/sqlite/include"
export CFLAGS="-I/opt/sqlite/include"
export C_INCLUDE_PATH="/opt/sqlite/include:${C_INCLUDE_PATH}"

export LDFLAGS="-L/opt/sqlite/lib"
export LIBRARY_PATH="/opt/sqlite/lib:${LIBRARY_PATH}"
export LD_LIBRARY_PATH="/opt/sqlite/lib:${LD_LIBRARY_PATH}"
export PKG_CONFIG_PATH="/opt/sqlite/lib/pkgconfig:${PKG_CONFIG_PATH}"

make distclean 2>/dev/null || true
./configure \
    --prefix="$PYTHON_PREFIX" \
    --enable-loadable-sqlite-extensions \
    --enable-optimizations

make -j$(nproc)
sudo make altinstall



