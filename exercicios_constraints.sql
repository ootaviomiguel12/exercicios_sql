--EXERCICIOS CONSTRAINTS

--criando a database
--CREATE DATABASE AlugaFacil

--trocando para a database criada
--USE AlugaFacil

--criando as tabelas cliente, carro e locacoes
--e suas devidas constraints

CREATE TABLE Cliente (
id_cliente INT IDENTITY (1, 1),
nome_cliente VARCHAR (100) NOT NULL,
cnh VARCHAR (20) NOT NULL,
cartao VARCHAR NOT NULL,
CONSTRAINT cliente_id_cliente_pk PRIMARY KEY (id_cliente),
CONSTRAINT cliente_cnh_un UNIQUE (cnh)
)

CREATE TABLE Carro (
id_carro INT IDENTITY (1, 1),
placa VARCHAR (10) NOT NULL,
tipo VARCHAR (20) NOT NULL,
modelo VARCHAR (20) NOT NULL,
CONSTRAINT carro_id_carro_ok PRIMARY KEY (id_carro),
CONSTRAINT carro_placa_un UNIQUE (placa),
CONSTRAINT carro_tipo_ck CHECK (tipo IN ('Hatch', 'Sedan', 'SUV'))
)

CREATE TABLE Locacoes (
id_locacao INT IDENTITY (1, 1),
data_locacao DATE NOT NULL,
data_devolucao DATE NOT NULL,
id_cliente INT NOT NULL,
id_carro INT NOT NULL,
CONSTRAINT locacoes_id_locacao PRIMARY KEY (id_locacao),
CONSTRAINT locacoes_id_cliente_fk FOREIGN KEY (id_cliente) REFERENCES Cliente (id_cliente),
CONSTRAINT locacoes_id_carro_fk FOREIGN KEY (id_carro) REFERENCES Carro (id_carro)
)

--violando as constraints
INSERT INTO Cliente (nome_cliente, cnh, cartao)
VALUES
('Breno Vieira', '8708141374')

INSERT INTO Carro (modelo, placa, tipo)
VALUES
('Civic', 'C3B849H', 'Pick-up')

--DROP DATABASE AlugaFacil