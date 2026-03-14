#!/bin/sh

VERSION=0.1.0

#
# An absolute scam of a "build"
#

cd "$(dirname "$(readlink -f "$0")")"

echo -e "Cleaning build directory"
rm -rf build
mkdir -p build

echo -e "Rolling archive"
tar -czf build/micronation-$VERSION.tar.gz micronation

echo -e "Testing archive"
tar -dzf build/micronation-$VERSION.tar.gz micronation
case "$?" in
    0)
    echo -e "   No discrepancies";;

    1)
    echo -e "   Discrepancies detected";;

    2)
    echo -e "   Fatal error (how are you seeing this)";;
esac

echo -e "\nDone (theoretically)"