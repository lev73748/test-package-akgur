#!/bin/bash
set -euo pipefail

# Аргументы от workflow: $1 = ARCH, $2 = VERSION
ARCH="${1:?Architecture is required}"
VERSION="${2:?Version is required}"

# Имя пакета берем из переменной окружения PKG, которую передает workflow
PKG_NAME="${PKG:-$(basename "$(pwd)")}"

echo ">>> Building $PKG_NAME v$VERSION for $ARCH"

# 1. Определяем компилятор
case "$ARCH" in
  aarch64) CC="aarch64-linux-android-clang" ;;
  arm)     CC="armv7a-linux-androideabi-clang" ;;
  x86_64)  CC="x86_64-linux-android-clang" ;;
  i686)    CC="i686-linux-android-clang" ;;
  *)       echo "Error: Unknown architecture $ARCH"; exit 1 ;;
esac

# Fallback на общий clang, если специфичного нет
if ! command -v $CC &> /dev/null; then
    if command -v clang &> /dev/null; then
        case "$ARCH" in
            aarch64) TARGET="aarch64-linux-android" ;;
            arm)     TARGET="armv7a-linux-androideabi" ;;
            x86_64)  TARGET="x86_64-linux-android" ;;
            i686)    TARGET="i686-linux-android" ;;
        esac
        CC="clang --target=$TARGET"
    else
        echo "Error: No compiler found."
        exit 1
    fi
fi

# 2. Ищем исходники
SRC_FILES=$(find . -maxdepth 3 -name "*.c" -type f | head -20)
if [ -z "$SRC_FILES" ]; then
    echo "Error: No .c files found."
    exit 1
fi

# 3. Компиляция
$CC -static -O2 -o "$PKG_NAME" $SRC_FILES

# 4. Подготовка структуры для .akg
mkdir -p bin
cp "$PKG_NAME" bin/

echo ">>> Build complete: ./bin/$PKG_NAME"
