#!/bin/bash

# =================================================================================
# SCRIPT DE DEPLOY PARA APPWRITE - MALTA PROJECT
# =================================================================================

echo "🚀 Iniciando deploy no AppWrite..."

# Verificar se AppWrite CLI está instalado
if ! command -v appwrite &> /dev/null; then
    echo "❌ AppWrite CLI não encontrado. Instalando..."
    npm install -g appwrite-cli
fi

echo "✅ AppWrite CLI encontrado!"

# Login (se necessário)
echo "🔐 Fazendo login no AppWrite..."
appwrite login

# Pull configurations
echo "📥 Sincronizando configurações..."
appwrite pull functions

# Deploy functions
echo "🚀 Fazendo deploy das functions..."
appwrite push functions

echo ""
echo "🎉 Deploy concluído!"
echo ""
echo "🔑 PRÓXIMOS PASSOS:"
echo "1. Configure as variáveis obrigatórias:"
echo "   - STRIPE_SECRET_KEY"
echo "   - EMAIL_USER"
echo "   - EMAIL_PASS"
echo ""
echo "2. Exemplo de comando para configurar variáveis:"
echo "   appwrite functions create-variable --function-id=\"create-checkout-session\" --key=\"STRIPE_SECRET_KEY\" --value=\"sua_chave\""
echo ""
echo "3. Verifique o arquivo DEPLOY_APPWRITE.md para instruções completas"
echo ""
echo "✨ Todas as variáveis do Malta Project serão reconhecidas automaticamente!"