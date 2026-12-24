#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Исходная папка с QVM после сборки
SRC_DIR="$SCRIPT_DIR/build/Release/baseq3/vm"
# Папка, куда нужно скопировать QVM для запуска
DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
DST_DIR="$DATA_HOME/Quake3/ioq3/vm"

# Создаём папку назначения, если её нет
mkdir -p "$DST_DIR"

# Копируем файлы ui.qvm, cgame.qvm, qagame.qvm с заменой существующих
cp -f "$SRC_DIR"/{ui,qagame,cgame}.qvm "$DST_DIR"/

# Запуск ioquake3
cd "$SCRIPT_DIR/build/Release" || exit 1
./ioquake3 +set fs_game ioq3 +map q3dm17
