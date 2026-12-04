#!/bin/sh
set -e

./configure --disable-silent-rules --without-x --with-screen=slang --enable-vfs-sftp --prefix=/opt/homebrew/Cellar/midnight-commander/4.8.33 --libdir=/opt/homebrew/Cellar/midnight-commander/4.8.33/lib

make
