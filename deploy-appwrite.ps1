# =================================================================================
# SCRIPT DE DEPLOY PARA APPWRITE - MALTA PROJECT (PowerShell)
# =================================================================================

Write-Host "🚀 Iniciando deploy no AppWrite..." -ForegroundColor Green

# Verificar se AppWrite CLI está instalado
try {
    appwrite --version | Out-Null
    Write-Host "✅ AppWrite CLI encontrado!" -ForegroundColor Green
} catch {
    Write-Host "❌ AppWrite CLI não encontrado. Instalando..." -ForegroundColor Yellow
    npm install -g appwrite-cli
}

# Login (se necessário)
Write-Host "🔐 Fazendo login no AppWrite..." -ForegroundColor Blue
appwrite login

# Pull configurations
Write-Host "📥 Sincronizando configurações..." -ForegroundColor Blue
appwrite pull functions

# Deploy functions
Write-Host "🚀 Fazendo deploy das functions..." -ForegroundColor Blue
appwrite push functions

Write-Host ""
Write-Host "🎉 Deploy concluído!" -ForegroundColor Green
Write-Host ""
Write-Host "🔑 PRÓXIMOS PASSOS:" -ForegroundColor Yellow
Write-Host "1. Configure as variáveis obrigatórias:"
Write-Host "   - STRIPE_SECRET_KEY"
Write-Host "   - EMAIL_USER" 
Write-Host "   - EMAIL_PASS"
Write-Host ""
Write-Host "2. Exemplo de comando para configurar variáveis:"
Write-Host "   appwrite functions create-variable --function-id=`"create-checkout-session`" --key=`"STRIPE_SECRET_KEY`" --value=`"sua_chave`"" -ForegroundColor Cyan
Write-Host ""
Write-Host "3. Verifique o arquivo DEPLOY_APPWRITE.md para instruções completas"
Write-Host ""
Write-Host "✨ Todas as variáveis do Malta Project serão reconhecidas automaticamente!" -ForegroundColor Green