#!/usr/bin/env bash
set -e

# HiSH 构建脚本 — 两步法：构建 unsigned HAP + 外部签名
source ~/.local/ohos/setup.sh

SIGN_DIR=~/.local/ohos/signing
HAP_SIGN_TOOL=~/.local/ohos/command-line-tools/sdk/default/openharmony/toolchains/lib/hap-sign-tool.jar
NEW_PASS="12345678901234567890123456789012"
OUT_DIR="/workspace/entry/build/default/outputs/default"

cd /workspace

echo "=== Step 1: hvigorw build ==="
hvigorw assembleHap --no-daemon

echo ""
echo "=== Step 2: sign HAP ==="
java -jar $HAP_SIGN_TOOL sign-app \
  -mode localSign \
  -keyAlias "hish-app-key-v3" \
  -keyPwd "$NEW_PASS" \
  -appCertFile "$SIGN_DIR/hish-app-chain-v3.cer" \
  -profileFile "$SIGN_DIR/hish-profile-debug-v3.p7b" \
  -inFile "$OUT_DIR/entry-default-unsigned.hap" \
  -signAlg "SHA256withECDSA" \
  -keystoreFile "$SIGN_DIR/hish-keystore-v3.p12" \
  -keystorePwd "$NEW_PASS" \
  -outFile "$OUT_DIR/entry-default-signed.hap" \
  -compatibleVersion 18 \
  -signCode "1"

echo ""
echo "=== 完成 ==="
ls -lh "$OUT_DIR/"*.hap
