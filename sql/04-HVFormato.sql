USE HVFormato;

CREATE TABLE TipoDocumento (
    id_tipo_documento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo_documento VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Genero (
    id_genero INT AUTO_INCREMENT PRIMARY KEY,
    nombre_genero VARCHAR(20) UNIQUE NOT NULL 
);

CREATE TABLE Nacionalidad (
    id_nacionalidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre_nacionalidad VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Pais (
    id_pais INT AUTO_INCREMENT PRIMARY KEY,
    nombre_pais VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Departamento (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL,
    id_pais INT NOT NULL,
    FOREIGN KEY (id_pais) REFERENCES Pais(id_pais)
);

CREATE TABLE Municipio (
    id_municipio INT AUTO_INCREMENT PRIMARY KEY,
    nombre_municipio VARCHAR(100) NOT NULL,
    id_departamento INT NOT NULL,
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento)
);

CREATE TABLE NivelEducativo (
    id_nivel_educativo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_nivel_educativo VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Idioma (
    id_idioma INT AUTO_INCREMENT PRIMARY KEY,
    nombre_idioma VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE NivelIdioma (
    id_nivel_idioma INT AUTO_INCREMENT PRIMARY KEY,
    nombre_nivel_idioma VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE TipoExperiencia (
    id_tipo_experiencia INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo_experiencia VARCHAR(50) UNIQUE NOT NULL
);

-- ========================
-- TABLA PERSONA
-- ========================
CREATE TABLE Persona (
    id_persona INT AUTO_INCREMENT PRIMARY KEY,
    primer_apellido VARCHAR(50) NOT NULL,
    segundo_apellido VARCHAR(50),
    nombres VARCHAR(100) NOT NULL,
    id_tipo_documento INT NOT NULL,
    numero_documento VARCHAR(30) UNIQUE NOT NULL,
    id_genero INT NOT NULL,
    id_nacionalidad INT NOT NULL,
    fecha_nacimiento DATE,
    id_pais_nacimiento INT,
    id_departamento_nacimiento INT,
    id_municipio_nacimiento INT,
    direccion_residencia VARCHAR(150),
    telefono_residencia VARCHAR(30),
    email_persona VARCHAR(100),
    FOREIGN KEY (id_tipo_documento) REFERENCES TipoDocumento(id_tipo_documento),
    FOREIGN KEY (id_genero) REFERENCES Genero(id_genero),
    FOREIGN KEY (id_nacionalidad) REFERENCES Nacionalidad(id_nacionalidad),
    FOREIGN KEY (id_pais_nacimiento) REFERENCES Pais(id_pais),
    FOREIGN KEY (id_departamento_nacimiento) REFERENCES Departamento(id_departamento),
    FOREIGN KEY (id_municipio_nacimiento) REFERENCES Municipio(id_municipio)
);

-- ========================
-- TABLAS RELACIONADAS
-- ========================
CREATE TABLE PersonaIdioma (
    id_persona_idioma INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_idioma INT NOT NULL,
    nivel_habla INT NOT NULL,
    nivel_lee INT NOT NULL,
    nivel_escribe INT NOT NULL,
    FOREIGN KEY (id_persona) REFERENCES Persona(id_persona),
    FOREIGN KEY (id_idioma) REFERENCES Idioma(id_idioma),
    FOREIGN KEY (nivel_habla) REFERENCES NivelIdioma(id_nivel_idioma),
    FOREIGN KEY (nivel_lee) REFERENCES NivelIdioma(id_nivel_idioma),
    FOREIGN KEY (nivel_escribe) REFERENCES NivelIdioma(id_nivel_idioma)
);
CREATE TABLE ExperienciaLaboral (
    id_experiencia_laboral INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    nombre_empresa VARCHAR(150) NOT NULL,
    id_pais INT,
    id_departamento INT,
    id_municipio INT,
    correo_empresa VARCHAR(100),
    telefono_empresa VARCHAR(30),
    fecha_ingreso DATE,
    fecha_retiro DATE,
    cargo_ocupado VARCHAR(100),
    dependencia_empresa VARCHAR(100),
    direccion_empresa VARCHAR(150),
    id_tipo_experiencia INT,
    FOREIGN KEY (id_persona) REFERENCES Persona(id_persona),
    FOREIGN KEY (id_pais) REFERENCES Pais(id_pais),
    FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento),
    FOREIGN KEY (id_municipio) REFERENCES Municipio(id_municipio),
    FOREIGN KEY (id_tipo_experiencia) REFERENCES TipoExperiencia(id_tipo_experiencia)
);

CREATE TABLE TiempoExperiencia (
    id_tiempo_experiencia INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    total_edad INT,
    total_meses INT,
    id_tipo_experiencia INT,
    FOREIGN KEY (id_persona) REFERENCES Persona(id_persona),
    FOREIGN KEY (id_tipo_experiencia) REFERENCES TipoExperiencia(id_tipo_experiencia)
);

CREATE TABLE LibretaMilitar (
    id_libreta_militar INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    clase_libreta VARCHAR(20), 
    numero_libreta VARCHAR(30),
    distrito_militar VARCHAR(50),
    FOREIGN KEY (id_persona) REFERENCES Persona(id_persona)
);

CREATE TABLE FormacionAcademica (
    id_formacion_academica INT AUTO_INCREMENT PRIMARY KEY,
    id_persona INT NOT NULL,
    id_nivel_educativo INT NOT NULL,
    titulo_obtenido VARCHAR(150),
    institucion_educativa VARCHAR(150),
    fecha_grado DATE,
    modalidad_academica VARCHAR(10), 
    semestres_aprobados INT,
    graduado TINYINT(1),
    tarjeta_profesional VARCHAR(50),
    FOREIGN KEY (id_persona) REFERENCES Persona(id_persona),
    FOREIGN KEY (id_nivel_educativo) REFERENCES NivelEducativo(id_nivel_educativo)
);

-- ========================
-- INSERTS
-- ========================
INSERT INTO TipoDocumento (nombre_tipo_documento) VALUES
('Cédula de Ciudadanía'),
('Cédula de Extranjería'),
('Pasaporte'),
('Tarjeta de Identidad'),
('NIT');

INSERT INTO Genero (nombre_genero) VALUES
('Masculino'),
('Femenino'),
('No Binario'),
('Prefiere no decir'),
('Otro');

INSERT INTO Nacionalidad (nombre_nacionalidad) VALUES
('Colombiana'),
('Venezolana'),
('Ecuatoriana'),
('Peruana'),
('Mexicana');

INSERT INTO Pais (nombre_pais) VALUES
('Colombia'),
('Venezuela'),
('Ecuador'),
('Perú'),
('México');

INSERT INTO Departamento (nombre_departamento, id_pais) VALUES
('Antioquia', 1),
('Cundinamarca', 1),
('Distrito Capital', 1),
('Guayas', 3),
('Lima', 4);

INSERT INTO Municipio (nombre_municipio, id_departamento) VALUES
('Medellín', 1),
('Envigado', 1),
('Bogotá', 3),
('Guayaquil', 4),
('Lima', 5);

INSERT INTO NivelEducativo (nombre_nivel_educativo) VALUES
('Primaria'),
('Secundaria'),
('Universitaria'),
('Maestría'),
('Doctorado');

INSERT INTO Idioma (nombre_idioma) VALUES
('Español'),
('Inglés'),
('Francés'),
('Alemán'),
('Portugués');

INSERT INTO NivelIdioma (nombre_nivel_idioma) VALUES
('Básico'),
('Intermedio'),
('Avanzado'),
('Fluido'),
('Nativo');

INSERT INTO TipoExperiencia (nombre_tipo_experiencia) VALUES
('Administrativa'),
('Técnica'),
('Docente'),
('Investigativa'),
('Operativa');

INSERT INTO Persona (
    primer_apellido, segundo_apellido, nombres, id_tipo_documento,
    numero_documento, id_genero, id_nacionalidad, fecha_nacimiento,
    id_pais_nacimiento, id_departamento_nacimiento, id_municipio_nacimiento,
    direccion_residencia, telefono_residencia, email_persona
) VALUES
('Pérez', 'Gómez', 'Juan Carlos', 1, '123456789', 1, 1, '1990-05-10', 1, 1, 1, 'Calle 10 #20-30', '3001234567', 'juan.perez@email.com'),
('Rodríguez', 'López', 'María Fernanda', 1, '987654321', 2, 1, '1995-03-22', 1, 2, 3, 'Carrera 50 #15-20', '3017654321', 'maria.rodriguez@email.com'),
('Smith', NULL, 'John', 3, 'A1234567', 1, 2, '1985-08-15', 2, NULL, NULL, 'Av. Principal 100', '3509876543', 'john.smith@email.com'),
('García', 'Martínez', 'Ana Sofía', 1, '456123789', 2, 1, '2000-11-05', 1, 1, 2, 'Calle 25 #45-67', '3104567890', 'ana.garcia@email.com'),
('Hernández', 'Torres', 'Carlos Andrés', 2, '87654321', 1, 3, '1992-07-18', 3, 4, 4, 'Barrio Centro', '3209876543', 'carlos.hernandez@email.com');

INSERT INTO LibretaMilitar (id_persona, clase_libreta, numero_libreta, distrito_militar) VALUES
(1, 'Primera', 'LM12345', 'Distrito 01'),
(2, 'Segunda', 'LM67890', 'Distrito 02'),
(3, 'Primera', 'LM54321', 'Distrito 03'),
(4, 'Segunda', 'LM98765', 'Distrito 04'),
(5, 'Primera', 'LM11111', 'Distrito 05');

INSERT INTO FormacionAcademica (id_persona, id_nivel_educativo, titulo_obtenido, institucion_educativa, fecha_grado, modalidad_academica, semestres_aprobados, graduado, tarjeta_profesional) VALUES
(1, 3, 'Ingeniero de Sistemas', 'Universidad de Antioquia', '2015-12-01', 'UN', 10, 1, 'TP1234'),
(2, 4, 'Magíster en Educación', 'Universidad Nacional', '2020-06-15', 'MG', 4, 1, NULL),
(3, 3, 'Economista', 'Universidad Central', '2008-11-20', 'UN', 8, 1, NULL),
(4, 2, 'Bachiller Académico', 'Colegio Mayor', '2017-11-30', 'SC', 11, 1, NULL),
(5, 5, 'Doctor en Ciencias Sociales', 'Universidad de Lima', '2022-10-10', 'DOC', 5, 1, NULL);

INSERT INTO PersonaIdioma (id_persona, id_idioma, nivel_habla, nivel_lee, nivel_escribe) VALUES
(1, 2, 3, 3, 2),
(2, 1, 5, 5, 5),
(3, 2, 4, 4, 3),
(4, 3, 2, 2, 1),
(5, 4, 3, 3, 2);

INSERT INTO ExperienciaLaboral (id_persona, nombre_empresa, id_pais, id_departamento, id_municipio, correo_empresa, telefono_empresa, fecha_ingreso, fecha_retiro, cargo_ocupado, dependencia_empresa, direccion_empresa, id_tipo_experiencia) VALUES
(1, 'Empresa A', 1, 1, 1, 'contacto@empresaA.com', '6041234567', '2016-01-10', '2020-12-31', 'Analista de Sistemas', 'TI', 'Calle 50 #10-20', 1),
(2, 'Empresa B', 1, 2, 3, 'rrhh@empresaB.com', '6017654321', '2018-02-15', NULL, 'Docente Universitaria', 'Educación', 'Carrera 30 #15-25', 3),
(3, 'Empresa C', 2, NULL, NULL, 'info@empresaC.com', '5809876543', '2009-05-01', '2015-09-30', 'Gerente Financiero', 'Administración', 'Av. 100 #20-30', 1),
(4, 'Empresa D', 1, 1, 2, 'contacto@empresaD.com', '6043210987', '2019-03-05', '2021-08-15', 'Asistente Administrativo', 'Operaciones', 'Calle 80 #40-50', 2),
(5, 'Empresa E', 4, 5, 5, 'empleos@empresaE.com', '511654987', '2021-01-01', NULL, 'Investigador', 'I+D', 'Av. Lima #100', 4);

INSERT INTO TiempoExperiencia (id_persona, total_edad, total_meses, id_tipo_experiencia) VALUES
(1, 5, 6, 1),
(2, 3, 4, 3),
(3, 7, 2, 1),
(4, 2, 0, 2),
(5, 4, 8, 4);

DELIMITER //

CREATE PROCEDURE sp_informe_tiempo_experiencia()
BEGIN
    SELECT 
        p.id_persona,
        CONCAT_WS(' ', p.primer_apellido, p.segundo_apellido, p.nombres) AS NombreCompleto,
        te.total_edad,
        te.total_meses,
        tx.nombre_tipo_experiencia AS TipoExperiencia,
        CONCAT(te.total_edad, ' años ', te.total_meses, ' meses') AS Experiencia_Formato
    FROM TiempoExperiencia te
    INNER JOIN Persona p ON te.id_persona = p.id_persona
    INNER JOIN TipoExperiencia tx ON te.id_tipo_experiencia = tx.id_tipo_experiencia
    ORDER BY p.primer_apellido, p.nombres;
END //

DELIMITER ;




/*CALL sp_informe_tiempo_experiencia();
*/







/*
    CREATE PROCEDURE sp_informe_tiempo_experiencia
    AS
    BEGIN
        SELECT 
            p.id_persona,
            p.primer_apellido + ' ' + ISNULL(p.segundo_apellido, '') + ' ' + p.nombres AS NombreCompleto,
            te.total_años,
            te.total_meses,
            tx.nombre_tipo_experiencia AS TipoExperiencia,
            CAST(te.total_años AS VARCHAR) + ' años ' + CAST(te.total_meses AS VARCHAR) + ' meses' AS Experiencia_Formato
        FROM TiempoExperiencia te
        INNER JOIN Persona p ON te.id_persona = p.id_persona
        INNER JOIN TipoExperiencia tx ON te.id_tipo_experiencia = tx.id_tipo_experiencia
        ORDER BY p.primer_apellido, p.nombres;
    END;
    GO
*/





/*
EXEC sp_informe_tiempo_experiencia;
*/