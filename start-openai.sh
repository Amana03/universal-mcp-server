#!/bin/bash

# OpenAI ChatGPT用サーバー起動スクリプト

echo "=========================================="
echo "🤖 OpenAI ChatGPT用サーバー起動"
echo "=========================================="
echo ""

# ビルド
echo "📦 Building..."
npm run build
if [ $? -ne 0 ]; then
    echo "❌ Build failed"
    exit 1
fi

# ポート設定
read -p "ポート番号を入力 (デフォルト: 3000): " PORT
PORT=${PORT:-3000}

# 認証設定
read -p "API認証を有効にしますか? (y/N): " USE_AUTH
if [[ $USE_AUTH =~ ^[Yy]$ ]]; then
    read -p "APIキーを入力: " API_KEY
    export OPENAI_API_KEY="$API_KEY"
    echo "✅ 認証が有効になりました"
else
    echo "ℹ️  認証なしで起動します"
fi

# 公開URL（ngrok使用時）
read -p "公開URL（ngrok使用時）を入力 (省略可): " PUBLIC_URL
if [ ! -z "$PUBLIC_URL" ]; then
    export PUBLIC_URL="$PUBLIC_URL"
fi

echo ""
echo "=========================================="
echo "🚀 サーバーを起動しています..."
echo "=========================================="
echo ""

export PORT="$PORT"
export HOST="0.0.0.0"

node build/openai-server.js
