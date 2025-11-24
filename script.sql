CREATE DATABASE BDEcommerce
GO

USE BDEcommerce
GO

CREATE TABLE Pessoas
(
    IdPessoa    int             primary key  identity,
    Nome        varchar(700)    not null,
    Cpf         varchar(14)     not null     unique,
    Email       varchar(100)    not null     unique,
    Telefone    varchar(14)     not null,
    DataNasc    date                null,
    SenhaHash   nvarchar(255)   not null
);

CREATE TABLE Clientes
(
    IdCliente     int           not null     primary key,    
    
    foreign key (IdCliente) references Pessoas(IdPessoa) 
);

CREATE TABLE Administradores
(
    IdAdmin       int           not null     primary key,    
    
    foreign key (IdAdmin) references Pessoas(IdPessoa)
);

CREATE TABLE Categorias
(
    IdCategoria   int          not null    primary key  identity,
    NomeCategoria varchar(400) not null      
)


CREATE TABLE Produtos
(
    IdProduto   int            not null     primary key  identity,
    CategoriaId int            not null,
    NomeProduto varchar(200)   not null     unique,
    Descricao   varchar(400)   not null,
    Preco       decimal(7,2)   not null,     
    Estoque     int            not null     default 0,
    ImagemUrl   varchar(500)   not null,   
    Destaque    int            not null     check (Destaque in (0, 1)) default 0,         
    foreign key (CategoriaId)  references  Categorias(IdCategoria)  
)


CREATE TABLE Pedidos
(
    IdPedido     int            not null     primary key  identity,
    ClienteId    int            not null, 
    DataPedido   datetime       not null     default getdate(),
    ValorTotal   decimal(7,2)   not null,
    StatusPedido varchar(100)   not null     default 'Em andamento'
    check (StatusPedido in ('Aguardando pagamento', 'Em andamento', 'Concluído', 'Cancelado')),  
    foreign key  (ClienteId)    references  Clientes(IdCliente)    
)


CREATE TABLE Pagamentos
(
    IdPagamento     int             not null     primary key  identity,
    PedidoId        int             not null,
    ValorPago       decimal(7,2)    not null,
    DataPagamento   datetime        not null     default getdate(),
    TipoPagamento   varchar(50)     not null     check (TipoPagamento in ('Pix', 'Débito', 'Crédito', 'Dinheiro')),        
    foreign key     (PedidoId)      references Pedidos(IdPedido)   
)

CREATE TABLE Avaliacoes
(	
	ClienteId      int              not null,
    ProdutoId      int              not null,
    DataAvaliacao   datetime         not null    default getdate(),
    Comentario     varchar(500)         null,
    Nota           int              not null    check (Nota between 1 and 5),    
    primary key    (ClienteId, ProdutoId),
    foreign key    (ClienteId)      references Clientes(IdCliente),
    foreign key    (ProdutoId)      references Produtos(IdProduto)
)

CREATE TABLE ItensPedido
(	
	PedidoId       int              not null,
    ProdutoId      int              not null,
    Quantidade     int              not null,
    PrecoUnit      decimal(7,2)     not null,
    ValorItem      decimal(7,2)     not null,    
    primary key    (PedidoId, ProdutoId),
    foreign key    (PedidoId)       references Pedidos(IdPedido),
    foreign key    (ProdutoId)      references Produtos(IdProduto)
)


INSERT INTO Categorias (NomeCategoria) VALUES ('Chás e Infusões');
INSERT INTO Categorias (NomeCategoria) VALUES ('Temperos e Especiarias');
INSERT INTO Categorias (NomeCategoria) VALUES ('Suplementos Naturais');
INSERT INTO Categorias (NomeCategoria) VALUES ('Queijos e Laticínios');
INSERT INTO Categorias (NomeCategoria) VALUES ('Vinhos e Bebidas');
INSERT INTO Categorias (NomeCategoria) VALUES ('Grãos e Cereais');

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Chá de Camomila', 'Flores de camomila secas para infusão. Pacote 30g.', 14.50, 50, '/images/produtos/cha-de-camomila.jpg', 0, 1);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Chá Verde Tostado (Hojicha)', 'Chá verde japonês com baixo teor de cafeína. Pacote 50g.', 22.90, 30, '/images/produtos/cha-verde-tostado.jpg', 0, 1);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Cúrcuma Pura (Açafrão-da-terra)', 'Raiz de cúrcuma moída pura. Pacote 100g.', 9.80, 100, '/images/produtos/curcuma.jpg', 0, 2);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Páprica Defumada', 'Páprica doce defumada (Pimentón). Pacote 75g.', 18.00, 45, '/images/produtos/paprica-defumada.jpg', 1, 2);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Spirulina em Cápsulas', 'Suplemento de microalga Spirulina. 60 cápsulas de 500mg.', 49.90, 25, '/images/produtos/spirulina-capsulas.jpg', 0, 3);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Cloreto de Magnésio', 'Cloreto de Magnésio P.A. em pó. Embalagem 100g.', 15.00, 60, '/images/produtos/cloreto-magnesio.jpg', 0, 3);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Queijo Minas Artesanal', 'Queijo curado artesanal da região do Serro-MG. Peça aprox. 500g.', 38.00, 20, '/images/produtos/queijo-minas.jpg', 1, 4);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Vinho Tinto', 'Vinho tinto seco orgânico nacional. Garrafa 750ml.', 72.00, 15, '/images/produtos/vinho-tinto.jpg', 0, 5);

