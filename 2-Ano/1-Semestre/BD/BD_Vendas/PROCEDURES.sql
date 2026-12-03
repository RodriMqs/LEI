CREATE OR ALTER PROCEDURE vendas.usp_ListarClientes
    @cidade NVARCHAR (60) = NULL,
    @SoAtivos BIT = 1
AS
BEGIN 
    SET NOCOUNT ON;
    SELECT Nome, NIF, Cidade, LimiteCredito
    FROM vendas.Clientes
    WHERE (@Cidade IS NULL OR Cidade = @Cidade)
        AND Ativo = @SoAtivos
    ORDER BY Nome;
END;
GO
EXEC vendas.usp_ListarClientes;
EXEC vendas.usp_ListarClientes @Cidade = N'Covilhã';
*/


CREATE OR ALTER PROCEDURE vendas.usp_RegistarEncomenda2
    @ClienteID INT,
    @ProdutoID INT,
    @Quantidade INT,
    @EncomendaID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        INSERT INTO vendas.Encomendas (ClienteID, DataEncomenda, Estado)
        VALUES (@ClienteID, CAST(SYSDATETIME() AS DATE), N'Aberta');

        SET @EncomendaID = SCOPE_IDENTITY();

        INSERT INTO vendas.LinhasEncomenda (EncomendaID, ProdutoID, Quantidade)
        VALUES (@EncomendaID, @ProdutoID, @Quantidade);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH 
        IF @@TRANCOUNT > 0 
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO


DECLARE @NovaEncomendaID INT;
EXEC vendas.usp_RegistarEncomenda2
    @ClienteID = 1,
    @ProdutoID = 2,
    @Quantidade = 1,
    @EncomendaID = @NovaEncomendaID OUTPUT;
GO

DECLARE @NovaEncomendaID2 INT; --dar erro
EXEC vendas.usp_RegistarEncomenda2
    @ClienteID = 1,
    @ProdutoID = 2,
    @Quantidade = -1,
    @EncomendaID = @NovaEncomendaID2 OUTPUT;
GO

SELECT * FROM vendas.Encomendas;
SELECT * FROM vendas.LinhasEncomenda;