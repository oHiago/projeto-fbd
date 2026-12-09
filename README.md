# Mobilidade Urbana Colaborativa

Projeto da disciplina **Fundamentos de Bancos de Dados (2026.2)** — Universidade Federal do Ceará  
Prof.ª Lívia Almada · Turma T04  
Autor: **Antonio Hiago Cavalcante Pimenta**

Aplicação que reúne e organiza relatos feitos pelos próprios cidadãos sobre problemas de mobilidade urbana (buracos, sinalização, alagamentos, falhas no transporte público etc.). O repositório contém o **script SQL** do banco de dados (PostgreSQL) e duas **interfaces CRUD** em Python (Panel + SQLAlchemy + psycopg2).

## Estrutura do repositório

```
.
├── sql/
│   └── projeto-fbd.sql        # criação das tabelas, restrições e povoamento
├── python/
│   ├── CRUD-relato.ipynb      # interface CRUD da tabela relato
│   ├── CRUD-usuario.ipynb     # interface CRUD da tabela usuario
│   ├── requirements.txt       # dependências Python
│   └── .env.example           # modelo das variáveis de conexão
├── .gitignore
└── README.md
```

## Pré-requisitos

- PostgreSQL 14 ou superior (com pgAdmin ou `psql`)
- Python 3.10 ou superior

## 1. Criar e povoar o banco de dados

1. No PostgreSQL, crie um banco vazio:

   ```sql
   CREATE DATABASE "projeto-fbd";
   ```

2. Conecte-se a esse banco e execute o arquivo `sql/projeto-fbd.sql`.
   - No **pgAdmin**: botão direito no banco → *Query Tool* → abrir o arquivo → executar (F5).
   - No **psql**:
     ```bash
     psql -U postgres -d projeto-fbd -f sql/projeto-fbd.sql
     ```

O script começa com `DROP TABLE IF EXISTS`, então pode ser executado várias vezes e funciona em uma instalação limpa. Ele cria as 6 tabelas (`usuario`, `moderador`, `categoria`, `status`, `relato`, `atualizacao_status`) com todas as restrições e insere dados de exemplo (5 usuários, 2 moderadores, 4 categorias, 5 status, 5 relatos e 6 atualizações de status).

## 2. Configurar o ambiente Python

Dentro da pasta `python/`:

**Windows (PowerShell)**
```powershell
cd python
python -m venv venv
venv\Scripts\activate
python -m pip install -r requirements.txt
```

**Linux / macOS**
```bash
cd python
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

## 3. Configurar a conexão (`.env`)

Copie o modelo e preencha com os dados do seu PostgreSQL:

```bash
cp .env.example .env        # Windows: Copy-Item .env.example .env
```

Conteúdo do `.env`:

```dotenv
DB_HOST=localhost
DB_NAME=projeto-fbd
DB_USER=postgres
DB_PASS=sua_senha_aqui
```

## 4. Executar a aplicação

```bash
python -m panel serve CRUD-relato.ipynb --autoreload --show
```
ou

```bash
python -m panel serve CRUD-usuario.ipynb --autoreload --show
```

## Funcionalidades das interfaces

Cada interface realiza operações reais no banco (sem simulação). Os campos obrigatórios são marcados com `*`.

| Operação | CRUD de relatos | CRUD de usuários |
|---|---|---|
| **Consultar** | Lista todos ou filtra por ID, bairro, categoria e status | Lista todos ou filtra por ID, nome e e-mail |
| **Inserir** | Novo relato (autor e categoria escolhidos em listas; status inicial "Aberto") | Novo usuário; opção "É moderador" insere também em `moderador` |
| **Atualizar** | Edita o relato; ao mudar o status, exige um moderador e grava o histórico em `atualizacao_status` | Edita nome, e-mail, senha (vazia mantém a atual) e perfil de moderador |
| **Excluir** | Remove o relato e, em cascata, seu histórico de status | Remove o usuário (bloqueado se houver relatos ou histórico vinculados) |

## Contribuição

Projeto individual: todo o projeto desenvolvido por **Antonio Hiago Cavalcante Pimenta**.
