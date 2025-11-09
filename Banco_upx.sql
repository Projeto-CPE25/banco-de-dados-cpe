CREATE DATABASE sistema_guia;
USE sistema_guia;

CREATE TABLE Usuario (
	id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(100) NOT NULL,
    cidade VARCHAR(50) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    idiomaPrincipal VARCHAR(50) NOT NULL,
    tipoUsuario VARCHAR(20) NOT NULL
);

CREATE TABLE Guia(
	id INT PRIMARY KEY NOT NULL,
    avaliacao DECIMAL(3,2) DEFAULT 0.00,
    FOREIGN KEY (id) REFERENCES Usuario (id)
);

CREATE TABLE IdiomaExtraGuia(
	guia_id INT NOT NULL,
    idioma VARCHAR(50) NOT NULL,
    PRIMARY KEY (guia_id, idioma),
    FOREIGN KEY (guia_id) REFERENCES Guia(id)

);

CREATE TABLE Empresa(
	id INT PRIMARY KEY NOT NULL,
    cnpj VARCHAR(18) UNIQUE NOT NULL,
    setor VARCHAR(50) NOT NULL,
    FOREIGN KEY (id) REFERENCES Usuario(id)
);

CREATE TABLE Estrangeiro(
	id INT PRIMARY KEY NOT NULL,
    paisOrigem VARCHAR(50) NOT NULL,
    FOREIGN KEY (id) REFERENCES Usuario(id)
);

CREATE TABLE Solicitacao(
	id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    empresa_id INT NOT NULL,
    guia_id INT NOT NULL,
    estrangeiro_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pendente',
    dataSolicitacao DATETIME NOT NULL,
    FOREIGN KEY (empresa_id) REFERENCES Empresa(id),
    FOREIGN KEY (guia_id) REFERENCES Guia(id),
    FOREIGN KEY (estrangeiro_id) REFERENCES Estrangeiro(id)
);


