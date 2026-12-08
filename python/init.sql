CREATE TABLE ANIMAL(
id_animal INT PRIMARY KEY NOT NULL,
nome VARCHAR(100) NOT NULL,
especie VARCHAR(100),
sexo VARCHAR(20),
porte VARCHAR(100),
idade VARCHAR(10),
data_entrada DATE NOT NULL,
chipagem VARCHAR(100) UNIQUE,
situacao VARCHAR(30) NOT NULL
CHECK (situacao IN (
    'disponivel',
    'em tratamento',
    'adotado',
    'lar temporario'))
);

CREATE TABLE PESSOA(
cpf CHAR(11) PRIMARY KEY NOT NULL,
nome_inicio VARCHAR(100),
nome_meio VARCHAR(100),
nome_final VARCHAR(100),
data_nascimento DATE NOT NULL,
rua VARCHAR(100),
bairro VARCHAR(100),
logradouro INT
);

CREATE TABLE ADOTANTE(
cpf CHAR(11) PRIMARY KEY REFERENCES PESSOA(cpf),
tipo_moradia VARCHAR(100)
);

CREATE TABLE VOLUNTARIO(
cpf CHAR(11) PRIMARY KEY REFERENCES PESSOA(cpf),
capacidade_max INT
);

CREATE TABLE LAR_TEMPORARIO(
id_hospedagem INT PRIMARY KEY NOT NULL,
cpf_voluntario CHAR(11) REFERENCES VOLUNTARIO(cpf),
id_animal INT REFERENCES ANIMAL(id_animal),
data_inicio DATE,
data_final DATE
);

CREATE TABLE ADOCAO(
id_adocao INT PRIMARY KEY,
id_animal INT REFERENCES ANIMAL(id_animal),
cpf_adotante CHAR(11) REFERENCES ADOTANTE(cpf),
data_adocao DATE
);

CREATE TABLE VETERINARIO(
cpf CHAR(11) PRIMARY KEY REFERENCES PESSOA(cpf),
nome VARCHAR(100)
);

CREATE TABLE ATENDIMENTO(
id_atendimento INT PRIMARY KEY,
id_animal INT REFERENCES ANIMAL(id_animal),
cpf_veterinario CHAR(11) REFERENCES VETERINARIO(cpf),
descricao TEXT NOT NULL,
data_atendimento DATE
);

CREATE TABLE DESPESA (
id_despesa INT PRIMARY KEY,
id_animal INT REFERENCES ANIMAL(id_animal),
data_despesa DATE NOT NULL,
categoria VARCHAR(80) NOT NULL,
descricao TEXT NOT NULL,
valor NUMERIC(10, 2) NOT NULL,
numero_comprovante VARCHAR(100),
CHECK (valor > 0)
);

CREATE TABLE OCORRENCIA (
id_ocorrencia INT PRIMARY KEY,
id_animal INT NOT NULL REFERENCES ANIMAL(id_animal),
data_ocorrencia DATE NOT NULL,
tipo VARCHAR(80) NOT NULL,
descricao TEXT NOT NULL,
situacao_acompanhamento VARCHAR(30) NOT NULL,
CHECK (situacao_acompanhamento IN (
    'pendente',
    'em andamento',
    'concluida'))
);

INSERT INTO ANIMAL (id_animal, nome, especie, sexo, porte, idade, data_entrada, chipagem, situacao)
VALUES
    (1, 'Judite',    'Cachorro', 'F', 'Medio',   '2 meses', '2026-10-02', NULL,  'disponivel'),
    (2, 'Bob Gudes', 'Cachorro', 'M', 'Medio',   '1 ano',   '2026-07-27', '001', 'lar temporario'),
    (3, 'Mel',       'Cachorro', 'F', 'Pequeno', '3 anos',  '2026-05-10', '002', 'adotado'),
    (4, 'Thor',      'Cachorro', 'M', 'Grande',  '5 anos',  '2026-09-18', '003', 'em tratamento'),
    (5, 'Luna',      'Gato',     'F', 'Pequeno', '8 meses', '2026-06-03', '005', 'adotado');

INSERT INTO PESSOA (cpf, nome_inicio, nome_meio, nome_final, data_nascimento, rua, bairro, logradouro)
VALUES
    ('11111111111', 'Ana',      'Maria',   'Souza',   '1990-04-12', 'Rua das Flores',     'Centro',       120),
    ('22222222222', 'Carlos',   'Eduardo', 'Lima',    '1985-09-30', 'Av. Brasil',         'Campo Velho',  455),
    ('33333333333', 'Fernanda', 'Costa',   'Silva',   '1992-01-25', 'Rua do Sol',         'Planalto',      78),
    ('44444444444', 'João',     'Pedro',   'Alves',   '1988-11-07', 'Rua São José',       'Alto São João', 310),
    ('55555555555', 'Mariana',  'Lopes',   'Rocha',   '1995-06-18', 'Rua Boa Vista',      'Centro',        52),
    ('66666666666', 'Ricardo',  'Nunes',   'Barbosa', '1980-03-02', 'Av. Dom Lino',       'Jardim',       901),
    ('77777777777', 'Paula',    'Gomes',   'Teixeira','1991-12-14', 'Rua Santos Dumont',  'Combate',      230);

INSERT INTO ADOTANTE (cpf, tipo_moradia)
VALUES
    ('11111111111', 'Apartamento'),
    ('44444444444', 'Casa com quintal'),
    ('55555555555', 'Casa sem quintal');

