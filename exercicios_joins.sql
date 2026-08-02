--EXEMPLO LEFT, RIGHT E FULL JOIN

--INNER
--SELECT 
--ProductKey,
--ProductName,
--DimProduct.ProductSubcategoryKey,
--ProductSubcategoryName
--FROM
--DimProduct
--INNER JOIN DimProductSubcategory
--ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey

----LEFT
--SELECT 
--ProductKey,
--ProductName,
--DimProduct.ProductSubcategoryKey,
--ProductSubcategoryName
--FROM
--DimProduct
--LEFT JOIN DimProductSubcategory
--ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey

----RIGHT
--SELECT 
--ProductKey,
--ProductName,
--DimProduct.ProductSubcategoryKey,
--ProductSubcategoryName
--FROM
--DimProduct
--RIGHT JOIN DimProductSubcategory
--ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey

--MULTIPLOS JOINS
--SELECT 
--ProductKey,
--ProductName,
--DimProduct.ProductSubcategoryKey,
--ProductSubcategoryName
--FROM
--DimProduct
--INNER JOIN DimProductSubcategory
--ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey
--INNER JOIN DimProductCategory
--ON DimProductSubcategory.ProductCategoryKey = DimProductCategory.ProductCategoryKey

--UNION
--soma todas as linhas da tabela
--remove linhas duplicadas
--SELECT * FROM DimCustomer
--WHERE Gender = 'F'
--UNION
--SELECT * FROM DimCustomer
--WHERE Gender = 'M'

--SELECT 
--ProductKey,
--ProductName,
--DimProduct.ProductSubcategoryKey,
--ProductSubcategoryName
--FROM
--DimProduct
--INNER JOIN DimProductSubcategory
--ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey

--SELECT * FROM DimProductCategory
--SELECT * FROM DimProductSubcategory

--SELECT
--	sub.ETLLoadID AS id_carregamento,
--	sub.ProductSubcategoryName AS nome_subproduto,
--	sub.ProductSubcategoryDescription AS descricao_subproduto,
--	cat.ProductCategoryName AS nome_produto,
--	cat.ProductCategoryDescription AS descricao_produto
--FROM 
--	DimProductSubcategory sub
--LEFT JOIN 
--	DimProductCategory cat
--ON sub.ETLLoadID = cat.ETLLoadID

--SELECT * FROM DimProduct
--SELECT * FROM DimProductCategory

--SELECT
--loja.StoreKey AS id_loja,
--loja.StoreName AS nome_loja,
--loja.EmployeeCount AS quantidade_funcionario,
--geo.GeographyKey AS id_geografico,
--geo.ContinentName AS continente,
--geo.RegionCountryName AS pais
--FROM DimStore loja
--LEFT JOIN DimGeography geo
--ON loja.GeographyKey = geo.GeographyKey

--SELECT
--	prod.ProductKey AS id_produto,
--	prod.ProductName AS nome_produto,
--	prod.BrandName AS marca,
--	cat.ProductCategoryName AS nome_categoria,
--	cat.ProductCategoryDescription AS descricao
--FROM 
--	DimProduct prod
--LEFT JOIN 
--	DimProductCategory cat
--ON 
--	prod.ProductKey = cat.ProductCategoryKey

--SELECT TOP (100) * FROM FactStrategyPlan
--SELECT * FROM DimScenario

--SELECT 
--	f.StrategyPlanKey AS id_estrategia,
--	f.Datekey AS id_data,
--	f.Amount AS montante,
--	a.AccountKey AS id_conta,
--	a.AccountName AS nome_conta
--FROM 
--	FactStrategyPlan f
--INNER JOIN 
--	DimAccount a
--ON 
--f.AccountKey = a.AccountKey

--SELECT 
--	f.StrategyPlanKey AS id_estrategia,
--	f.Datekey AS id_data,
--	f.Amount AS montante,
--	s.ScenarioName AS nome_cenario,
--	s.ScenarioKey AS id_cenario
--FROM 
--	FactStrategyPlan f
--INNER JOIN 
--	DimScenario s
--ON 
--f.ScenarioKey = s.ScenarioKey

--SELECT * FROM DimProduct

--SELECT 
--DISTINCT (s.ProductSubcategoryName) AS nome_subproduto,
--p.ProductSubcategoryKey AS id_subcategoria,
--p.Status AS exemplar
--FROM DimProduct p
--INNER JOIN 
--DimProductSubcategory s
--ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
--WHERE p.Status IS NULL

--SELECT
--DISTINCT (c.ChannelName),
--p.BrandName
--FROM  DimProduct p
--CROSS JOIN DimChannel c
--WHERE P.BrandName IN ('Contoso', 'Fabrikam', 'Litware')
--ORDER BY p.BrandName ASC, c.ChannelName

--SELECT * FROM DimProduct
--select * from DimChannel

--select * from factsales

--SELECT
--	f.OnlineSalesKey AS id_venda,
--	f.DateKey AS id_data,
--	f.SalesAmount AS total_vendido,
--	p.PromotionName AS nome_promocao
--FROM 
--	FactOnlineSales f
--INNER JOIN 
--	DimPromotion p 
--ON 
--	f.PromotionKey = p.PromotionKey
--WHERE 
--	PromotionName <> 'No Discount'
--ORDER BY 
--	DateKey ASC

--SELECT * FROM FactSales

--SELECT 
--		f.SalesKey AS id_venda,
--		c.ChannelName AS nome_canal,
--		s.StoreName AS nome_loja,
--		p.ProductName AS nome_produto,
--		f.SalesAmount AS total_vendas
--FROM 
--		FactSales f
--INNER JOIN 
--		DimChannel c
--		ON f.channelKey = c.ChannelKey
--INNER JOIN
--		DimStore s
--ON 
--		f.StoreKey = s.StoreKey
--INNER JOIN 
--		DimProduct p
--ON 
--		f.ProductKey = p.ProductKey
--ORDER BY 
--		f.SalesAmount DESC