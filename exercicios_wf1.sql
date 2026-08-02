--EXERCICIOS WF

--DROP VIEW vwProdutos

--CREATE VIEW vwProdutos AS
--SELECT
--	BrandName AS 'Marca',
--	ColorName AS 'Cor',
--	COUNT (*) AS Quantidade_Total_Vendida,
--	ROUND (SUM (SalesAmount), 2) AS 'Receita Total'
--FROM 
--	DimProduct
--INNER JOIN
--	FactSales
--ON
--	DimProduct.ProductKey = FactSales.ProductKey
--GROUP BY
--	BrandName,
--	ColorName


--SELECT
--	DISTINCT Marca,
--	Cor,
--	Quantidade_Total_Vendida,
--	[Receita Total],
--	SUM (Quantidade_Total_Vendida) OVER () AS total_geral,
--	SUM (Quantidade_Total_Vendida) OVER (PARTITION BY Marca) AS total_por_marca,
--	ROUND ((SUM (Quantidade_Total_Vendida) OVER (PARTITION BY Marca) * 100.0) /SUM (Quantidade_Total_Vendida) OVER (), 2) AS 'percentual vendido'
--FROM 
--	vwProdutos



--SELECT
--	Marca,
--	Cor,
--	SUM (Quantidade_Total_Vendida) AS 'Quantidade por Produto',
--	RANK () OVER (ORDER BY SUM (Quantidade_Total_Vendida) DESC) AS 'Rank'
--FROM
--	vwProdutos
--WHERE 
--	Marca = 'Contoso'
--GROUP BY
--	Marca,
--	Cor,
--	Quantidade_Total_Vendida


--SELECT TOP 10 * FROM
--DimStore

--SELECT TOP 10 *
--FROM
--	FactSales

--SELECT TOP 10 * FROM
--DimDate

--ALTER VIEW vwHistoricoLojas AS
--SELECT
--	ROW_NUMBER () OVER (ORDER BY d.CalendarMonth) AS 'ID',
--	d.CalendarYear AS 'Ano',
--	d.CalendarMonthLabel AS 'Mês',
--	COUNT (s.OpenDate) AS Qtd_Lojas
--FROM
--	DimDate d
--LEFT JOIN
--	DimStore s
--ON
--	s.OpenDate = d.Datekey
--GROUP BY
--	d.CalendarYear,
--	d.CalendarMonthLabel,
--	d.CalendarMonth


--SELECT 
--	ID,
--	Mês,
--	Ano,
--	Qtd_Lojas,
--	SUM (Qtd_Lojas) OVER (ORDER BY ID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS 'Soma Móvel'
--FROM
--	vwHistoricoLojas

--SELECT 
--	ID,
--	Mês,
--	Ano,
--	Qtd_Lojas,
--	SUM (Qtd_Lojas) OVER (ORDER BY ID ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS 'Calculo de Acumulado'
--FROM
--	vwHistoricoLojas

--CREATE DATABASE Desafio
--USE Desafio

--DECLARE @AnoInicial INT, @AnoFinal INT


--SELECT @AnoInicial = 
--	YEAR(DateFirstPurchase)
--FROM
--	DimCustomer

--SELECT @AnoFinal =
--	YEAR(DateFirstPurchase)
--FROM
--	DimCustomer

--DECLARE @DataAtual DATE = CAST (CAST (@AnoInicial AS VARCHAR) + '-01-01' AS DATE)
--DECLARE @DataFinal DATE = CAST (CAST (@AnoFinal AS VARCHAR) + '-31-12' AS DATE)

--SELECT TOP 10 * FROM DimCustomer

--CREATE TABLE Calendario
--(	
--	data DATE
--)

WHILE @DataAtual <= @DataFinal

BEGIN 
	INSERT INTO Calendario (data)
	VALUES (@DataAtual);
SET @DataAtual = DATEADD(day, 1, @DataAtual)
END

ALTER TABLE Calendario 
ADD Ano INT,
Mes INT,
Dia INT,
AnoMes INT,
NomeMes INT

ALTER TABLE Calendario
ALTER COLUMN NomeMes VARCHAR (20)

	SELECT * FROM Calendario

UPDATE Calendario 
SET
	Ano = YEAR (data),
	Mes = Month (data),
	Dia = DAY (data),
	
	AnoMes = (YEAR (data) * 100) + '-' +  MONTH (data),

NomeMes = CASE MONTH (data)
	WHEN 1 THEN 'Janeiro'
	WHEN 2 THEN 'Fevereiro'
	WHEN 3 THEN 'Março'
	WHEN 4 THEN 'Abril'
	WHEN 5 THEN 'Maio'
	WHEN 6 THEN 'Junho'
	WHEN 7 THEN 'Julho'
	WHEN 8 THEN 'Agosto'
	WHEN 9 THEN 'Setembro'
	WHEN 10 THEN 'Outubro'
	WHEN 11 THEN 'Novembro'
	WHEN 12 THEN 'Dezembro'
END;

	SELECT * FROM DimCustomer

CREATE VIEW vwNovosClientes AS (
SELECT 
	ROW_NUMBER () OVER (ORDER BY AnoMes) AS ID,
	c.Ano,
	c.NomeMes,
	COUNT (d.CustomerKey) AS total_clientes
FROM
	Calendario c
LEFT JOIN
	ContosoRetailDW.dbo.DimCustomer d
ON
	c.data = d.DateFirstPurchase
GROUP BY
	Ano,
	NomeMes,
	AnoMes
)

SELECT
	NomeMes,
	SUM (total_clientes) OVER (ORDER BY NomeMes ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS 'Soma Móvel'
FROM
	vwNovosClientes

SELECT
	NomeMes,
	AVG (total_clientes) OVER (ORDER BY NomeMes ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS 'Media Móvel'
FROM
	vwNovosClientes

SELECT 
	NomeMes,
	SUM (total_clientes) OVER (ORDER BY NomeMes ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'Soma de Acumulado'
FROM
	vwNovosClientes