INSERT INTO Produtos (NomeProduto, Descricao, Preco, Estoque, ImagemUrl, Destaque, CategoriaId) 
VALUES ('Quinoa Real em Grãos', 'Grãos de Quinoa Real orgânica. Pacote 250g.', 19.90, 40, '/images/produtos/quinoa-graos.jpg', 1, 6);


--INSERIR ADMIN
DECLARE @NovoAdminId INT;

-- 1. INSERIR NA TABELA BASE: PESSOA
INSERT INTO Pessoas 
(Nome, Cpf, Email, Telefone, DataNasc, SenhaHash)
VALUES
('Admin', '99988877788', 'admin@admin.com', '11999998888', '1985-05-15', 'admin456');

-- CAPTURAR O ID GERADO PARA A PESSOA
SET @NovoAdminId = SCOPE_IDENTITY();

-- 2. INSERIR NA TABELA DE ESPECIALIZAÇÃO: ADMINISTRADOR
INSERT INTO Administradores (IdAdmin)
VALUES (@NovoAdminId); 

-- VERIFICAÇÃO (OPCIONAL)
SELECT 'Administrador Inserido com sucesso!' AS Status, @NovoAdminId AS IdPessoa_IdAdmin;


--INSERIR CLIENTES
-- 1º Cliente
DECLARE @NovoClienteId INT;

INSERT INTO Pessoas 
(Nome, Cpf, Email, Telefone, DataNasc, SenhaHash)
VALUES
('Lúcia Helena', '11122233355', 'lucia@cliente.com', '11987654321', '1950-10-25', 'senha123');

SET @NovoClienteId = SCOPE_IDENTITY();

INSERT INTO Clientes (IdCliente)
VALUES (@NovoClienteId);

SELECT 'Cliente Inserido com sucesso!' AS Status, @NovoClienteId AS IdPessoa_IdCliente;

--INSERIR CLIENTES
-- 2º Cliente
DECLARE @NovoClienteId INT;

INSERT INTO Pessoas 
(Nome, Cpf, Email, Telefone, DataNasc, SenhaHash)
VALUES
('Maria Vera', '11122233310', 'mvera@cliente.com', '11987654310', '1970-02-13', '123senha');

SET @NovoClienteId = SCOPE_IDENTITY();

INSERT INTO Clientes (IdCliente)
VALUES (@NovoClienteId);

SELECT 'Cliente Inserido com sucesso!' AS Status, @NovoClienteId AS IdPessoa_IdCliente;

-- INSERIR PEDIDOS
-- 1º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 29.40, 'Concluído');

DECLARE @Pedido1 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido1, 1, 2, 14.50, 29.00);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido1, 29.40, 'Pix');

-- 2º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 31.80, 'Concluído');

DECLARE @Pedido2 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido2, 3, 2, 9.80, 19.60),
       (@Pedido2, 4, 1, 18.00, 18.00);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido2, 31.80, 'Crédito');

-- 3º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 49.90, 'Em andamento');

DECLARE @Pedido3 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido3, 5, 1, 49.90, 49.90);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido3, 49.90, 'Débito');

-- 4º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 53.00, 'Concluído');

DECLARE @Pedido4 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido4, 6, 2, 15.00, 30.00),
       (@Pedido4, 7, 1, 38.00, 38.00);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido4, 53.00, 'Pix');

-- 5º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 72.00, 'Concluído');

DECLARE @Pedido5 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido5, 8, 1, 72.00, 72.00);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido5, 72.00, 'Crédito');

-- 6º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 39.80, 'Em andamento');

DECLARE @Pedido6 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido6, 9, 2, 19.90, 39.80);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido6, 39.80, 'Dinheiro');

-- 7º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 14.50, 'Aguardando pagamento');

DECLARE @Pedido7 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido7, 1, 1, 14.50, 14.50);

-- 8º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 40.80, 'Concluído');

DECLARE @Pedido8 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido8, 3, 1, 9.80, 9.80),
       (@Pedido8, 4, 1, 18.00, 18.00),
       (@Pedido8, 6, 1, 15.00, 15.00);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido8, 40.80, 'Pix');

-- 9º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (2, 38.00, 'Concluído');

DECLARE @Pedido9 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido9, 7, 1, 38.00, 38.00);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido9, 38.00, 'Débito');

