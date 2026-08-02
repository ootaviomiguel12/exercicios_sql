--Exercícios View
--CREATE VIEW vwProdutos AS
--SELECT 
--	Productname,
--	ColorName,
--	UnitPrice,
--	UnitCost
--FROM 
--	DimProduct

--CREATE VIEW vwFuncionarios AS
--SELECT
--	FirstName,
--	BirthDate,
--	DepartmentName
--FROM
--	DimEmployee

--CREATE VIEW vwLojas AS
--SELECT
--	StoreKey AS id_loja,
--	StoreName AS nome_loja,
--	OpenDate AS data_abertura
--FROM
--	DimStore

--SELECT TOP 10 * FROM DimCustomer

--CREATE VIEW vwClientes AS
--SELECT
--	CONCAT (FirstName, ' ', LastName) AS nome_completo,
--	EmailAddress AS email,
--	REPLACE(REPLACE (Gender, 'F', 'Feminino'), 'M', 'Masculino') AS genero,
--	FORMAT (YearlyIncome, 'C') AS salario_anual
--FROM
--	DimCustomer

--SELECT * FROM vwClientes
--DROP VIEW vwLojasAtivas
--CREATE VIEW vwLojasAtivas AS
--SELECT *
--FROM 
--	DimStore
--WHERE
--	CloseDate IS NULL

--CREATE VIEW vwFuncionariosMkt AS
--SELECT 
--	FirstName AS primeiro_nome,
--	EmailAddress AS email,
--	DepartmentName AS departamento
--FROM
--	DimEmployee
--WHERE
--	DepartmentName = 'Marketing'

--DROP VIEW vwContosoLitwareSilver
--CREATE VIEW vwContosoLitwareSilver AS
--SELECT * 
--FROM
--	DimProduct
--WHERE
--	BrandName = 'Contoso' AND BrandName = 'Litware'
--GROUP BY 
--	ColorName
--HAVING 
--	ColorName = 'Silver'

--CREATE VIEW vwTotalVendidoProdutos AS
--SELECT
--	f.SalesQuantity AS total_vendido,
--	d.ProductName as nome_produto
--FROM 
--	DimProduct d
--INNER JOIN
--	FactSales f
--ON
--	d.ProductKey = f.ProductKey
--GROUP BY
--	d.ProductName,
--	F.SalesQuantity

--ALTER VIEW vwProdutos AS
--SELECT 
--	Productname,
--	ColorName,
--	UnitPrice,
--	UnitCost,
--	BrandName
--FROM 
--	DimProduct

--ALTER VIEW vwFuncionarios AS
--SELECT
--	FirstName,
--	BirthDate,
--	DepartmentName,
--	Gender
--FROM
--	DimEmployee
--WHERE 
--	Gender = 'F'

--ALTER VIEW vwLojas AS
--SELECT
--	StoreKey AS id_loja,
--	StoreName AS nome_loja,
--	OpenDate AS data_abertura,
--	Status
--FROM
--	DimStore
--WHERE
--	Status = 'On'

--CREATE VIEW vw_6a AS
--SELECT
--COUNT (ProductKey) AS id_produto,
--BrandName AS marca
--FROM
--DimProduct
--GROUP BY
--BrandName

--SELECT * FROM DimProduct

--ALTER VIEW vw_6a AS
--SELECT
--COUNT (ProductKey) AS total_produtos,
--SUM(Weight) AS peso,
--BrandName AS marca
--FROM
--DimProduct
--GROUP BY
--BrandName

--DROP VIEW vw_6a