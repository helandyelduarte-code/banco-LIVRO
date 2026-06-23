
-- CRIAÇÃO DO BANCO DE DADOS --

CREATE DATABASE BibliotecaUniversitaria;

USE BibliotecaUniversitaria;


-- TABELA ALUNO --

CREATE TABLE Aluno (
    Matricula INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    Curso VARCHAR(100) NOT NULL,
    Telefone VARCHAR(20),

    CONSTRAINT PK_Aluno PRIMARY KEY (Matricula),
    CONSTRAINT UQ_Aluno_Email UNIQUE (Email)
);
GO

-- TABELA LIVRO --

CREATE TABLE Livro (
    ISBN VARCHAR(20) NOT NULL,
    Titulo VARCHAR(200) NOT NULL,
    AnoPublicacao INT NOT NULL,
    Editora VARCHAR(100) NOT NULL,

    CONSTRAINT PK_Livro PRIMARY KEY (ISBN),
    CONSTRAINT UQ_Livro_ISBN UNIQUE (ISBN)
);
GO


-- TABELA AUTOR -- 

CREATE TABLE Autor (
    CodigoAutor INT NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Nacionalidade VARCHAR(50) NOT NULL,

    CONSTRAINT PK_Autor PRIMARY KEY (CodigoAutor)
);
GO


-- RELACIONAMENTO N:N --
-- LIVRO <-> AUTOR --

CREATE TABLE LivroAutor (
    ISBN VARCHAR(20) NOT NULL,
    CodigoAutor INT NOT NULL,

    CONSTRAINT PK_LivroAutor
        PRIMARY KEY (ISBN, CodigoAutor),

    CONSTRAINT FK_LivroAutor_Livro
        FOREIGN KEY (ISBN)
        REFERENCES Livro(ISBN),

    CONSTRAINT FK_LivroAutor_Autor
        FOREIGN KEY (CodigoAutor)
        REFERENCES Autor(CodigoAutor)
);
GO


-- TABELA EMPRESTIMO -- 

CREATE TABLE Emprestimo (
    CodigoEmprestimo INT IDENTITY(1,1) NOT NULL,
    Matricula INT NOT NULL,
    ISBN VARCHAR(20) NOT NULL,
    DataEmprestimo DATE NOT NULL,
    DataPrevistaDevolucao DATE NOT NULL,
    DataRealDevolucao DATE NULL,

    CONSTRAINT PK_Emprestimo
        PRIMARY KEY (CodigoEmprestimo),

    CONSTRAINT FK_Emprestimo_Aluno
        FOREIGN KEY (Matricula)
        REFERENCES Aluno(Matricula),

    CONSTRAINT FK_Emprestimo_Livro
        FOREIGN KEY (ISBN)
        REFERENCES Livro(ISBN)
);
GO

SELECT * FROM Aluno
SELECT * FROM Livro
SELECT * FROM Autor
SELECT * FROM LivroAutor
SELECT * FROM Emprestimo
;