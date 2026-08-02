--CREATE TABLE 
--Calendario10
--(data DATE)

--DECLARE @varAnoInicial INT = YEAR((SELECT MIN(DateFirstPurchase) FROM
--ContosoRetailDW.dbo.DimCustomer))
--DECLARE @varAnoFinal INT = YEAR((SELECT MAX(DateFirstPurchase) FROM
--ContosoRetailDW.dbo.DimCustomer))
--DECLARE @varDataInicial DATE = DATEFROMPARTS(@varAnoInicial, 1, 1)
--DECLARE @varDataFinal DATE = DATEFROMPARTS(@varAnoFinal, 12, 31)
--WHILE @varDataInicial <= @varDataFinal
--BEGIN
--INSERT INTO Calendario10(data) VALUES(@varDataInicial)
--SET @varDataInicial = DATEADD(DAY, 1, @varDataInicial)
--END
--SELECT * FROM Calendario10

--ALTER TABLE Calendario10
--ADD Ano INT,
--Mes INT,
--Dia INT,
--AnoMes INT,
--NomeMes VARCHAR(50)

----3) Passo 3: Criar colunas auxiliares na tabela Calendario

--UPDATE Calendario10 SET Ano = YEAR(data)
--UPDATE Calendario10 SET Mes = MONTH(data)
--UPDATE Calendario10 SET Dia = DAY(data)
--UPDATE Calendario10 SET AnoMes = CONCAT(YEAR(data), FORMAT(MONTH(data), '00'))
--UPDATE Calendario10 SET NomeMes =
--CASE
--WHEN MONTH(data) = 1 THEN 'Janeiro'
--WHEN MONTH(data) = 2 THEN 'Fevereiro'
--WHEN MONTH(data) = 3 THEN 'Março'
--WHEN MONTH(data) = 4 THEN 'Abril'
--WHEN MONTH(data) = 5 THEN 'Maio'
--WHEN MONTH(data) = 6 THEN 'Junho'
--WHEN MONTH(data) = 7 THEN 'Julho'
--WHEN MONTH(data) = 8 THEN 'Agosto'
--WHEN MONTH(data) = 9 THEN 'Setembro'
--WHEN MONTH(data) = 10 THEN 'Outubro'
--WHEN MONTH(data) = 11 THEN 'Novembro'
--WHEN MONTH(data) = 12 THEN 'Dezembro'
--END

--ALTER VIEW vwNovosClientes10 AS(
--SELECT
--ROW_NUMBER() OVER(ORDER BY AnoMes) AS 'ID',
--Ano,
--NomeMes,
--AnoMes,
--COUNT(DimCustomer.DateFirstPurchase) AS 'Novos_Clientes'
--FROM Calendario10
--LEFT JOIN ContosoRetailDW.dbo.DimCustomer
--ON Calendario10.data = DimCustomer.DateFirstPurchase
--GROUP BY Ano, NomeMes, AnoMes
--)
--SELECT * FROM vwNovosClientes10

--SELECT
--	NomeMes,
--	Ano,
--	SUM (Novos_Clientes) OVER (ORDER BY NomeMes ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS 'Soma Móvel'
--FROM
--	vwNovosClientes10
--GROUP BY
--	NomeMes,
--	Ano,
--	Novos_Clientes,
--	AnoMes
--ORDER BY
--	AnoMes ASC,
--	Ano ASC

--SELECT
--	NomeMes,
--	Ano,
--	AVG (Novos_Clientes) OVER (ORDER BY NomeMes ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS 'Soma Móvel'
--FROM
--	vwNovosClientes10
--GROUP BY
--	NomeMes,
--	Ano,
--	Novos_Clientes,
--	AnoMes
--ORDER BY
--	AnoMes ASC,
--	Ano ASC

--SELECT
--	NomeMes,
--	Ano,
--	SUM (Novos_Clientes) OVER (ORDER BY NomeMes ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'Soma de Acumulado'
--FROM
--	vwNovosClientes10
--GROUP BY
--	NomeMes,
--	Ano,
--	Novos_Clientes,
--	AnoMes
--ORDER BY
--	AnoMes ASC,
--	Ano ASC

--SELECT
--	NomeMes,
--	Ano,
--	SUM (Novos_Clientes) OVER (PARTITION BY Ano ORDER BY ID) AS 'Soma de Acumulado Intra-Ano'
--FROM
--	vwNovosClientes10

SELECT 
	ID,
	NomeMes,
	Ano,
	AnoMes,
	FORMAT ((Novos_Clientes * 1.0 / NULLIF (LAG (Novos_Clientes, 1) OVER (ORDER BY ID), 0)) -1, '0.00%') AS 'percentual de crescimento MoM',
	FORMAT ((Novos_Clientes * 1.0 / NULLIF (LAG (Novos_Clientes, 12) OVER (ORDER BY ID), 0)) -1, '0.00%') AS 'MoM de um ano para o outro'
FROM
	vwNovosClientes10