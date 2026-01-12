create database db_quitanda; -- inicia a database;
drop database quitanda; -- apaga a database
use db_quitanda; -- para iniciar o uso da db
create table tb_produtos( -- criar tabela tb_produtos
     id bigint auto_increment, 
		nome varchar(255) not null,
        quantidade int,
     datavalidade date,
        preco decimal(6,2) not null,
	primary key(id) -- a chave primária da tabela é o id
); -- dentro dos parênteses vão todas as categorias que existem na tabela, no caso as colunas com suas características
-- os comandos poderiam ser dados todos numa única linha, está detalhado apenas para melhor visualização    

select * from tb_produtos; -- consultando a tabela que foi criada acima

insert into tb_produtos(nome, quantidade, datavalidade, preco) values ("tomate",100, "2023-12-15", 8.00); -- criei um novo produto
select * from tb_produtos; -- consultei a tabela; posso repetir a cada vez que quiser ver as alterações
delete from tb_produtos where id = 2; -- delete apaga dados e drop apaga tabela ou estrutura
select * from tb_produtos;

-- inserindo mais produtos:
insert into tb_produtos(nome, quantidade, datavalidade, preco) values ("maçã",20, "2023-12-15", 5.00);
select * from tb_produtos;
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
values ("pêra",500, "2023-12-15", 2.99);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
values ("laranja",50, "2023-12-15", 10.00);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
values ("banana",200, "2023-12-15", 12.00);
INSERT INTO tb_produtos(nome, quantidade, datavalidade, preco) 
values ("uva",1200, "2023-12-15", 30.00);

select * from tb_produtos;
create table tb_categorias(
id BIGINT auto_increment primary key,
descricao VARCHAR(255) NOT NULL
);
INSERT INTO tb_categorias(descricao) VALUES ("Frutas");
INSERT INTO tb_categorias(descricao) VALUES ("Verduras");
INSERT INTO tb_categorias(descricao) VALUES ("Legumes");
INSERT INTO tb_categorias(descricao) VALUES ("Temperos");
INSERT INTO tb_categorias(descricao) VALUES ("Ovos");
INSERT INTO tb_categorias(descricao) VALUES ("Outros");
select * from tb_produtos;
select * from tb_categorias;

ALTER TABLE tb_produtos ADD categoriaid BIGINT;

ALTER TABLE tb_produtos ADD constraint fk_produtos_categorias foreign key (categoriaid) references tb_categorias(id);
select * from tb_produtos;
UPDATE tb_produtos SET categoriaid = 3 WHERE id = 1;
select * from tb_produtos;
select * from tb_produtos, tb_categoriaid

DELIMITER //
CREATE PROCEDURE VisualizarTabelas()
BEGIN
    SELECT * FROM tb_produtos;
    SELECT * FROM tb_categorias;
END //
DELIMITER ;





