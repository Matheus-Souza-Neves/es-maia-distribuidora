CREATE DATABASE IF NOT EXISTS es_maia
CHARACTER SET utf8mb4;

USE es_maia;

CREATE TABLE IF NOT EXISTS clientes_interessados (
    cnpj CHAR(14) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    empresa VARCHAR(150) NOT NULL,
    mensagem TEXT,
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Criar usuário exclusivo da aplicação
CREATE USER IF NOT EXISTS 'esmaia_app'@'localhost'
IDENTIFIED BY 'SUBSTITUA_POR_SUA_SENHA';

GRANT INSERT
ON es_maia.clientes_interessados
TO 'esmaia_app'@'localhost';