INSERT INTO VOLUNTARIO (cpf, capacidade_max)
VALUES
    ('22222222222', 2),
    ('55555555555', 1),
    ('11111111111', 3);

INSERT INTO VETERINARIO (cpf)
VALUES
    ('33333333333'),
    ('66666666666'),
    ('77777777777');

INSERT INTO LAR_TEMPORARIO (id_hospedagem, cpf_voluntario, id_animal, data_inicio, data_final)
VALUES
    (1, '22222222222', 2, '2026-07-28', NULL),
    (2, '55555555555', 4, '2026-09-20', '2026-10-15'),
    (3, '11111111111', 3, '2026-05-12', '2026-06-30');

INSERT INTO ADOCAO (id_adocao, id_animal, cpf_adotante, data_adocao)
VALUES
    (1, 3, '44444444444', '2026-07-01'),
    (2, 5, '11111111111', '2026-08-15');

INSERT INTO ATENDIMENTO (id_atendimento, id_animal, cpf_veterinario, descricao, data_atendimento)
VALUES
    (1, 1, '33333333333', 'Primeira vacina V8',                 '2026-10-10'),
    (2, 2, '66666666666', 'Vermifugação e check-up geral',      '2026-08-01'),
    (3, 4, '33333333333', 'Tratamento de ferida na pata',       '2026-09-19'),
    (4, 4, '77777777777', 'Retorno e troca de curativo',        '2026-09-26');

INSERT INTO DESPESA (id_despesa, id_animal, data_despesa, categoria, descricao, valor, numero_comprovante)
VALUES
    (1, 1, '2026-10-10', 'Vacina',       'Vacina V8 - dose 1',                85.00,  'NF-1001'),
    (2, 2, '2026-08-01', 'Veterinário',  'Consulta e vermífugo',              120.00, 'NF-1002'),
    (3, 4, '2026-09-19', 'Medicamento',  'Antibiótico e pomada cicatrizante', 64.90,  'NF-1003'),
    (4, 3, '2026-05-11', 'Alimentação',  'Saco de ração 10kg',                110.50, NULL);

INSERT INTO OCORRENCIA (id_ocorrencia, id_animal, data_ocorrencia, tipo, descricao, situacao_acompanhamento)
VALUES
    (1, 4, '2026-09-18', 'Resgate',       'Animal encontrado ferido na rua',        'concluida'),
    (2, 2, '2026-08-10', 'Saúde',         'Episódio de diarreia no lar temporário', 'em andamento'),
    (3, 1, '2026-10-12', 'Comportamento', 'Filhote com dificuldade de adaptação',   'pendente');

INSERT INTO ANIMAL (id_animal, nome, especie, sexo, porte, idade, data_entrada, chipagem, situacao)
VALUES (6, 'Pipoca', 'Gato', 'M', 'Pequeno', '1 ano', '2026-12-01', '006', 'disponivel');

INSERT INTO PESSOA (cpf, nome_inicio, nome_meio, nome_final, data_nascimento, rua, bairro, logradouro)
VALUES ('88888888888', 'Lucas', 'Ferreira', 'Melo', '1998-02-20', 'Rua Nova', 'Centro', 15);

INSERT INTO ADOTANTE (cpf, tipo_moradia)
VALUES ('88888888888', 'Casa com quintal');

INSERT INTO DESPESA (id_despesa, id_animal, data_despesa, categoria, descricao, valor, numero_comprovante)
VALUES (5, 6, '2026-12-02', 'Vacina', 'Vacina felina V4 - dose 1', 95.00, 'NF-1005');

SELECT * FROM ANIMAL;
SELECT * FROM PESSOA;
SELECT * FROM ADOTANTE;
SELECT * FROM VOLUNTARIO;
SELECT * FROM VETERINARIO;
SELECT * FROM LAR_TEMPORARIO;
SELECT * FROM ADOCAO;
SELECT * FROM ATENDIMENTO;
SELECT * FROM DESPESA;
SELECT * FROM OCORRENCIA;

SELECT nome, especie, situacao FROM ANIMAL;
SELECT * FROM ANIMAL WHERE situacao = 'disponivel';
SELECT * FROM ANIMAL WHERE especie = 'Cachorro' AND porte = 'Medio';
SELECT nome, idade FROM ANIMAL ORDER BY nome;
SELECT COUNT(*) FROM ANIMAL;
SELECT SUM(valor) FROM DESPESA;
SELECT situacao, COUNT(*) FROM ANIMAL GROUP BY situacao;

SELECT ANIMAL.nome, DESPESA.descricao, DESPESA.valor
FROM DESPESA
JOIN ANIMAL ON ANIMAL.id_animal = DESPESA.id_animal;

UPDATE ANIMAL
SET situacao = 'disponivel'
WHERE id_animal = 4;

UPDATE PESSOA
SET rua = 'Rua Nova Esperança', logradouro = 200
WHERE cpf = '22222222222';

UPDATE LAR_TEMPORARIO
SET data_final = '2026-12-08'
WHERE id_hospedagem = 1;

UPDATE OCORRENCIA
SET situacao_acompanhamento = 'concluida'
WHERE id_ocorrencia = 2;

DELETE FROM DESPESA WHERE id_despesa = 5;
DELETE FROM OCORRENCIA WHERE id_ocorrencia = 3;
DELETE FROM ANIMAL WHERE id_animal = 6;
