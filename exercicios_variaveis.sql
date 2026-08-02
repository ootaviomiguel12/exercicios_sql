--EXERCICIOS DE FIXAÇÃO VARIÁVEIS
--DECLARE @valor1 FLOAT  = 10
--DECLARE @valor2 FLOAT = 5
--DECLARE @valor3 FLOAT = 34
--DECLARE @valor4 FLOAT = 7

--DECLARE @soma FLOAT
--SET @soma = @valor1 + @valor2
--SELECT @soma AS soma

--DECLARE @subtracao FLOAT
--SET @subtracao = @valor3 - @valor4
--SELECT @subtracao AS subtracao

--DECLARE @multiplicacao FLOAT
--SET @multiplicacao = @valor1 * @valor4
--SELECT @multiplicacao AS multiplicacao

--DECLARE @divisao FLOAT
--SET @divisao = @valor3 / @valor4
--SELECT ROUND (@divisao, 2) AS divisao

--DECLARE @produto VARCHAR (20)
--SET @produto = 'Celular'

--DECLARE @quantidade INT
--SET @quantidade = 12

--DECLARE @preco FLOAT
--SET @preco = 9.99

--DECLARE @faturamento FLOAT
--SET @faturamento = @quantidade * @preco

--SELECT 
--	@produto AS produto,
--	@quantidade AS quantidade,
--	@preco AS preco,
--	@faturamento AS faturamento

--DECLARE @nome VARCHAR (20)
--SET @nome = 'André'

--DECLARE @data_nascimento DATETIME
--SET @data_nascimento = '10/02/1998'

--DECLARE @num_pets INT
--SET @num_pets = 2

--PRINT 'Meu nome é ' + @nome + ', nasci em ' + FORMAT(@data_nascimento, 'dd/MM/yyyy') + ' e tenho ' + CAST (@num_pets AS VARCHAR (10)) + ' pets'

--SELECT * FROM DimStore

--DECLARE @lojas_fechadas VARCHAR (100)
--SET @lojas_fechadas = ''

--SELECT
--@lojas_fechadas = CHAR (10) + @lojas_fechadas + StoreName + CHAR (10)
--FROM DimStore
--WHERE YEAR (CloseDate) = 2008

--PRINT 'As lojas fechadas no ano de 2008 foram: ' + LEFT(@lojas_fechadas, DATALENGTH (@lojas_fechadas) -1) 

SELECT TOP 100 * FROM DimProduct

SELECT TOP 100 * FROM DimProductSubcategory

DECLARE @varLamps VARCHAR (100)
SET @varLamps = 'Lamps'

SELECT		
	p.ProductName,
	ps.ProductSubcategoryKey
FROM
DimProduct p
INNER JOIN 
	DimProductSubcategory ps
ON 
	p.ProductSubcategoryKey = ps.ProductSubcategoryKey
WHERE 
	ps.ProductSubcategoryName = @varLamps

--SELECT 
--p.ProductName,
--ps.ProductSubcategoryKey
--FROM
--DimProduct p
--INNER JOIN DimProductSubcategory ps
--ON p.ProductSubcategoryKey = ps.ProductSubcategoryKey
--WHERE ps.ProductSubcategoryKey = 46