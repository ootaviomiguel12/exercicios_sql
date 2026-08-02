--GROUP BY + JOIN

--SELECT TOP (100)* FROM
--FactSales 
--SELECT TOP (100) * FROM
--DimDate

--SELECT
--	SUM(f.SalesQuantity) AS total_vendido,
--	d.CalendarYear AS ano
--FROM 
--	FactSales f
--INNER JOIN 
--	DimDate d
--ON f.DateKey = d.Datekey
--WHERE 
--	d.CalendarMonthLabel = 'January'
--GROUP BY 
--	d.CalendarYear
--HAVING 
--	SUM(f.SalesQuantity) >= 1200000
--ORDER BY SUM(f.Salesquantity) DESC

--EXERCICIOS INNER JOIN + GROUP BY


--SELECT
--	SUM(f.SalesQuantity) AS quantidade_vendida,
--	c.ChannelName AS nome_canal
--FROM 
--	FactSales f
--INNER JOIN 
--	DimChannel c
--ON
--	f.channelKey = c.ChannelKey
--GROUP BY
--	c.ChannelName
--ORDER BY
--	SUM(f.SalesQuantity) DESC


--SELECT
--	SUM(f.SalesQuantity) AS quantidade_vendida,
--	SUM(f.ReturnQuantity) AS quantidade_devolvida,
--	s.StoreName AS nome_loja
--FROM 
--	FactSales f
--INNER JOIN 
--	DimStore s
--ON
--	f.StoreKey = s.StoreKey
--GROUP BY
--	s.StoreName
--ORDER BY
--	s.StoreName

--SELECT
--	SUM(f.SalesAmount) AS total_vendido,
--	d.CalendarMonthLabel AS mes,
--	d.CalendarYear AS ano
--FROM 
--	FactSales f
--INNER JOIN 
--	DimDate d
--ON
--	f.DateKey = d.Datekey
--GROUP BY
--	d.CalendarMonthLabel, d.CalendarYear
--ORDER BY
--	CalendarYear, CalendarMonthLabel ASC

--SELECT TOP (100) * FROM FactSales 
--SELECT TOP (100) * FROM DimProduct


--SELECT TOP 1
--	SUM(f.SalesQuantity) AS total_vendido,
--	d.ColorName AS cor
--FROM 
--	FactSales f
--INNER JOIN 
--	DimProduct d
--ON
--	f.ProductKey = d.ProductKey
--GROUP BY 
--	d.ColorName
--ORDER BY
--	SUM(f.SalesQuantity) DESC


--SELECT
--	SUM(f.SalesQuantity) AS total_vendido,
--	d.ProductName AS nome_produto,
--	d.ColorName AS cor
--FROM 
--	FactSales f
--INNER JOIN 
--	DimProduct d
--ON
--	f.ProductKey = d.ProductKey
--GROUP BY 
-- d.ColorName
--ORDER BY
--	SUM(f.SalesQuantity) DESC

--SELECT 
--	SUM(f.SalesQuantity) AS total_vendido,
--	d.ColorName AS cor
--FROM 
--	FactSales f
--INNER JOIN 
--	DimProduct d
--ON
--	f.ProductKey = d.ProductKey
--GROUP BY 
--	d.ColorName
--HAVING 
--	SUM(f.SalesQuantity) >= 3000000
--ORDER BY 
--	SUM(f.SalesQuantity) DESC

--SELECT TOP (100) * FROM Dim
--SELECT TOP (100) * FROM DimStore
--SELECT TOP (100) * FROM DimProduct
--SELECT TOP (100) * FROM DimProductCategory
--SELECT TOP (100) * FROM DimProductSubcategory
--SELECT TOP (100) * FROM FactSales

--SELECT 
--	SUM(fs.SalesQuantity) AS qtd_vendida,
--	c.ProductCategoryName AS categoria
--FROM 
--FactSales fs
--INNER JOIN 
--	DimProduct p
--ON 
--	fs.ProductKey = p.ProductKey
--INNER JOIN 
--	DimProductSubcategory s
--ON 
--	p.ProductSubcategoryKey =  s.ProductSubcategoryKey
--INNER JOIN
--	DimProductCategory c
--ON
--	s.ProductCategoryKey = c.ProductCategoryKey
--GROUP BY 
--	c.ProductCategoryName
--ORDER BY
--	SUM (fs.SalesQuantity) DESC




--SELECT TOP (100) *
--FROM
--DimCustomer


--SELECT TOP (100) *
--FROM
--FactOnlineSales

