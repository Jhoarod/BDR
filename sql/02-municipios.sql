USE Municipiosydepartamentos;

CREATE TABLE IF NOT EXISTS Regiones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) UNIQUE
);

CREATE TABLE IF NOT EXISTS Departamentos (
    codigo VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(255),
    id_region INT,
    FOREIGN KEY (id_region) REFERENCES Regiones(id)
);

CREATE TABLE IF NOT EXISTS Municipios (
    codigo VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(255),
    cod_departamento VARCHAR(10),
    FOREIGN KEY (cod_departamento) REFERENCES Departamentos(codigo)
);

