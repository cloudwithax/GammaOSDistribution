#!/bin/bash
# GammaOS RGDS Build Script
# Builds LineageOS 19.1 / Android 12 GSI for Anbernic RG DS (RK3568)

set -e

echo "GammaOS RGDS - Android 12 Build"
echo "Target: Anbernic RG DS (RK3568)"
echo ""

# Build output directory
mkdir -p out/home/build-output

# Use the unified buildbot in nosync mode (repo already synced)
HOME="$PWD/out/home" bash lineage_build_unified/buildbot_unified.sh treble 64VN nosync