-- 10º Pedido
INSERT INTO Pedidos (ClienteId, ValorTotal, StatusPedido)
VALUES (3, 31.80, 'Concluído');

DECLARE @Pedido10 INT = SCOPE_IDENTITY();

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade, PrecoUnit, ValorItem)
VALUES (@Pedido10, 3, 2, 9.80, 19.60),
       (@Pedido10, 4, 1, 18.00, 18.00);

INSERT INTO Pagamentos (PedidoId, ValorPago, TipoPagamento)
VALUES (@Pedido10, 31.80, 'Crédito');

-- INSERIR AVALIAÇÕES
-- 1ª Avaliação
INSERT INTO Avaliacoes (ClienteId, ProdutoId, Comentario, Nota)
VALUES (2, 3, 'Produto excelente!', 5);

-- 2ª Avaliação
INSERT INTO Avaliacoes (ClienteId, ProdutoId, Comentario, Nota)
VALUES (2, 4, 'Mais que demais!!!', 5);

-- 3ª Avaliação
INSERT INTO Avaliacoes (ClienteId, ProdutoId, Comentario, Nota)
VALUES (3, 3, 'Bom.', 3);

-- 4ª Avaliação
INSERT INTO Avaliacoes (ClienteId, ProdutoId, Comentario, Nota)
VALUES (3, 4, NULL, 4);

-- TRIGGER PARA REALIZAR A BAIXA DO ESTOQUE
CREATE TRIGGER tr_baixaEstoque
ON Pedidos
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE p
    SET p.Estoque = p.Estoque - ip.Quantidade
    FROM Produtos     p
    JOIN ItensPedido  ip ON ip.ProdutoId = p.IdProduto
    JOIN inserted     i  ON i.IdPedido   = ip.PedidoId
    JOIN deleted      d  ON d.IdPedido   = i.IdPedido
    WHERE i.StatusPedido = 'Concluído'
      AND d.StatusPedido <> 'Concluído';
END
GO

-- FUNÇÃO DO TIPO TABLE PARA O RELATÓRIO ESTOQUE X DEMANDA
CREATE FUNCTION EstoqueDemanda (@DiasRecentes INT)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.IdProduto,
        P.NomeProduto,
        C.NomeCategoria,
        P.Estoque AS EstoqueAtual,       
        
        ISNULL(SUM(CASE
            WHEN @DiasRecentes = 0 THEN 0
            WHEN PE.DataPedido >= DATEADD(day, -@DiasRecentes, GETDATE()) THEN IP.Quantidade
            ELSE 0
        END), 0) AS QuantidadeVendidaRecente        
        
    FROM Produtos AS P
    INNER JOIN Categorias AS C ON P.CategoriaId = C.IdCategoria
    LEFT JOIN ItensPedido AS IP ON P.IdProduto = IP.ProdutoId
    LEFT JOIN Pedidos AS PE ON IP.PedidoId = PE.IdPedido
    GROUP BY
        P.IdProduto, P.NomeProduto, C.NomeCategoria, P.Estoque
);

-- FUNÇÃO ESCALAR PARA CALCULAR A MÉDIA DE AVALIAÇÕES
CREATE FUNCTION mediaAvaliacaoProduto (@ProdutoId INT) 
RETURNS DECIMAL(3, 2) 
AS 
BEGIN 
    DECLARE @Media DECIMAL(3, 2);  
        
    SELECT @Media = ISNULL(AVG(CAST(Nota AS DECIMAL(3, 2))), 0.00) 
    FROM Avaliacoes 
    WHERE ProdutoId = @ProdutoId; 
  
    RETURN @Media; 
END 

-- VIEW PARA RELATÓRIO DOS PEDIDOS PARA SEPARAÇÃO
CREATE VIEW vw_RelatorioSeparacaoPedidos
AS
SELECT 
    pe.IdPedido,   
    FORMAT(pe.DataPedido, 'dd/MM/yyyy HH:mm') as DataVisual,    
    pe.DataPedido, 
    p.Nome AS Cliente,
    P.Cpf as CPF,
    prod.NomeProduto,
    ip.Quantidade,
    PE.ValorTotal AS ValorTotalPedido,
    pe.StatusPedido AS StatusPedido
FROM Pedidos pe
    JOIN Clientes c ON pe.ClienteId = c.IdCliente
    JOIN Pessoas p ON c.IdCliente = p.IdPessoa
    JOIN ItensPedido ip ON pe.IdPedido = ip.PedidoId
    JOIN Produtos prod ON ip.ProdutoId = prod.IdProduto
WHERE 
    pe.StatusPedido = 'Concluído';
GO

SELECT 
    IdPedido, 
    DataVisual, 
    Cliente,
    CPF,
    NomeProduto, 
    Quantidade, 
    ValorTotalPedido,
    StatusPedido 
FROM vw_RelatorioSeparacaoPedidos
ORDER BY DataPedido DESC;