--SELECT
--TOP 1
--	SUM(fo.SalesQuantity) AS total_compras,
--	c.CustomerKey AS id_cliente,
--	c.FirstName AS nome,
--	c.MiddleName AS nome_meio,
--	c.LastName AS ultimo_nome
--FROM 
--	FactOnlineSales fo
--INNER JOIN
--	DimCustomer c
--ON
--	fo.CustomerKey = c.CustomerKey
--WHERE
--	c.CustomerType = 'Person'
--GROUP BY 
--	c.CustomerKey,
--	c.FirstName,
--	c.MiddleName,
--	c.LastName
--ORDER BY 
--	SUM(fo.SalesQuantity) DESC

--SELECT
--TOP 10
--	SUM(fo.SalesQuantity) AS total_compras,
--	p.ProductName AS nome_produto
--FROM 
--	FactOnlineSales fo
--INNER JOIN
--	DimCustomer c
--ON
--	fo.CustomerKey = c.CustomerKey
--INNER JOIN 
--	DimProduct p
--ON 
--	p.ProductKey = fo.ProductKey
--WHERE
--	c.CustomerKey = 7665
--GROUP BY 
--	p.ProductName
--ORDER BY 
--	SUM(fo.SalesQuantity) DESC

--SELECT 
--	SUM(fo.SalesQuantity) AS total_comprado,
--	c.Gender AS genero
--FROM
--	FactOnlineSales fo
--INNER JOIN
--	DimCustomer c
--ON 
--	fo.CustomerKey = c.CustomerKey
--	WHERE 
--	c.Gender IS NOT NULL
--GROUP BY
--	c.Gender
--ORDER BY 
--	SUM(fo.SalesQuantity) DESC


--SELECT TOP (100) * FROM FactExchangeRate

--SELECT TOP (100) * FROM DimCurrency

--SELECT 
--	AVG(ex.AverageRate) AS taxa_media,
--	c.CurrencyDescription AS moeda
--FROM 
--	FactExchangeRate ex
--INNER JOIN
--	DimCurrency c
--ON 
--	ex.CurrencyKey = c.CurrencyKey	
--GROUP BY
--	c.CurrencyDescription
--HAVING
--	AVG(ex.AverageRate) BETWEEN 10 AND 100

  

--SELECT 
--	SUM (sp.Amount) AS montante,
--	ds.ScenarioName AS cenario
--FROM 
--	FactStrategyPlan sp
--INNER JOIN 
--	DimScenario ds
--ON
--	sp.ScenarioKey = ds.ScenarioKey
--GROUP BY
--	ds.ScenarioName
--HAVING
--	ds.ScenarioName IN
--	('Actual', 'Budget')

--SELECT * FROM DimDate
--SELECT * FROM FactStrategyPlan

--SELECT 
--	SUM (sp.Amount) AS montante,
--	d.CalendarYear AS ano
--FROM 
--	FactStrategyPlan sp
--INNER JOIN 
--	DimDate d
--ON
--	sp.Datekey = d.Datekey
--GROUP BY
--	d.CalendarYear
--ORDER BY
--	SUM(sp.Amount)

--SELECT TOP 100 *
--FROM DimProduct

--SELECT TOP 100 * 
--FROM DimProductSubcategory

--SELECT
--	COUNT(*) AS total_produtos,
--	dp.BrandName AS marca,
--	ps.ProductSubcategoryName AS nome_subcategoria,
--	dp.ColorName AS cor
--FROM
--	DimProduct dp
--INNER JOIN
--	DimProductSubcategory ps
--ON 
--	dp.ProductSubcategoryKey = ps.ProductSubcategoryKey
--WHERE
--	dp.BrandName = 'Contoso' AND dp.ColorName = 'Silver'
--GROUP BY
--	ps.ProductSubcategoryName,
--	dp.BrandName,
--	dp.ColorName

--SELECT
--	COUNT(*) AS total_produtos,
--	ps.ProductSubcategoryName AS nome_subcategoria
--FROM
--	DimProduct dp
--INNER JOIN
--	DimProductSubcategory ps
--ON 
--	dp.ProductSubcategoryKey = ps.ProductSubcategoryKey
--WHERE
--	dp.BrandName = 'Contoso' AND dp.ColorName = 'Silver'
--GROUP BY
--	ps.ProductSubcategoryName


--SELECT
--	dp.BrandName AS marca,
--	COUNT(*) AS total_produtos,
--	ps.ProductSubcategoryName AS nome_subcategoria
--FROM
--	DimProduct dp
--INNER JOIN
--	DimProductSubcategory ps
--ON 
--	dp.ProductSubcategoryKey = ps.ProductSubcategoryKey
--GROUP BY
--	ps.ProductSubcategoryName,
--	dp.BrandName
--ORDER BY
--	dp.BrandName ASC