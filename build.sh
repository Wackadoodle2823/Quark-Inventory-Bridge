#!/bin/bash
set -eu
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
cpj="Quark-r1.6-179.jar:AutoRegLib-1.3-32.jar"
compile() { java -m jdk.compiler/com.sun.tools.javac.Main -proc:none -source 8 -target 8 -Xlint:-options "$@"; }
compile -d "$out/api" $(find stubs -name '*.java')
compile -cp "$out/api:$cpj" -d "$out/classes" $(find src -name '*.java')
jarname=QuarkInventoryBridge-1.12.2-1.1.0.jar
cp mcmod.info "$out/classes/"
cp -R assets "$out/classes/"
python3 -m zipfile -c "$out/$jarname" "$out/classes/mcmod.info" "$out/classes/theone" "$out/classes/assets"
compile -cp "$out/$jarname:$out/api:$cpj" -d "$out/tests" $(find tests -name '*.java')
classpath="$out/tests:$out/$jarname:$out/api:$cpj"
for suite in Planner Container Farm Loss Deposit Chest Hotbar Click Cursor; do
    java -cp "$classpath" "theone.inventorycompat.${suite}Test"
done
cartjar="${ASTIKOR_JAR:-astikorcarts-1.12.2-0.1.2.8.jar}"
if [ -f "$cartjar" ]; then
    java -cp "$classpath:$cartjar" theone.inventorycompat.CartTest
else
    echo 'SKIPPED cargo test (set ASTIKOR_JAR to the 1.12.2-0.1.2.8 JAR)'
fi
cp "$out/$jarname" "$jarname"
