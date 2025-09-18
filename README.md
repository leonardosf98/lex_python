# Assistente Virtual com AWS Lex e Vue.js

Este projeto foi desenvolvido para uma palestra do **Orange Juice**, comunidade de tecnologia da FCamara. O objetivo é demonstrar como integrar o [Amazon Lex](https://docs.aws.amazon.com/lexv2/latest/dg/what-is.html) (serviço de chatbot da AWS) em uma aplicação web moderna usando **Vue.js**.

## Tecnologias Utilizadas

- **Vue.js 3**: Framework JavaScript para construção de interfaces web reativas.
- **AWS SDK v3**: Utilizamos os pacotes [`@aws-sdk/client-lex-runtime-v2`](https://www.npmjs.com/package/@aws-sdk/client-lex-runtime-v2) e [`@aws-sdk/credential-providers`](https://www.npmjs.com/package/@aws-sdk/credential-providers) para comunicação com o Lex e autenticação via Cognito.
- **Amazon Cognito**: Gerencia autenticação dos usuários e fornece o *Identity Pool* para credenciais temporárias.

## Como configurar e rodar

### 1. Criar um Bot no Amazon Lex

- Acesse o console do [Amazon Lex](https://console.aws.amazon.com/lexv2/home).
- Crie um novo bot, configure intents e treine o bot.
- Publique o bot e copie o **Bot ID** e o **Bot Alias ID**.

### 2. Criar um Identity Pool no Amazon Cognito

- Acesse o console do [Amazon Cognito](https://console.aws.amazon.com/cognito/home).
- Crie um novo *Identity Pool* (não precisa de login federado para testes).
- Copie o **Identity Pool ID** e a região.

### 3. Configurar variáveis de ambiente

Crie ou edite o arquivo `.env` na raiz do projeto:

```
VUE_APP_LEX_BOT_ID=SEU_BOT_ID
VUE_APP_LEX_BOT_ALIAS_ID=SEU_ALIAS_ID
VUE_APP_AWS_REGION=sua-regiao
VUE_APP_IDENTITY_POOL_ID=seu-identity-pool-id
```

### 4. Instalar dependências

```sh
npm install
```

### 5. Rodar o projeto

```sh
npm run serve
```

Acesse [http://localhost:8080](http://localhost:8080) para testar o chatbot.

## Estrutura do Projeto

- [`src/App.vue`](src/App.vue): Interface principal do chatbot.
- [`src/aws-demo.js`](src/aws-demo.js): Configuração do cliente Lex usando variáveis de ambiente.
- [`src/assets/styles.css`](src/assets/styles.css): Estilos customizados.

## Observações

- O projeto foi pensado para fins educacionais e demonstração.
- Para produção, recomenda-se configurar permissões e autenticação de forma segura no Cognito.

---

Qualquer dúvida, entre em contato ou participe da comunidade **Orange Juice**!
