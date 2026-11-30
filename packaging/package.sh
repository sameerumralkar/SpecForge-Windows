#!/usr/bin/env bash
# Packages SpecForge for Windows, with its own Java runtime, so nothing else needs installing. Run it on Windows,
# from Git Bash, after building the jar:
#   (cd frontend && npm ci && npm run build) && (cd backend && mvn -B package)
#   packaging/package.sh 1.0.0
# Gives, in dist/:
#   SpecForge-<version>-windows-x64.zip   (SpecForge\SpecForge.exe)
# and, with MAKE_JAR_ZIP=1, SpecForge-<version>-jar.zip: the jar and start-specforge.cmd, for a computer with Java 21.
# Needs a JDK 21 (for jpackage) on the PATH or in JAVA_HOME.
set -euo pipefail

version="${1:?usage: packaging/package.sh <version, e.g. 1.0.0>}"
root="$(cd "$(dirname "$0")/.." && pwd)"
jar="$(ls "$root"/backend/target/spec-builder-backend-*.jar 2>/dev/null | grep -v -- '-plain' | head -1 || true)"
[ -n "$jar" ] || { echo "No backend jar: build it first (see the top of this script)." >&2; exit 1; }
jpackage="${JAVA_HOME:+$JAVA_HOME/bin/}jpackage"

case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*) ;;
  *) echo "This is the Windows edition of SpecForge: run this script on Windows, from Git Bash." >&2; exit 1 ;;
esac
case "$(uname -m)" in
  aarch64|arm64) arch=arm64 ;;
  *) arch=x64 ;;
esac

work="$root/build/package"
out="$root/dist"
rm -rf "${work:?}" && mkdir -p "$work/input" "$out"
cp "$jar" "$work/input/specforge.jar"

# jpackage wants a plain version number: 1.0.0 from v1.0.0 or 1.0.0-rc1.
app_version="$(echo "$version" | sed -E 's/^v//; s/[^0-9.].*$//')"
[ -n "$app_version" ] || app_version=1.0.0

# --win-console: SpecForge runs in a console window that shows its log; closing the window stops it.
args=(--type app-image --name SpecForge --input "$work/input" --main-jar specforge.jar
      --app-version "$app_version" --vendor SpecForge
      --description "Design APIs and generate specs, code and diagrams"
      --java-options "-Dspring.profiles.active=desktop" --java-options "-Dfile.encoding=UTF-8"
      --win-console --dest "$work/image")
[ -f "$root/packaging/icons/specforge.ico" ] && args+=(--icon "$root/packaging/icons/specforge.ico")
"$jpackage" "${args[@]}"
cp "$root/packaging/README.txt" "$work/image/"

zip="$out/SpecForge-$version-windows-$arch.zip"
rm -f "${zip:?}"
(cd "$work/image" && powershell -NoProfile -Command "Compress-Archive -Path SpecForge, README.txt -DestinationPath '$(cygpath -w "$zip")'")
echo "$zip"

# The jar with start-specforge.cmd, for a computer with Java 21.
if [ "${MAKE_JAR_ZIP:-}" = 1 ]; then
  jar_dir="$work/SpecForge-$version-jar"
  mkdir -p "$jar_dir"
  cp "$jar" "$jar_dir/specforge.jar"
  cp "$root/packaging/start-specforge.cmd" "$root/packaging/README.txt" "$jar_dir/"
  jar_zip="$out/SpecForge-$version-jar.zip"
  rm -f "${jar_zip:?}"
  (cd "$work" && powershell -NoProfile -Command "Compress-Archive -Path 'SpecForge-$version-jar' -DestinationPath '$(cygpath -w "$jar_zip")'")
  echo "$jar_zip"
fi
