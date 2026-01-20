# 🦷 Sistema de Agendamento Odontológico (Lex + Python)

Este projeto é uma aplicação de agendamento de consultas que utiliza **Amazon Lex** para processamento de linguagem natural, **FastAPI** como backend de integração e **Vue.js** para a interface do usuário.

## 🚀 Tecnologias Utilizadas

- **Frontend:** Vue.js 3, AWS SDK (Lex Runtime v2).
- **Backend:** FastAPI (Python 3.11+), Boto3.
- **Infraestrutura AWS:**
- **Amazon Lex:** Interface de conversação (Chatbot).
- **AWS Lambda:** Fulfillment da intenção do Lex.
- **DynamoDB:** Persistência dos agendamentos.
- **Cognito Identity Pool:** Acesso seguro do frontend aos serviços AWS.

## 📂 Estrutura do Projeto

```text
LEX_PYTHON/
├── backend/               # API FastAPI e Scripts AWS
│   ├── main.py            # Servidor de integração
│   ├── lambda_function.py # Código para ser usado no AWS Lambda
│   └── schema.py          # Modelos de dados (Pydantic)
├── src/                   # Frontend Vue.js
│   ├── components/        # Componentes do Chatbot
│   └── aws.js             # Configuração do cliente AWS SDK
├── Makefile               # Automação de comandos
└── requirements.txt       # Dependências Python

```

---

## 🛠️ Configuração e Instalação

### 1. Pré-requisitos

- Node.js (v16+) e Python (3.11+).
- Conta AWS com permissões para Lex, Lambda e DynamoDB.
- AWS CLI configurado (`aws configure`).

### 2. Configuração do Banco de Dados (DynamoDB)

Crie a tabela necessária executando o comando abaixo via terminal:

```bash
aws dynamodb create-table \
  --table-name Appointments \
  --attribute-definitions AttributeName=date,AttributeType=S AttributeName=time,AttributeType=S \
  --key-schema AttributeName=date,KeyType=HASH AttributeName=time,KeyType=RANGE \
  --billing-mode PAY_PER_REQUEST

```

### 3. Variáveis de Ambiente

Renomeie os arquivos `.env.example` para `.env` no frontend e backend e preencha com suas credenciais:

- `VUE_APP_LEX_BOT_ID`: ID do seu robô no Lex.
- `VUE_APP_IDENTITY_POOL_ID`: ID do pool de identidades do Cognito.
- `API_URL`: Endereço onde o seu FastAPI estará rodando.

---

## 💻 Execução

Utilize o `Makefile` para gerenciar o ambiente de forma simplificada:

- **Instalar tudo:** `make install-frontend install-backend`
- **Rodar Frontend:** `make start-frontend` (Disponível em `localhost:8080`)
- **Rodar Backend:** `make start-backend` (Disponível em `localhost:8000`)
- **Rodar Tudo:** `make run-all`

---

## 🧠 Fluxo da Conversa

1. O usuário digita "Quero marcar uma consulta" no frontend.
2. O **Amazon Lex** identifica a intenção e coleta os slots: `AppointmentType`, `Date` e `Time`.
3. O código em `lambda_function.py` valida se a data é um domingo ou se o horário está fora do expediente (09h às 18h).
4. Após a validação, a Lambda faz um `POST` para a API FastAPI.
5. A API FastAPI salva o registro no **DynamoDB**.
