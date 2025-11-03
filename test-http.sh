#!/bin/bash

# テストスクリプト - HTTPモード

echo "=========================================="
echo "Universal MCP Server - HTTPモードテスト"
echo "=========================================="
echo ""

# サーバーのURL
SERVER_URL="${1:-http://localhost:3000}"
API_KEY="${MCP_API_KEY}"

echo "サーバー: $SERVER_URL"
if [ -n "$API_KEY" ]; then
    echo "認証: あり (APIキー設定済み)"
    AUTH_HEADER="-H \"Authorization: Bearer $API_KEY\""
else
    echo "認証: なし"
    AUTH_HEADER=""
fi
echo ""

# ヘルスチェック
echo "1️⃣  ヘルスチェック..."
if [ -n "$API_KEY" ]; then
    curl -s "$SERVER_URL/health" | jq .
else
    curl -s "$SERVER_URL/health" | jq .
fi
echo ""

# サーバー情報
echo "2️⃣  サーバー情報取得..."
if [ -n "$API_KEY" ]; then
    curl -s -H "Authorization: Bearer $API_KEY" "$SERVER_URL/info" | jq .
else
    curl -s "$SERVER_URL/info" | jq .
fi
echo ""

echo "✅ テスト完了"
echo ""
echo "💡 ngrokでの公開:"
echo "   ngrok http 3000"
echo ""
