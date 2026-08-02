----EXERCICIOS PROCEDURES
--	USE ContosoRetailDW

--SELECT TOP 10 * FROM DimProduct
--SELECT TOP 10 * FROM DimProductCategory
--SELECT TOP 10 * FROM DimProductSubcategory

--CREATE PROCEDURE pr_ProdutosPorCategoria (@Marca VARCHAR (MAX))
--AS
--BEGIN


--	SELECT 
--		COUNT (*) AS total,
--		c.ProductCategoryName AS categoria
--	FROM
--		DimProduct p
--	INNER JOIN 
--		DimProductSubcategory s
--	ON 
--		p.ProductSubcategoryKey = s.ProductSubcategoryKey
--	INNER JOIN 
--		DimProductCategory c
--	ON 
--		s.ProductCategoryKey = c.ProductCategoryKey
--	WHERE 
--		BrandName = @Marca
--	GROUP BY
--		c.ProductCategoryName

--END

--EXECUTE pr_ProdutosPorCategoria @Marca

--SELECT TOP 10 * FROM DimCustomer

--CREATE PROCEDURE pr_TopClientes (@PrimeirosClientes INT)
--AS
--BEGIN

--	SELECT
--		TOP (@PrimeirosClientes)
--		FirstName, 
--		LastName,
--		DateFirstPurchase
--	FROM
--		DimCustomer
--	WHERE
--		DateFirstPurchase IS NOT NULL
--	ORDER BY
--		DateFirstPurchase ASC
--END

--EXECUTE pr_TopClientes @PrimeirosClientes = 20

--CREATE PROCEDURE pr_Contratados (@Mes INT, @Ano INT)
--AS
--BEGIN

--	SELECT
--		*
--	FROM
--		DimEmployee
--	WHERE 
--		MONTH (HireDate) = @Mes
--		AND
--		YEAR (HireDate) = @Ano
--END

--EXECUTE pr_Contratados @Mes = 1, @Ano = 1999

--DROP DATABASE AlugaFacil
--CREATE DATABASE AlugaFacil2
--USE AlugaFacil2
--CREATE TABLE Carros(
--id_carro INT,
--placa VARCHAR(100) NOT NULL,
--modelo VARCHAR(100) NOT NULL,
--tipo VARCHAR(100) NOT NULL,
--valor FLOAT NOT NULL,
--CONSTRAINT carro_id_carro_pk PRIMARY KEY(id_carro)
--)
--INSERT INTO Carros(id_carro, placa, modelo, tipo, valor) VALUES
--(1, 'CRU-1111', 'Chevrolet Cruze', 'Sedan', 140000),
--(2, 'ARG-2222', 'Fiat Argo', 'Hatch', 80000),
--(3, 'COR-3333', 'Toyota Corolla', 'Sedan', 170000),
--(4, 'TIG-4444', 'Caoa Chery Tiggo', 'SUV', 190000)

--CREATE PROCEDURE pr_Carro (@IDCarro INT, @placa VARCHAR (10), @modelo VARCHAR (MAX), @tipo VARCHAR (MAX), @valor INT)
--AS 
--BEGIN

--INSERT INTO Carros (id_carro, placa, modelo, tipo, valor)
--VALUES
--(@IDCarro, @placa, @modelo, @tipo, @valor)
--END

--EXECUTE pr_Carro
--	@IDCarro = 5,
--	@placa = 'GOL-5555',
--	@modelo = 'Volkswagen Gol',
--	@tipo = 'Hatch',
--	@valor= 80000

--CREATE PROCEDURE pr_AlteracaoValor (@ID_Carro INT, @NovoValor INT)
--AS
--BEGIN

--UPDATE Carros
--SET
--	valor = @NovoValor
--WHERE 
--	id_carro = @ID_Carro

--END

--EXECUTE pr_AlteracaoValor
--	@ID_Carro = 1,
--	@NovoVAlor = 40000

--SELECT * FROM Carros

--CREATE PROCEDURE pr_DeletarCarro (@ID_Carro INT)
--AS
--BEGIN

--DELETE FROM Carros
--WHERE id_carro = @ID_Carro

--END

--EXECUTE pr_DeletarCarro @ID_Carro = 1

--SELECT * FROM Carros