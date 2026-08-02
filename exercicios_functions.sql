----EXERCICIOS FUNCTIONS
--USE ContosoRetailDW



--CREATE FUNCTION fn_TempoDeCasa (
--@data_inicial DATE,
--@data_final DATE = NULL)
--RETURNS INT
--AS
--BEGIN
--DECLARE @anos INT
--SET @data_final = ISNULL (@data_final, GETDATE ());

--	SET @anos = DATEDIFF (YEAR, @data_inicial, @data_final) -

--	(CASE
--		WHEN FORMAT (@data_final, 'MMdd') < FORMAT (@data_inicial, 'MMdd') 
--		THEN 1
--		ELSE 0

--	END)

--		RETURN @anos
--END

--SELECT TOP 10 * FROM DimEmployee

--CREATE FUNCTION fn_Bonificacao (
--@BaseRate DECIMAL (10, 2),
--@EndDate DATE
--)
--RETURNS DECIMAL (10, 2)
--AS
--BEGIN
--DECLARE @Bonus DECIMAL (10,2)
--SET @Bonus =
--		CASE 
--		WHEN @EndDate IS NULL
--		THEN 
--		(@BaseRate * 0.05)
--			ELSE 0
--		END
--	RETURN @Bonus

--END

--SELECT 
--	BaseRate,
--	EndDate,
--	[dbo].[fn_Bonificacao] (BaseRate, EndDate) AS Bonus
--FROM
--	DimEmployee

--CREATE OR ALTER FUNCTION fn_ClientesPorGenero (
--	@Genero VARCHAR (1)
--)
--RETURNS TABLE
--AS 
--RETURN (
--	SELECT 
--	*
--FROM
--	DimCustomer
--	WHERE Gender = @Genero
--)

--SELECT 
--*
--FROM
--	dbo.fn_ClientesPorGenero('M')

--SELECT 
--*
--FROM
--	dbo.fn_ClientesPorGenero('F')


--CREATE OR ALTER FUNCTION fn_ProdutosPorCor (
--@Marca VARCHAR (20)
--)
--RETURNS TABLE
--AS
--RETURN (
--	SELECT 
--		COUNT (*) AS total_produtos,
--		ColorName,
--		BrandName
--	FROM
--		DimProduct
--	WHERE
--		BrandName = @Marca
--	GROUP BY
--		ColorName,
--		BrandName
--)

--SELECT 
--	*
--FROM
--	dbo.fn_ProdutosPorCor ('A. Datum')