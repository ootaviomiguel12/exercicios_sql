--EXERCICIOS LOOPS

--DECLARE @ValorInicial INT
--SET @ValorInicial = 0

--DECLARE @ValorFinal INT
--SET @ValorFinal = 100

--WHILE @ValorInicial < @ValorFinal
--	BEGIN
--	SET @ValorInicial += 1
--	PRINT ('O valor do contador é: ') + CONVERT (VARCHAR, @ValorInicial)
--END


--DECLARE @Ano INT
--SET @Ano = 1996

--DECLARE @totalContratacoes INT

--WHILE @Ano <= 2003
--BEGIN 
--	(SELECT @totalContratacoes = COUNT (*) FROM DimEmployee WHERE YEAR (HireDate) = @Ano)
--	PRINT CAST(@totalContratacoes AS VARCHAR) + ' contratações em ' + CAST (@Ano AS VARCHAR)
--SET @Ano = @Ano + 1
--END 

--CREATE TABLE Calendario (
--	data DATE
--)

--DECLARE @varDataInicial DATE
--SET @varDataInicial = '2021/01/01'

--DECLARE @varDataFinal DATE
--SET @varDataFinal = '2021/12/31'

--WHILE 
--	@varDataInicial <= @varDataFinal
--BEGIN
	
--	INSERT INTO Calendario (data)
--	VALUES (@varDataInicial)
	
--	SET @varDataInicial = DATEADD (DAY, 1, @varDataInicial) 
--	PRINT @varDataInicial 
--END

--SELECT * FROM Calendario