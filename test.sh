#!/bin/bash

# Universal MCP Server テストスクリプト

echo "==================================="
echo "Universal MCP Server - 簡易テスト"
echo "==================================="
echo ""

# ビルドディレクトリの確認
if [ ! -d "build" ]; then
    echo "❌ buildディレクトリが見つかりません。npm run buildを実行してください。"
    exit 1
fi

if [ ! -f "build/index.js" ]; then
    echo "❌ build/index.jsが見つかりません。npm run buildを実行してください。"
    exit 1
fi

echo "✅ ビルド済みファイルが確認できました"
echo ""

# ログディレクトリの作成
mkdir -p logs
mkdir -p data

echo "📁 必要なディレクトリを準備しました"
echo ""

echo "🚀 MCPサーバーの起動テスト"
echo "   (Ctrl+C で終了してください)"
echo ""
echo "-----------------------------------"
echo ""

# サーバー起動
node build/index.js
