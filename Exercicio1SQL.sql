USE Eric_Ex1

DROP TABLE IF EXISTS DisciplinaMatricula;
DROP TABLE IF EXISTS Matricula;
DROP TABLE IF EXISTS AlunoFone;
DROP TABLE IF EXISTS Aluno;
DROP TABLE IF EXISTS Disciplina;

--CRIAÇÃO DAS TABELAS
CREATE TABLE Aluno(
	RA INT IDENTITY(0,1),
	Nome VARCHAR(100) NOT NULL,
	CPF CHAR(14) NOT NULL,

	CONSTRAINT pk_pessoa PRIMARY KEY (RA)
);
CREATE TABLE AlunoFone(
	RA INT NOT NULL,
	NUMERO VARCHAR(11) NOT NULL,

	CONSTRAINT pk_alunoFone PRIMARY KEY (RA,NUMERO),
	CONSTRAINT fk_alunoFone FOREIGN KEY (RA) REFERENCES Aluno(RA)
);
CREATE TABLE Matricula(
	
	Codigo iNT IDENTITY(0,1) NOT NULL ,
	Ano INT NOT NULL,
	Semestre INT NOT NULL,
	Estatus VARCHAR(10) DEFAULT 'ativa',
	RA INT NOT NULL,

	CONSTRAINT pk_matricula PRIMARY KEY (codigo),
	CONSTRAINT uq_matrucula UNIQUE(Ano,Semestre,Ra),
	CONSTRAINT fk_matriculaAluno FOREIGN KEY (RA) REFERENCES Aluno(RA),
);
CREATE TABLE Disciplina(
	Sigla INT IDENTITY(1,1),
	Nome VARCHAR(100),
	Ementa VARCHAR(100),
	CargaHoraria INT NOT NULL,

	CONSTRAINT pk_disciplina PRIMARY KEY (Sigla)
);
CREATE TABLE DisciplinaMatricula(
	ID INT IDENTITY (1,1) NOT NULL,
	Faltas INT,
	Nota1 NUMERIC(3,1),
	Nota2 NUMERIC(3,1),
	Sub NUMERIC(3,1),
	MediaFinal NUMERIC(3,1),
	Situacao VARCHAR(10),
	Sigla INT NOT NULL,
	Codigo INT NOT NULL

	CONSTRAINT pk_disciplinaMatricula PRIMARY KEY (ID),
	CONSTRAINT uq_disciplinaMatricula UNIQUE (Sigla,Codigo),
	CONSTRAINT fk_disciplinaMatricula_Disciplina FOREIGN KEY (Sigla) REFERENCES Disciplina(Sigla),
	CONSTRAINT fk_disciplinaMatricula_Matricula FOREIGN KEY (Codigo) REFERENCES Matricula(Codigo)
);
 
--INSERÇÃO DE DADOS
INSERT INTO Aluno (Nome, CPF) VALUES
('Ana Beatriz Silva', '123.456.789-01'),
('Carlos Eduardo Santos', '234.567.890-12'),
('Mariana Costa Oliveira', '345.678.901-23'),
('Lucas Pereira Almeida', '456.789.012-34'),
('Fernanda Lima Souza', '567.890.123-45');
INSERT INTO AlunoFone (RA, NUMERO) VALUES
(0, '11987654321'),
(0, '1133224455'),
(1, '21998765432'),
(2, '31912345678'),
(2, '31988887777'),
(3, '41977665544'),
(4, '51966554433');
INSERT INTO Matricula (Ano, Semestre, Estatus, RA) VALUES
('2026', 1, 'Ativa', 0),
('2026', 1, 'Ativa', 1),
('2025', 2, 'Trancada', 2),
('2026', 1, 'Ativa', 3),
('2025', 1, 'Concluida', 4),
('2026', 2, 'Ativa', 0);
INSERT INTO Disciplina (Nome, Ementa, CargaHoraria) VALUES
('Banco de Dados Relacional', 'Modelagem conceitual, logica e fisica, normalizacao e linguagem SQL.', 80),
('Programacao Orientada a Objetos', 'Classes, objetos, encapsulamento, heranca, polimorfismo e interfaces.', 80),
('Engenharia de Software', 'Ciclo de vida de software, metodologias ageis, requisitos e testes.', 60),
('Estruturas de Dados', 'Listas, pilhas, filas, arvores, grafos e analise de complexidade.', 80),
('Desenvolvimento Web', 'HTML, CSS, JavaScript, consumo de APIs REST e arquitetura cliente-servidor.', 60),
('Dev Web2', 'Angular', 80),
('API', 'Só o Basico Papai', 60);
INSERT INTO DisciplinaMatricula (Faltas, Nota1, Nota2, Sub, MediaFinal, Situacao, Sigla, Codigo) VALUES
(2, 8.5, 9.0, NULL, 8.75, 'Aprovado', 1, 0),
(4, 7.0, 8.0, NULL, 7.50, 'Aprovado', 2, 0),
(6, 4.5, 5.0, 7.5, 6.25, 'Aprovado', 3, 1),
(18, 6.0, 7.0, NULL, 6.50, 'Reprovado', 3, 2),
(0, 9.5, 9.0, NULL, 9.25, 'Aprovado', 4, 4),
(2, 8.0, NULL, NULL, NULL, 'Cursando', 5, 5),
(0, 10.0, NULL, NULL, NULL, 'Cursando', 6, 3),
(0, 5.0, NULL, NULL, NULL, 'Cursando', 7, 4);

--BUSCAS SIMPLES
SELECT * FROM Aluno a;
SELECT * FROM AlunoFone af;
SELECT * FROM Matricula;
SELECT * FROM Disciplina;
SELECT * FROM DisciplinaMatricula;

-- Dados do aluno
SELECT a.RA, a.Nome nome_do_aluno, af.NUMERO Numero_telefone
FROM Aluno a 
JOIN AlunoFone af ON a.RA=af.RA

-- Dados de Matricula.
SELECT m.codigo,a.RA, a.Nome, m.ano, m.Semestre, m.Estatus
FROM Matricula m
JOIN Aluno a ON m.RA=a.RA

-- Boletim
SELECT 
	a.RA,
	a.Nome,
	a.CPF,
	m.Codigo,
	m.Ano,
	m.Semestre,
	m.Estatus,
	d.Sigla,
	d.Nome,
	d.CargaHoraria,
	dm.Faltas,
	d.CargaHoraria-dm.faltas presenca,
	dm.Nota1,
	dm.Nota2,
	dm.Sub,
	dm.MediaFinal,
	m.Estatus

FROM Matricula m
LEFT JOIN DisciplinaMatricula dm ON m.Codigo=dm.Codigo
LEFT JOIN Disciplina d ON d.Sigla= dm.Sigla
LEFT JOIN Aluno a ON m.RA=a.RA
ORDER BY a.Nome ASC