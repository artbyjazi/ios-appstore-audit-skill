#!/usr/bin/env bash
# Smoke tests for the scan scripts.
#
#   fixture-bad   — deliberately non-compliant; each expected finding must fire
#   fixture-clean — compliant; must produce no HARD BLOCK / LIKELY REJECTION
#
# Usage: bash tests/run_tests.sh   (from the repo root)
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SCRIPTS="$HERE/../app-store-approval/scripts"
FAILED=0

BAD="$(bash "$SCRIPTS/run_all.sh" "$HERE/fixture-bad" 2>&1)"
CLEAN="$(bash "$SCRIPTS/run_all.sh" "$HERE/fixture-clean" 2>&1)"
BADMANIFEST="$(bash "$SCRIPTS/scan_required_apis.sh" "$HERE/fixture-badmanifest" 2>&1)"

expect() { # expect <description> <regex>
  if echo "$BAD" | grep -qE "$2"; then
    echo "  PASS  $1"
  else
    echo "  FAIL  $1  (no match for: $2)"
    FAILED=$((FAILED + 1))
  fi
}

echo "fixture-bad — expected findings"
expect "ITMS-91053 undeclared required-reason API" 'ITMS-91053 :: NSPrivacyAccessedAPICategoryUserDefaults'
expect "ITMS-91053 file timestamp"                 'ITMS-91053 :: NSPrivacyAccessedAPICategoryFileTimestamp'
expect "ITMS-91061 listed SDK without manifest"    'ITMS-91061 :: Alamofire'
expect "ITMS-90683 missing HealthKit purpose str"  'ITMS-90683 :: HealthKit read'
expect "5.1.1 generic purpose string"              '5\.1\.1 :: NSCameraUsageDescription is too short'
expect "5.1.1(i) no in-app privacy policy"         '5\.1\.1\(i\) :: No in-app privacy policy'
expect "5.1.2(i) AI endpoint detected"             '5\.1\.2\(i\) :: AI endpoint call site'
expect "5.1.2(i) hasSeen consent trap"             "5\\.1\\.2\\(i\\) :: Consent logic combined with a 'seen"
expect "5.1.2(i) vendor not named"                 '5\.1\.2\(i\) :: No third-party AI vendor is named'
expect "4.8 SSO without Sign in with Apple"        '4\.8 :: Third-party login is offered'
expect "5.1.1(v) no account deletion"              '5\.1\.1\(v\) :: The app creates accounts'
expect "3.1.2 hardcoded price"                     '3\.1\.2 :: Hardcoded price string'
expect "3.1.2 no restore purchases"                '3\.1\.2 :: No Restore Purchases'
expect "3.1.2 no terms of use link"                '3\.1\.2 :: No Terms of Use'
expect "2.5.1 HealthKit without health UI"         '2\.5\.1 :: HealthKit is used but no health'
expect "5.1.3 health data next to analytics"       '5\.1\.3 :: HealthKit and advertising'
expect "1.4.1 vital-sign measurement claim"        '1\.4\.1 :: Claim to measure a vital sign'
expect "2.1 placeholder content"                   '2\.1 :: Placeholder content'
expect "2.1 test API key"                          '2\.1 :: Test/dummy API key'
expect "2.1 non-production endpoint"               '2\.1 :: Non-production endpoint'
expect "2.3.10 other marketplace reference"        '2\.3\.10 :: Reference to another marketplace'
expect "ITMS-90022 no app icon set"                'ITMS-90022 :: No AppIcon.appiconset'
expect "2.1 no launch screen"                      '2\.1 :: No launch screen found'
expect "export compliance not declared"            'export-compliance :: ITSAppUsesNonExemptEncryption is not set'
expect "2.1 missing version identifiers"           '2\.1 :: CFBundleShortVersionString not found'
expect "2.1 login flow needs demo credentials"     '2\.1 :: A login/account flow is present'
expect "3.1.2 no in-app Terms/EULA link"           '3\.1\.2 :: No Terms of Use / EULA link found'

echo
echo "fixture-badmanifest — wrong-category reason code"
if echo "$BADMANIFEST" | grep -qE 'ITMS-91055 :: Reason code DDA9\.1 is not valid'; then
  echo "  PASS  ITMS-91055 invalid reason code for category"
else
  echo "  FAIL  ITMS-91055 invalid reason code for category"
  FAILED=$((FAILED + 1))
fi

echo
echo "fixture-clean — expected silence"
noise="$(echo "$CLEAN" | grep -E '^\[(HARD BLOCK|LIKELY REJECTION)\]' || true)"
if [ -z "$noise" ]; then
  echo "  PASS  no HARD BLOCK or LIKELY REJECTION findings"
else
  echo "  FAIL  false positives on the compliant fixture:"
  echo "$noise" | sed 's/^/        /'
  FAILED=$((FAILED + 1))
fi

echo
if [ "$FAILED" -eq 0 ]; then
  echo "all tests passed"
  exit 0
fi
echo "$FAILED test(s) failed"
exit 1
