CREATE DATABASE Clinica; -- cria o banco de dados
GO -- executa o batch (separador de comandos no SQL Server)

USE Clinica; -- seleciona o banco de dados para uso
GO

CREATE TABLE Paciente ( -- cria a tabela Paciente
    Num_Beneficiario INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Logradouro VARCHAR(200) NOT NULL,
    Numero VARCHAR(10) NOT NULL,
    CEP CHAR(8) NOT NULL,
    Complemento VARCHAR(255) NOT NULL,
    Telefone VARCHAR(11) NOT NULL,
    CONSTRAINT PK_Paciente PRIMARY KEY (Num_Beneficiario)
)
GO

CREATE TABLE Especialidade (
    ID INT NOT NULL,
    Especialidade VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Especialidade PRIMARY KEY (ID)
)
GO

CREATE TABLE Medico (
    Codigo INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Logradouro VARCHAR(200) NOT NULL,
    Numero VARCHAR(10) NOT NULL,
    CEP CHAR(8) NOT NULL,
    Complemento VARCHAR(255) NOT NULL,
    Contato VARCHAR(11) NOT NULL,
    EspecialidadeId INT NOT NULL,
    CONSTRAINT PK_Medico PRIMARY KEY (Codigo),
    CONSTRAINT FK_Medico_Especialidade
        FOREIGN KEY (EspecialidadeId) REFERENCES Especialidade(ID)
)
GO

CREATE TABLE Consulta (
    PacienteNum_Beneficiario INT NOT NULL,
    MedicoCodigo INT NOT NULL,
    Data_hora DATETIME NOT NULL,
    Observacao VARCHAR(255) NULL,
    CONSTRAINT PK_Consulta PRIMARY KEY (PacienteNum_Beneficiario, MedicoCodigo, Data_hora),
    CONSTRAINT FK_Consulta_Paciente
        FOREIGN KEY (PacienteNum_Beneficiario) REFERENCES Paciente(Num_Beneficiario),
    CONSTRAINT FK_Consulta_Medico
        FOREIGN KEY (MedicoCodigo) REFERENCES Medico(Codigo)
)
GO

INSERT INTO Paciente -- insere registros na tabela
    (Num_Beneficiario, Nome, Logradouro, Numero, CEP, Complemento, Telefone) VALUES -- especifica as colunas (opcional quando todas são preenchidas na ordem da tabela)
    (99901, 'Washington Silva', 'R. Arlhalia', '150', '02345000', 'Casa', '92229999'),
    (99902, 'Luis Ricardo', 'Av. Voluntários da Pátria', '2251', '02350018', 'Apto 8, Apto 25', '923450987'),
    (99903, 'Marilia Fisa', 'Av. Águia de Haia', '1118', '08878020', 'Apto 1208', '912346567'),
    (99904, 'José Araújo', 'R. XV de Novembro', '150', '05780000', 'Casa', '945674312'),
    (99905, 'Joana Paula', 'R. 7 de Abril', '97', '01241000', 'Conjunto 3, Apto 801', '912095674')
GO

INSERT INTO Especialidade
    (ID, Especialidade) VALUES
    (1, 'Otorrinolaringologista'),
    (2, 'Urologista'),
    (3, 'Geriatra'),
    (4, 'Pediatra')
GO

INSERT INTO Medico
    (Codigo, Nome, Logradouro, Numero, CEP, Complemento, Contato, EspecialidadeId) VALUES
    (100001, 'Joao Paixão', 'R. 7 de Setembro', '2560', '06598000', 'Casa', '91569565', 1),
    (100002, 'Maria Aparecida', 'Av. Brasil', '32', '12345070', 'Casa', '932334544', 1),
    (100003, 'Lucas Borges', 'Av. do Estado', '3210', '05431000', 'Apto 205', '953698588', 2),
    (100004, 'Gabriel Oliveira', 'Av. Dom Helder Camara', '3100', '95415000', 'Apto 602', '934857845', 3)
GO

INSERT INTO Consulta
    (PacienteNum_Beneficiario, MedicoCodigo, Data_hora, Observacao) VALUES
    (99901, 100002, '2021-09-04 13:20:00', 'Infecção Urina'),
    (99902, 100003, '2021-09-04 13:15:00', 'Gripe'),
    (99901, 100001, '2021-09-04 12:30:00', 'Infecção Garganta')
GO

ALTER TABLE Medico -- adicionando uma nova coluna na tabela
ADD dia_atendimento VARCHAR(20)
GO

UPDATE Medico -- atualiza os registros da nova coluna adicionada
SET dia_atendimento = '2ª feira'
WHERE Codigo = 100001;
GO

UPDATE Medico
SET dia_atendimento = '4ª feira'
WHERE Codigo = 100002;
GO

UPDATE Medico
SET dia_atendimento = '2ª feira'
WHERE Codigo = 100003;
GO

UPDATE Medico
SET dia_atendimento = '5ª feira'
WHERE Codigo = 100004;
GO

DELETE FROM Especialidade -- remove a especialidade Pediatra
WHERE Especialidade = 'Pediatra';

EXEC sp_rename 'Medico.dia_atendimento', 'dia_semana_atendimento', 'COLUMN'; -- renomeia a coluna dia_atendimento
GO

UPDATE Medico -- atualiza os dados de um médico específico
SET Logradouro = 'Av. Bras Leme',
    Numero = '876',
    Complemento = 'Apto 504',
    CEP = '02122000'
WHERE Codigo = 100003
  AND Nome = 'Lucas Borges';
GO

ALTER TABLE Consulta -- altera o tipo da coluna Observacao
ALTER COLUMN Observacao VARCHAR(200) NULL;
GO