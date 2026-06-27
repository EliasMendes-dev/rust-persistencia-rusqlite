#!/bin/bash

# Nome do arquivo de banco de dados
DB_FILE="rusqlite.db"

# Caminho para o arquivo SQL de criação das tabelas
SQL_FILE="script.sql"

# Verifica se o arquivo de banco de dados já existe
if [ -f "$DB_FILE" ]; then
    echo "O banco de dados '$DB_FILE' já existe."
    exit 1
fi

# Executa os comandos SQL contidos no arquivo
if sqlite3 "$DB_FILE" < "$SQL_FILE"; then
    echo "Banco de dados '$DB_FILE' criado com sucesso."
else
    echo "Erro ao criar o banco."
    exit 1
fi