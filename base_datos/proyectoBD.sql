drop database proyectoBD;
create database proyectoBD;
use proyectoBD;
-- Tabla de Artistas
CREATE TABLE Artistas (
    artista_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    genero_artistico VARCHAR(50),
    tipo_arte VARCHAR(50),
    portfolio TEXT,
    contacto VARCHAR(100) NOT NULL,
    valoracion_promedio DECIMAL(3,2),
    fecha_registro DATE NOT NULL
);

-- Tabla de Proveedores
CREATE TABLE Proveedores (
    proveedor_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre_empresa VARCHAR(100) NOT NULL,
    tipo_servicio ENUM('sonido', 'iluminacion', 'catering', 'seguridad', 'transporte') NOT NULL,
    contacto VARCHAR(100) NOT NULL,
    costo_hora DECIMAL(10,2),
    disponibilidad TEXT
);

-- Tabla de Espacios
CREATE TABLE Espacios (
    espacio_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    tipo ENUM('teatro', 'plaza', 'galeria', 'auditorio', 'exterior') NOT NULL,
    direccion TEXT NOT NULL,
    capacidad INT NOT NULL,
    equipamiento TEXT,
    costo_alquiler DECIMAL(10,2) NOT NULL,
    disponibilidad TEXT
);

-- Tabla de Eventos
CREATE TABLE Eventos (
    evento_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    tipo ENUM('concierto', 'exposicion', 'taller', 'feria', 'conferencia') NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    espacio_id INT NOT NULL,
    presupuesto DECIMAL(12,2),
    ingresos_estimados DECIMAL(12,2),
    estado ENUM('planificado', 'confirmado', 'cancelado', 'realizado') DEFAULT 'planificado',
    FOREIGN KEY (espacio_id) REFERENCES Espacios(espacio_id)
);

-- Tabla de relación Eventos-Artistas
CREATE TABLE Eventos_Artistas (
    evento_artista_id INT PRIMARY KEY AUTO_INCREMENT,
    evento_id INT NOT NULL,
    artista_id INT NOT NULL,
    rol VARCHAR(50),
    contrato TEXT,
    pago DECIMAL(10,2),
    FOREIGN KEY (evento_id) REFERENCES Eventos(evento_id),
    FOREIGN KEY (artista_id) REFERENCES Artistas(artista_id),
    UNIQUE KEY (evento_id, artista_id)
);

-- Tabla de relación Eventos-Proveedores
CREATE TABLE Eventos_Proveedores (
    evento_proveedor_id INT PRIMARY KEY AUTO_INCREMENT,
    evento_id INT NOT NULL,
    proveedor_id INT NOT NULL,
    servicio TEXT NOT NULL,
    horas_contratadas INT,
    costo_total DECIMAL(10,2),
    FOREIGN KEY (evento_id) REFERENCES Eventos(evento_id),
    FOREIGN KEY (proveedor_id) REFERENCES Proveedores(proveedor_id)
);

-- Tabla de Patrocinadores
CREATE TABLE Patrocinadores (
    patrocinador_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre_empresa VARCHAR(100) NOT NULL,
    contacto VARCHAR(100) NOT NULL,
    tipo_aporte ENUM('economico', 'material', 'ambos') NOT NULL,
    valor_aporte DECIMAL(12,2),
    beneficios TEXT
);

-- Tabla de relación Eventos-Patrocinadores
CREATE TABLE Eventos_Patrocinadores (
    evento_patrocinador_id INT PRIMARY KEY AUTO_INCREMENT,
    evento_id INT NOT NULL,
    patrocinador_id INT NOT NULL,
    contrato TEXT,
    beneficios_otorgados TEXT,
    FOREIGN KEY (evento_id) REFERENCES Eventos(evento_id),
    FOREIGN KEY (patrocinador_id) REFERENCES Patrocinadores(patrocinador_id)
);

-- Tabla de Clientes
CREATE TABLE Clientes (
    cliente_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    fecha_registro DATE NOT NULL
);

-- Tabla de Membresías
CREATE TABLE Membresias (
    membresia_id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT NOT NULL,
    tipo ENUM('basica', 'premium', 'vip') NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_expiracion DATE NOT NULL,
    beneficios TEXT,
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id)
);

-- Tabla de Entradas
CREATE TABLE Entradas (
    entrada_id INT PRIMARY KEY AUTO_INCREMENT,
    evento_id INT NOT NULL,
    cliente_id INT,
    tipo ENUM('general', 'vip', 'descuento') NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    fecha_compra DATETIME NOT NULL,
    codigo_qr VARCHAR(100) UNIQUE,
    estado ENUM('disponible', 'vendida', 'usada', 'cancelada') DEFAULT 'disponible',
    FOREIGN KEY (evento_id) REFERENCES Eventos(evento_id),
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id)
);

-- Tabla de Encuestas
CREATE TABLE Encuestas (
    encuesta_id INT PRIMARY KEY AUTO_INCREMENT,
    evento_id INT NOT NULL,
    cliente_id INT NOT NULL,
    fecha_respuesta DATETIME NOT NULL,
    valoracion INT CHECK (valoracion BETWEEN 1 AND 5),
    comentarios TEXT,
    sugerencias TEXT,
    FOREIGN KEY (evento_id) REFERENCES Eventos(evento_id),
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id)
);

-- Tabla de Usuarios (para roles de acceso)
CREATE TABLE Usuarios (
    usuario_id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    rol ENUM('admin', 'organizador', 'artista', 'proveedor', 'cliente', 'patrocinador', 'marketing') NOT NULL,
    entidad_asociada_id INT,
    fecha_registro DATETIME NOT NULL,
    ultimo_acceso DATETIME
);