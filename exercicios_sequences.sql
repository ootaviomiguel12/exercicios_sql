--EXERCICIOS SEQUENCES

--CREATE DATABASE AlugaFacil1
--USE AlugaFacil1

--CREATE SEQUENCE cliente_sequence
--AS INT
--START WITH 1
--INCREMENT BY 1
--NO MAXVALUE
--NO CYCLE

--CREATE TABLE Cliente(
--	id_cliente INT,
--	nome_cliente VARCHAR (100) NOT NULL,
--	cnh VARCHAR (20) NOT NULL,
--	cartao VARCHAR (100),
--	CONSTRAINT cliente_id_cliente_pk PRIMARY KEY (id_cliente),
--	CONSTRAINT cliente_cnh_un UNIQUE (cnh)
--)

--INSERT INTO Cliente (id_cliente, nome_cliente, cnh, cartao)
--VALUES
--	(NEXT VALUE FOR cliente_sequence, 'Álvaro Tavares', '123.456.789-10', 'mastercard'),
--	(NEXT VALUE FOR cliente_sequence, 'Carlos Farias', '122.466.729-10', 'visa')

--SELECT * FROM Cliente

--CREATE SEQUENCE carro_seq
--AS INT
--START WITH 1
--INCREMENT BY 1
--NO MAXVALUE
--NO CYCLE

--CREATE TABLE Carros (
--	id_carro INT,
--	placa VARCHAR (100),
--	modelo VARCHAR (100),
--	tipo VARCHAR (100),
--	CONSTRAINT carros_id_carro_pk PRIMARY KEY (id_carro),
--	CONSTRAINT carros_placa_un UNIQUE (placa),
--	CONSTRAINT carros_tipo_ck CHECK (tipo IN ('Hatch', 'Sedan', 'SUV'))
--)

--INSERT INTO Carros (id_carro, placa, modelo, tipo)
--VALUES
--(NEXT VALUE FOR carro_seq, 'C3B-192N', 'Fit', 'Hatch'),
--(NEXT VALUE FOR carro_seq, 'C3B-132N', 'Civic', 'Sedan'),
--(NEXT VALUE FOR carro_seq, 'C2B-192N', 'HR-V', 'SUV')

--SELECT * FROM Carros

--CREATE SEQUENCE locacoes_seq
--AS INT
--START WITH 1
--INCREMENT BY 1
--NO MAXVALUE
--NO CYCLE

--CREATE TABLE Locacoes (
--	id_locacao INT,
--	data_locacao DATE NOT NULL,
--	data_devolucao DATE NOT NULL,
--	id_carro INT,
--	id_cliente INT,
--	CONSTRAINT locacoes_id_locacao PRIMARY KEY (id_locacao),
--	CONSTRAINT locacoes_id_carro FOREIGN KEY (id_carro) REFERENCES Carros (id_carro),
--	CONSTRAINT locacoes_id_cliente FOREIGN KEY (id_cliente) REFERENCES Cliente (id_cliente),
--)

--INSERT INTO Locacoes (id_locacao, data_locacao, data_devolucao, id_carro, id_cliente)
--VALUES
--	(NEXT VALUE FOR locacoes_seq, '12/10/2020', '12/11/2020', 1, 2),
--	(NEXT VALUE FOR locacoes_seq, '01/08/2020', '08/08/2020', 2, 1)

--SELECT * FROM Locacoes

--DROP SEQUENCE locacoes_seq
--DROP SEQUENCE carro_seq
--DROP SEQUENCE cliente_seq