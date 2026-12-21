#!/usr/bin/env bash
# Builds the StreakWar APK against the StreakWar-test backend, never the live one.
# Workflow input android_build: bash "$GITHUB_WORKSPACE/scripts/build/streakwar.sh"
# The automatic Expo build does not read eas.json, so the app would start with no backend.
# BUILD_ARGS secret: the publishable (anon) key of StreakWar-test, nothing else.
set -euo pipefail
TEST_REF=vqizpuqmsykmhlyihyry
LIVE_REF=uzstenhkngldkrwnsmku
APK=android/app/build/outputs/apk/release/app-release.apk

export EXPO_PUBLIC_SUPABASE_URL="https://$TEST_REF.supabase.co"
export EXPO_PUBLIC_SUPABASE_ANON_KEY="${BUILD_ARGS_SECRET:?set the BUILD_ARGS secret to the StreakWar-test publishable key}"
# Same flags as the store-testing profile in eas.json. ALPHA_BUILD keeps RevenueCat off.
export EXPO_PUBLIC_ALPHA_BUILD=true EXPO_PUBLIC_FACEBOOK_LOGIN_ENABLED=true EXPO_PUBLIC_DIRECT_STRAVA_ENABLED=false

npm ci
CI=1 npx expo prebuild --platform android --no-install
# No release lint: on the runner it ran out of Metaspace, and a test APK does not need it.
(cd android && ./gradlew assembleRelease -x lintVitalAnalyzeRelease -PreactNativeArchitectures=x86_64 --build-cache)

BUNDLE=$(mktemp)
unzip -p "$APK" assets/index.android.bundle > "$BUNDLE"
grep -aq "$TEST_REF" "$BUNDLE" || { echo "The APK does not point at the test backend"; exit 1; }
! grep -aq "$LIVE_REF" "$BUNDLE" || { echo "The APK points at the live backend"; exit 1; }
