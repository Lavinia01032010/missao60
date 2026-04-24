CREATE TABLE cliente (
    cpf VARCHAR(11),
    nome VARCHAR(60),
    rg VARCHAR(7),
    fk_codigo_endereco VARCHAR (60),
    data_nascimento DATE,
    PRIMARY KEY (fk_codigo_endereco),
    FOREIGN KEY (fk_codigo_endereco) REFERENCES endereco (codigo_endereco)
    
    );
    
CREATE TABLE endereco (
	cep INT,
	rua VARCHAR(60),
    numero VARCHAR (10),
    cidade VARCHAR (40),
	bairro VARCHAR (20),
	codigo_endereco VARCHAR (100) PRIMARY KEY,
	estado VARCHAR (20)
);

CREATE TABLE produto (
    codigo VARCHAR (15),
    nome_produto VARCHAR (20),
    descricao TEXT,
    quantidade INT (20),
    preco_unitario DECIMAL (5, 2)
    );
    
     CREATE TABLE compra (
     fk_cpf_cliente VARCHAR (11),
     fk_codigo_produto VARCHAR (15),
     data_hora_compra DATETIME,
     valor_total_compra DECIMAL (4, 2),
     PRIMARY KEY (fk_cpf_cliente, fk_codigo_produto),
     FOREIGN KEY (fk_cpf_cliente) REFERENCES cliente (cpf),
     FOREIGN KEY (fk_codigo_produto) REFERENCES produto (codigo)
     );
     
     INSERT INTO cliente (cpf, nome, rg, fk_codigo_endereco, data_nascimento)
     VALUES
('12345678901', 'Ana Silva', 'MG12345678', 1, '1990-05-15'),
('23456789012', 'Bruno Oliveira', 'SP23456789', 2, '1985-10-22'),
('34567890123', 'Carla Souza', 'RJ34567890', 3, '1992-01-30'),
('45678901234', 'Diego Santos', 'BA45678901', 4, '1988-07-12'),
('56789012345', 'Elena Martins', 'PR56789012', 5, '1995-03-08'),
('67890123456', 'Fabio Pereira', 'SC67890123', 6, '1982-11-25'),
('78901234567', 'Giovanna Lima', 'RS78901234', 7, '1998-09-14'),
('89012345678', 'Henrique Rocha', 'GO89012345', 8, '1979-04-02'),
('90123456789', 'Isabela Costa', 'CE90123456', 9, '1993-12-20'),
('01234567890', 'João Vitor', 'PE01234567', 10, '2000-06-18');

 INSERT INTO produto (codigo, nome_produto, descricao, quantidade, preco_unitario) 
 VALUES
('PROD001', 'Arroz Tio João', 'Arroz pacote 5kg', 100, 25.90),
('PROD002', 'Feijão Camil', 'Feijão 1kg', 150, 8.50),
('PROD003', 'Óleo Lisa', 'Óleo de soja 900ml', 80, 7.20),
('PROD004', 'Macarrão Adria', 'Macarrão espaguete 500g', 200, 4.30),
('PROD005', 'Açúcar União', 'Açúcar refinado 1kg', 120, 3.90),
('PROD006', 'Café Pilão', 'Café Três Corações 500g', 60, 18.50),
('PROD007', 'Leite Ninho', 'Leite integral 1L', 300, 5.40),
('PROD008', 'Detergente Ypê', 'Detergente neutro 500ml', 180, 2.10),
('PROD009', 'Sabão OMO', 'Sabão em pó 1kg', 90, 12.90),
('PROD010', 'Papel Neve', 'Papel higiênico 12un', 50, 15.80),
('PROD011', 'Biscoito Oreo', 'Biscoito recheado chocolate 90g', 250, 3.50),
('PROD012', 'Suco Aurora', 'Suco de uva integral 1L', 45, 10.90),
('PROD013', 'Manteiga Aviação', 'Manteiga com sal 200g', 70, 9.80),
('PROD014', 'Pão Wickbold', 'Pão de forma integral 400g', 40, 6.50),
('PROD015', 'Shampoo Dove', 'Shampoo reconstrução 400ml', 35, 14.20),
('PROD016', 'Condic. Dove', 'Condicionador reconstrução 400ml', 30, 16.50),
('PROD017', 'Sabonete Lux', 'Sabonete em barra', 400, 1.95),
('PROD018', 'Creme Colgate', 'Creme dental 90g', 110, 4.15),
('PROD019', 'Toddy 400g', 'Achocolatado em pó 400g', 85, 8.90),
('PROD020', 'Farinha Dona B', 'Farinha de trigo premium 1kg', 95, 5.60);
