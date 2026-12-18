#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
command -v gradle >/dev/null 2>&1 || { echo 'Gradle 8.9 is required.' >&2; exit 1; }
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
[ -n "$SDK" ] && [ -f "$SDK/platforms/android-35/android.jar" ] || { echo 'Android SDK Platform 35 is required. Set ANDROID_HOME.' >&2; exit 1; }
gradle :app:assembleDebug
test -s app/build/outputs/apk/debug/app-debug.apk
printf '%s\n' 'app/build/outputs/apk/debug/app-debug.apk'
