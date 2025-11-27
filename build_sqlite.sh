#!/usr/bin/env bash

SQLITE_VERSION="3510000"
SQLITE_PREFIX="/opt/sqlite"

mkdir -p ~/build/sqlite
cd ~/build/sqlite

wget "https://sqlite.org/2025/sqlite-autoconf-${SQLITE_VERSION}.tar.gz"
tar xvf "sqlite-autoconf-${SQLITE_VERSION}.tar.gz"
cd "sqlite-autoconf-${SQLITE_VERSION}"

export PREFIX="$SQLITE_PREFIX"
export LDFLAGS="-L$PREFIX/lib -lm"
export LIBS="-lm"

./configure --prefix="$PREFIX" --enable-shared
make -j$(nproc)
sudo make install


#!/usr/bin/env bash

SQLITE_VERSION="3510000"
SQLITE_PREFIX="/opt/sqlite"

mkdir -p ~/build/sqlite
cd ~/build/sqlite

wget "https://sqlite.org/2025/sqlite-autoconf-${SQLITE_VERSION}.tar.gz"
tar xvf "sqlite-autoconf-${SQLITE_VERSION}.tar.gz"
cd "sqlite-autoconf-${SQLITE_VERSION}"

export PREFIX="$SQLITE_PREFIX"
export LDFLAGS="-L$PREFIX/lib -lm"
export CPPFLAGS="-I$PREFIX/include"

./configure \
  --prefix="$PREFIX" \
  --enable-shared \
  --enable-load-extension \
  --enable-fts5 \
  --enable-json1

make -j$(nproc)
sudo make install

