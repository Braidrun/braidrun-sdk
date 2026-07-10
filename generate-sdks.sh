#!/usr/bin/env bash
# =============================================================================
# Generate Braidrun Web API/Webhook SDKs for common languages using the
# bundled openapi-generator-cli.
#
# Usage:  bash generate-sdks.sh
# Output: one subdirectory per language under this directory.
# =============================================================================
set -u

SDK_DIR="/Users/Alex/work/braidrun/braidrun-sdk"
JAR="$SDK_DIR/openapi-generator-cli.jar"
SPEC="/Users/Alex/work/braidrun/braidrun/braidrun-web/docs/openapi/braidrun-web-openapi.yaml"
LOG_DIR="$SDK_DIR/.logs"
mkdir -p "$LOG_DIR"

# language-friendly-dir | generator-name | additional-properties
TARGETS=(
  "python|python|packageName=braidrun_sdk,projectName=braidrun-sdk"
  "typescript|typescript-fetch|npmName=braidrun-sdk,npmVersion=1.0.0"
  "typescript-axios|typescript-axios|npmName=braidrun-sdk-axios,npmVersion=1.0.0"
  "javascript|javascript|projectName=braidrun-sdk,moduleName=BraidrunSdk"
  "java|java|groupId=com.braidrun,artifactId=braidrun-sdk,invokerPackage=com.braidrun.sdk,apiPackage=com.braidrun.sdk.api,modelPackage=com.braidrun.sdk.model"
  "kotlin|kotlin|groupId=com.braidrun,artifactId=braidrun-sdk,packageName=com.braidrun.sdk"
  "go|go|packageName=braidrun"
  "csharp|csharp|packageName=Braidrun.Sdk"
  "php|php|"
  "ruby|ruby|gemName=braidrun_sdk,moduleName=BraidrunSdk"
  "rust|rust|packageName=braidrun-sdk"
  "swift5|swift5|projectName=BraidrunSdk"
  "dart|dart|pubName=braidrun_sdk"
)

pass=(); fail=()
for entry in "${TARGETS[@]}"; do
  IFS='|' read -r name gen props <<< "$entry"
  out="$SDK_DIR/$name"
  log="$LOG_DIR/$name.log"
  rm -rf "$out"
  printf '  %-18s (%s) ... ' "$name" "$gen"
  args=(-jar "$JAR" generate -i "$SPEC" -g "$gen" -o "$out")
  if [[ -n "$props" ]]; then
    args+=(--additional-properties="$props")
  fi
  if java "${args[@]}" > "$log" 2>&1; then
    files=$(find "$out" -type f | wc -l | tr -d ' ')
    echo "OK ($files files)"
    pass+=("$name")
  else
    echo "FAILED (see .logs/$name.log)"
    fail+=("$name")
  fi
done

echo
echo "==================== SUMMARY ===================="
echo "Generated (${#pass[@]}): ${pass[*]}"
if [[ ${#fail[@]} -gt 0 ]]; then
  echo "Failed    (${#fail[@]}): ${fail[*]}"
  exit 1
fi
echo "All SDKs generated successfully."
