#!/bin/bash
set -e

echo "=========================================="
echo "   Budowanie kernela: linux-veloce"
echo "=========================================="

# 1. Instalacja wymaganych narzędzi na Arch Linux
echo "[1/5] Sprawdzanie i instalacja narzędzi..."
sudo pacman -S --needed --noconfirm base-devel devtools git bc cpio gettext libelf pahole perl python tar xz

# 2. Przygotowanie katalogu roboczego i pobranie źródeł Archa
echo "[2/5] Pobieranie źródeł jądra Arch Linux..."
rm -rf ./src-build && mkdir ./src-build && cd ./src-build
pkgctl repo clone --protocol=https linux
cd linux

# 3. Zmiana nazwy paczki na linux-veloce
echo "[3/5] Konfigurowanie nazwy linux-veloce..."
sed -i 's/^pkgbase=linux$/pkgbase=linux-veloce/' PKGBUILD

# 4. Optymalizacje pod szybkość (Veloce) i nowoczesny sprzęt (Ryzen / Radeon)
echo "[4/5] Wdrażanie optymalizacji szybkości (1000 Hz, PREEMPT)..."
sed -i '/make olddefconfig/i \
  scripts/config --set-str CONFIG_LOCALVERSION "-veloce"\
  scripts/config --disable CONFIG_HZ_300\
  scripts/config --enable CONFIG_HZ_1000\
  scripts/config --set-val CONFIG_HZ 1000\
  scripts/config --enable CONFIG_PREEMPT\
  scripts/config --disable CONFIG_DEBUG_INFO\
  scripts/config --enable CONFIG_AMD_PSTATE\
  scripts/config --enable CONFIG_DRM_AMDGPU' PKGBUILD

# 5. Kompilacja na wszystkich dostępnych rdzeniach procesora
echo "[5/5] Rozpoczynam kompilację (to zajmie ok. 10-20 minut)..."
MAKEFLAGS="-j$(nproc)" makepkg -s --skippgpcheck

echo "=========================================="
echo " SUKCES! Gotowe paczki znajdują się w:"
echo " $(pwd)"
echo "=========================================="
