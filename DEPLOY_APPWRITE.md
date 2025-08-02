# 🚀 Deploy no AppWrite - Guia Completo

## ✅ O que foi configurado

### 1. **Variáveis Automáticas Implementadas**
Seu projeto já está configurado para usar as variáveis automáticas do AppWrite:

- ✅ `APPWRITE_FUNCTION_PROJECT_ID` (reconhecido automaticamente)
- ✅ `APPWRITE_FUNCTION_API_ENDPOINT` (reconhecido automaticamente)  
- ✅ `APPWRITE_FUNCTION_API_KEY` (chave dinâmica automática)
- ✅ Fallbacks para Database ID e Collection ID

### 2. **Functions Atualizadas**
- ✅ `/api/create-checkout-session.js`
- ✅ `/api/send-paypal-confirmation.js`
- ✅ `/api/test-email-config.js`
- ✅ `server.js`

### 3. **Arquivo de Configuração**
- ✅ `appwrite.config.json` criado com suas 3 functions

## 🛠️ Como fazer o Deploy

### **Passo 1: Instalar AppWrite CLI**
```bash
npm install -g appwrite-cli
```

### **Passo 2: Login no AppWrite**
```bash
appwrite login
```

### **Passo 3: Conectar ao Projeto**
```bash
# O CLI vai detectar seu appwrite.config.json automaticamente
appwrite pull functions
```

### **Passo 4: Configurar Variáveis Secretas**
```bash
# Stripe (OBRIGATÓRIO)
appwrite functions create-variable \
  --function-id="create-checkout-session" \
  --key="STRIPE_SECRET_KEY" \
  --value="sk_test_sua_chave_stripe"

# Email (OBRIGATÓRIO)
appwrite functions create-variable \
  --function-id="send-paypal-confirmation" \
  --key="EMAIL_USER" \
  --value="seu_email@gmail.com"

appwrite functions create-variable \
  --function-id="send-paypal-confirmation" \
  --key="EMAIL_PASS" \
  --value="sua_senha_app"

# Aplicar para todas as functions que precisam
appwrite functions create-variable \
  --function-id="test-email-config" \
  --key="EMAIL_USER" \
  --value="seu_email@gmail.com"
```

### **Passo 5: Deploy das Functions**
```bash
appwrite push functions
```

## 🎯 Variáveis que serão AUTOMÁTICAS

Quando você fizer deploy no AppWrite, estas variáveis serão fornecidas automaticamente:

```javascript
// ✅ AUTOMÁTICAS - Não precisa configurar
process.env.APPWRITE_FUNCTION_PROJECT_ID    // = "686ff4a2001595970536"
process.env.APPWRITE_FUNCTION_API_ENDPOINT  // = "https://fra.cloud.appwrite.io/v1"
process.env.APPWRITE_FUNCTION_API_KEY       // = chave dinâmica gerada automaticamente
```

## 🔑 Variáveis que você DEVE configurar

### **Obrigatórias:**
- `STRIPE_SECRET_KEY` - Para processar pagamentos
- `EMAIL_USER` - Seu email SMTP
- `EMAIL_PASS` - Senha do app do Gmail
- `EMAIL_FROM` - Email remetente

### **Opcionais:**
- `TELEGRAM_USERNAME` - Para notificações
- `PAYPAL_CLIENT_ID` - Para PayPal
- `PAYPAL_CLIENT_SECRET` - Para PayPal

## 📋 Comandos úteis

```bash
# Ver logs de uma function
appwrite functions list-executions --function-id="create-checkout-session"

# Ver variáveis de uma function
appwrite functions list-variables --function-id="create-checkout-session"

# Atualizar uma variável
appwrite functions update-variable \
  --function-id="create-checkout-session" \
  --variable-id="variable-id" \
  --value="novo-valor"

# Redeployar uma function
appwrite functions create-deployment \
  --function-id="create-checkout-session" \
  --code="."
```

## 🎉 Vantagens do Deploy no AppWrite

1. **🔄 Auto-scaling**: Functions escalam automaticamente
2. **🔒 Segurança**: Variáveis secretas ficam seguras
3. **📊 Monitoring**: Logs e métricas integrados
4. **🌍 CDN**: Deploy global automático
5. **💰 Pay-per-use**: Paga apenas pelo que usar

## ⚠️ Importantes

1. **Não commite** o arquivo `.env` com suas chaves reais
2. **Use** o `.env.template` como referência
3. **Configure** as variáveis via CLI ou Console do AppWrite
4. **Teste** cada function depois do deploy

---

**🎯 Resultado**: Todas as variáveis do Malta/AppWrite serão reconhecidas automaticamente! 
Você só precisa configurar as chaves do Stripe e email uma vez.