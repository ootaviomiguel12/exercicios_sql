--EXERCICIOS SUBQUERIES


--SELECT
--	*
--FROM 
--	DimStore
--WHERE (
--SELECT 
--	SalesQuantity
--FROM
--	FactSales
--WHERE 
--	StoreName = 'Contoso Orlando Store'
--	AND
--	DimStore.StoreKey = FactSales.StoreKey
--) 

--SELECT
--	ProductKey,
--	ProductName,
--	UnitPrice,
--	(SELECT 
--	UnitPrice
--	FROM DimProduct
--	WHERE ProductKey = 1893) AS preco_produto_1893
--FROM DimProduct
--WHERE UnitPrice > 
--(SELECT 
--	UnitPrice
--FROM 
--	DimProduct
--WHERE ProductKey = 1893)
--ORDER BY UnitPrice DESC

--SELECT
--	DepartmentName
--FROM
--	DimEmployee
--WHERE
--	FirstName = 'Miguel'
--	AND
--	LastName = 'Severino'

--SELECT
--	EmployeeKey,
--	FirstName,
--	LastName,
--	DepartmentName
--	--todos_por_1
--FROM (SELECT * FROM DimEmployee WHERE DepartmentName = 'Production') AS todos_por_1

--SELECT 
--	CustomerKey,
--	FirstName,
--	LastName,
--	EmailAddress,
--	YearlyIncome
--FROM
--	DimCustomer
--WHERE YearlyIncome >
--(SELECT
--	AVG(YearlyIncome)
--FROM
--	DimCustomer
--WHERE CustomerType = 'Person')
--AND CustomerType = 'Person'
--ORDER BY YearlyIncome DESC

--SELECT TOP 100 * FROM factsales
--SELECT TOP 100 * FROM DimProduct
--SELECT TOP 100 * FROM DimCustomer
--SELECT TOP 100 * FROM DimPromotion

--SELECT
--	CustomerKey,
--	FirstName,
--	LastName,
--	EmailAddress
--FROM
--	DimCustomer
--WHERE CustomerKey IN
--(SELECT 
--	DISTINCT
--	CustomerKey
--FROM
--	FactOnlineSales
--WHERE 
--	PromotionKey IN (
--	SELECT 
--		PromotionKey
--	FROM 
--		DimPromotion
--	WHERE 
--		PromotionName = 'Asian Holiday Promotion'
--	)
--)
	
--VOLTE
--SELECT * FROM DimStore
--SELECT * FROM DimCustomer
--SELECT * FROM FactOnlineSales

--SELECT
--	c.CustomerKey,
--	c.CompanyName,
--	COUNT (*) AS total_comprado
--FROM
--	DimCustomer c
--INNER JOIN
--	FactOnlineSales f
--ON
--	c.CustomerKey = f.CustomerKey
--GROUP BY 
--	c.CustomerKey,
--	c.CompanyName
--HAVING 
--	COUNT (*) > 3000


--WITH cte_produto AS (
--SELECT 
--	ProductKey,
--	ProductName,
--	BrandName,
--	UnitPrice,
--	(SELECT AVG (UnitPrice) FROM DimProduct) AS media_preco
--FROM
--	DimProduct
--GROUP BY
--	ProductKey,
--	ProductName,
--	BrandName,
--	UnitPrice
--)

--SELECT * FROM cte_produto

--WITH cte_total AS (
--SELECT
--	BrandName,
--	COUNT (ProductKey) AS total_produtos
--FROM 
--	DimProduct
--GROUP BY 
--	BrandName
--)
--SELECT 
--MAX (total_produtos) AS maior_qtd,
--MIN (total_produtos) AS menor_qtd,
--AVG (total_produtos) AS qtd_media
--FROM cte_total



--WITH CTE_QtdProdutosPorMarca AS (
--SELECT
--	BrandName,
--	COUNT (ProductKey) AS total_produtos
--FROM 
--	DimProduct
--GROUP BY
--	BrandName
--)
--SELECT MAX (total_produtos) AS valor_maximo FROM CTE_QtdProdutosPorMarca

--WITH CTE_ProdutosAdventureWorks AS (
--SELECT 
--	ProductKey,
--	ProductName,
--	ProductSubcategoryKey,
--	BrandName,
--	UnitPrice
--FROM 
--	DimProduct
--WHERE 
--	BrandName =	'Adventure Works'
--),


--CTE_CategoriaTelevisionsERadio AS (
--SELECT 
--	ProductSubcategoryKey,
--	ProductSubcategoryName
--FROM
--	DimProductSubcategory
--WHERE 
--	ProductSubcategoryName IN ('Televisions', 'Monitors')
--)


--SELECT 
--	*
--FROM
--	CTE_CategoriaTelevisionsERadio
--LEFT JOIN
--	CTE_ProdutosAdventureWorks
--ON
--	CTE_CategoriaTelevisionsERadio.ProductSubcategoryKey = CTE_ProdutosAdventureWorks.ProductSubcategoryKey