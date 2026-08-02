--exercicios case

--SELECT * FROM DimProduct

--DECLARE @varEconomy FLOAT
--SET @varEconomy = 0.05

--DECLARE @varRegular FLOAT
--SET @varRegular = 0.07

--DECLARE @varDeluxe FLOAT
--SET @varDeluxe = 0.09

--SELECT 
--	ProductKey AS id_produto,
--	ProductName AS nome_produto,
--	ClassName AS classe,
--	UnitPrice AS preco_unitario,
--CASE 
--WHEN ClassName = 'Economy'  THEN UnitPrice * (1 - @varEconomy)
--WHEN ClassName = 'Regular' THEN UnitPrice * (1 - @varRegular)
--ELSE UnitPrice * (1 - @varDeluxe) 
--END AS preco_com_desconto
--FROM DimProduct

--SELECT 
--	ProductKey,
--	ProductName,
--	ClassName,
--CASE 
--WHEN ClassName = 'Economy' THEN 0.05
--WHEN ClassName = 'Regular' THEN 0.07
--WHEN ClassName = 'Deluxe' THEN 0.09
--END AS desconto,
--CASE WHEN desconto = 0.05 THEN UnitPrice
--END
--FROM DimProduct

--SELECT * FROM DimProduct

--SELECT 
--	BrandName,
--	COUNT (ProductKey) AS total_produtos,
--CASE
--WHEN COUNT(ProductKey) > 500 THEN 'Categoria A'
--WHEN COUNT(ProductKey) > 100 THEN 'Categoria B'
--ELSE 'Categoria C'
--END AS Caregoria
--FROM 
--	DimProduct
--GROUP BY
--	BrandName

--SELECT 
--	StoreName,
--	EmployeeCount,
--CASE 
--WHEN (EmployeeCount >= 50) THEN 'Acima de 50 funcionarios'
--WHEN (EmployeeCount >= 40) THEN 'Entre 40 e 50 funcionarios'
--WHEN (EmployeeCount >= 30) THEN 'Entre 30 e 40 funcionarios'
--WHEN (EmployeeCount >= 20) THEN 'Entre 20 e 30 funcionarios'
--WHEN (EmployeeCount >= 10) THEN 'Entre 10 e 20 funcionarios'
--ELSE 'Abaixo de 10 funcionarios'
--END AS categoria_funcionarios
--FROM 
--	DimStore
--GROUP BY 
--	StoreName, EmployeeCount

--SELECT TOP 100 * FROM DimProduct
--SELECT TOP 100 * FROM DimProductSubcategory

--SELECT 
--	AVG (Weight) * 100 AS peso_medio
--FROM 
--	DimProduct
--GROUP BY 
--	ProductSubcategoryKey

--SELECT
--	ROUND (AVG (Weight) * 100, 2) AS peso_total,
--	s.ProductSubcategoryName,
--CASE 
--WHEN ROUND (AVG (Weight) * 100, 2) < 1000 THEN 'Rota 2' 
--ELSE 'Rota 1'
--END AS Rota
--FROM
--	DimProduct p
--INNER JOIN
--	DimProductSubcategory s
--ON
--	p.ProductSubcategoryKey = s.ProductSubcategoryKey
--GROUP BY 
--	s.ProductSubcategoryName

--SELECT 
--	FirstName AS 'nome',
--	Gender AS 'genero',
--	TotalChildren AS 'qtd.finhos',
--	EmailAddress AS 'email',
--CASE
--WHEN TotalChildren > 0
--THEN 
--CASE WHEN Gender = 'F' THEN 'Sorteio Mãe do Ano'
--ELSE 'Sorteio Pai do Ano'
--END
--ELSE 'Caminhão de Prêmios'
--END AS categoria_sorteio
--FROM 
--	DimCustomer
--GROUP BY
--	FirstName,
--	Gender,
--	TotalChildren,
--	EmailAddress

--SELECT TOP 1
--	StoreName AS nome_loja,
--	OpenDate AS data_abertura,
--	CloseDate AS data_fechamento,
--	DATEDIFF (DAY, OpenDate, GETDATE()) AS dias_ativos
--FROM
--	DimStore
--WHERE 
--	CloseDate IS NULL
--ORDER BY 
--	DATEDIFF (DAY, OpenDate, GETDATE()) DESC