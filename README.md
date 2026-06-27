# Rust Persistência com SQLite (rusqlite)

Este projeto é uma aplicação de console em Rust que implementa um CRUD completo de clientes utilizando SQLite como banco de dados, através da crate `rusqlite`, com configuração via `.env`.

---

## 🚀 Tecnologias utilizadas

- Rust (Edition 2024)
- rusqlite (SQLite embutido)
- dotenv
- SQLite
- CLI (Terminal)

---

## 📁 Estrutura do projeto

```text
rust-persistencia-rusqlite/
│
├── db/
│   ├── migrate.sh
│   ├── script.sql
│   └── rusqlite.db
│
├── src/
│   ├── config/
│   │   └── cnn.rs
│   │
│   ├── models/
│   │   └── cliente.rs
│   │
│   ├── repositorios/
│   │   └── cliente_repositorio.rs
│   │
│   ├── tela/
│   │   └── display.rs
│   │
│   └── main.rs
│
├── .env
├── Cargo.toml
└── README.md
```

## ⚙️ Configuração do ambiente

### 1. Clonar o projeto

```bash
git clone <repo-url>
```


### 2. Configurar variáveis de ambiente

Crie ou edite o arquivo .env:

```bash
DATABASE_PATH=./db/rusqlite.db
```

### 3. Criar banco de dados

Execute a migração manualmente:

```bash
cd db
sqlite3 rusqlite.db < script.sql
```

Ou, se tiver sqlite3 instalado:
```bash
sh migrate.sh
```

## 🧠 Funcionalidades

- Criar cliente  
- Listar clientes  
- Atualizar cliente  
- Excluir cliente  

---

## 🏗️ Arquitetura

- **models** → Estruturas de dados (Cliente)  
- **config** → Conexão com banco de dados  
- **repositorios** → Operações SQL (CRUD)  
- **tela** → Interface de console  
- **main** → Menu principal  

---

## 🧾 Menu da aplicação

CRUD Clientes:
1. Criar Cliente
2. Listar Clientes
3. Atualizar Cliente
4. Excluir Cliente
5. Sair

### 🗄️ Schema do banco
```bash
CREATE TABLE clientes (
    id INTEGER PRIMARY KEY,
    nome TEXT NOT NULL,
    telefone TEXT NOT NULL
);
```

## ⚠️ Observações
- O banco é configurado via .env
- Usa rusqlite com feature bundled (não precisa instalar SQLite libs externas)
- O script .sh exige sqlite3 instalado no sistema
- Funciona em Windows, Linux e WSL

## 📌 Autor - José Elias

Projeto desenvolvido para estudo de:

- Rust
- SQLite
- Arquitetura em camadas
- Persistência de dados com rusqlite