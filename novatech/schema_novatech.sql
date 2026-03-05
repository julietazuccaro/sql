CREATE DATABASE sistema_ventas;
CREATE TABLE categorias (
categoria_id SERIAL PRIMARY KEY,
nombre_categoria VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE productos (
producto_id SERIAL PRIMARY KEY,
nombre_prod VARCHAR(100) NOT NULL,
precio DECIMAL(10,2) CHECK(precio > 0),
stock INTEGER DEFAULT 0,
categoria_id INTEGER,
en_stock BOOLEAN DEFAULT TRUE,
fecha_alta DATE DEFAULT CURRENT_DATE,
CONSTRAINT fk_categoria
FOREIGN KEY (categoria_id)
REFERENCES categorias(categoria_id)
);
CREATE TABLE clientes (
cliente_id SERIAL PRIMARY KEY,
nif VARCHAR(20) NOT NULL UNIQUE,
nombre_completo VARCHAR(150) NOT NULL,
email VARCHAR(100) UNIQUE
);
CREATE TABLE empleados (
empleado_id SERIAL PRIMARY KEY,
nombre_empleado VARCHAR(100) NOT NULL,
cargo VARCHAR(50),
salario DECIMAL(10,2) CHECK (salario > 0)
);