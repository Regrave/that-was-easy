#!/bin/sh
set -e
SERVER=$(cd "${1:?usage: build.sh <NeoForge 21.1 server folder>}" && pwd)
cd "$(dirname "$0")"
VERSION=$(sed -n 's/^version="\(.*\)"/\1/p' res/META-INF/neoforge.mods.toml)
CP=$(find "$SERVER/libraries" -name '*.jar' | grep -v -E 'server-1.21.1-[0-9.]+-(slim|extra|unpacked)|/net/minecraft/server/1.21.1/server-1.21.1.jar' | tr '\n' ':')
rm -rf out && mkdir out
javac -proc:none --release 21 -Xlint:-options -d out -cp "$CP" $(find src -name '*.java')
cp -r res/. out/
(cd out && jar cf "../thatwaseasy-$VERSION.jar" .)
echo "built thatwaseasy-$VERSION.jar"
