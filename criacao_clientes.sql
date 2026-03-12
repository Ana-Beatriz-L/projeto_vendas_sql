#criacao_clientes.sql
#Versão 1- Estrutura inicial da tabela de clientes

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome_cliente VARCHAR(100) NOT NULL,
    email_cliente VARCHAR(100) UNIQUE NOT NULL,
    telefone_cliente VARCHAR(20),
    endereco_cliente TEXT,
    cidade_cliente VARCHAR(50),
    estado_cliente CHAR(2),
    cep_cliente VARCHAR(10)
);
