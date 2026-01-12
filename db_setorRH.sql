CREATE DATABASE db_setorRH;
CREATE TABLE tb_colaboradores(
matrícula BIGINT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(255) NOT NULL,
datanascimento DATE,
idade INT NOT NULL,
salario DECIMAL NOT NULL,
ativo BOOLEAN DEFAULT TRUE NOT NULL
);

INSERT INTO tb_colaboradores(nome, datanascimento, idade, salario, ativo) 
values ("Ana Carina Araújo","1993-03-08",32, 3.000, TRUE);

SELECT * FROM tb_colaboradores;
UPDATE tb_colaboradores
SET salario = 3000
WHERE matrícula = 1;

SELECT * FROM tb_colaboradores;

INSERT INTO tb_colaboradores(nome, datanascimento, idade, salario, ativo) 
values ("Mario Vinicius Medeiros","1990-08-04",35, 5500, TRUE);

INSERT INTO tb_colaboradores(nome, datanascimento, idade, salario, ativo) 
values ("José da Silva","1978-11-12",47, 15000, FALSE);

INSERT INTO tb_colaboradores(nome, datanascimento, idade, salario, ativo) 
values ("Marina Vieira","1984-07-18",41, 7856, FALSE);

SELECT * FROM tb_colaboradores;

INSERT INTO tb_colaboradores(nome, datanascimento, idade, salario, ativo) 
values ("Carolina de Arruda Meira","1989-11-24",36, 9460, TRUE);

SELECT * FROM tb_colaboradores;

ALTER TABLE tb_colaboradores ALTER COLUMN ativo DROP DEFAULT;

SELECT * FROM tb_colaboradores WHERE salario > 2000;
SELECT * FROM tb_colaboradores WHERE salario < 2000;

INSERT INTO tb_colaboradores(nome, datanascimento, idade, salario, ativo) 
values ("Josefa Maria do Nascimento","1980-10-16",45, 1795.00, TRUE);

SELECT * FROM tb_colaboradores WHERE salario < 2000;




