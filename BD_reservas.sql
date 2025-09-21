-- Tabla TIPO_USUARIO
CREATE TABLE tipo_usuario (
    id INT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL UNIQUE -- 'turista', 'empleado', 'administrador'
);

-- Tabla USUARIO
CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_tipo_usuario INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    FOREIGN KEY (id_tipo_usuario) REFERENCES tipo_usuario(id)
);

-- Tabla HABITACION
CREATE TABLE habitacion (
    id INT PRIMARY KEY AUTO_INCREMENT,
    numero VARCHAR(10) NOT NULL UNIQUE,
    tipo VARCHAR(50) NOT NULL,
    precio_diario DECIMAL(10,2) NOT NULL,
    estado VARCHAR(20) NOT NULL -- 'disponible', 'ocupada', 'mantenimiento'
);

-- Tabla RESERVA
CREATE TABLE reserva (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    id_habitacion INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_termino DATE NOT NULL,
    costo_estimado DECIMAL(10,2) NOT NULL,
    estado VARCHAR(20) NOT NULL, -- 'pendiente', 'confirmada', 'cancelada'
    FOREIGN KEY (id_usuario) REFERENCES usuario(id),
    FOREIGN KEY (id_habitacion) REFERENCES habitacion(id)
);

-- Tabla PAGO
CREATE TABLE pago (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_reserva INT NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    metodo VARCHAR(50) NOT NULL, -- 'tarjeta', 'efectivo', etc.
    fecha DATE NOT NULL,
    FOREIGN KEY (id_reserva) REFERENCES reserva(id)
);
