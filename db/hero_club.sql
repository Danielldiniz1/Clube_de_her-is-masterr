-- Cria o novo banco de dados
CREATE DATABASE IF NOT EXISTS `db-inf-3am` 
/*!40100 DEFAULT CHARACTER SET utf8mb3 */ 
/*!80016 DEFAULT ENCRYPTION='N' */;

USE `db-inf-3am`;

-- Tabela de tipos de usuários (admin, store, creator)
CREATE TABLE users_types (
  id INT NOT NULL AUTO_INCREMENT,
  description VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
);

-- Tipos padrão: 1 para store (vendedor), 2 para client (cliente)
INSERT INTO users_types (description) VALUES 
('store'), 
('client');

-- Tabela de usuários
CREATE TABLE users (
  id INT NOT NULL AUTO_INCREMENT,
  idType INT NOT NULL DEFAULT 2, -- Default para 'client'
  name VARCHAR(255) NOT NULL,
  email VARCHAR(191) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  photo VARCHAR(255) DEFAULT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  FOREIGN KEY (idType) REFERENCES users_types(id)
);

-- Clubs
CREATE TABLE clubs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    club_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Categories
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);

-- Products
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    club_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    category_id INT,
    fandom VARCHAR(100),
    rarity ENUM('common', 'rare', 'exclusive') DEFAULT 'common',
    sku VARCHAR(50) UNIQUE,
    is_physical BOOLEAN DEFAULT TRUE,
    subscription_only BOOLEAN DEFAULT FALSE,
    weight_grams INT,
    dimensions_cm VARCHAR(50),
    image_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (club_id) REFERENCES clubs(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Coupons
CREATE TABLE coupons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    club_id INT NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_percent DECIMAL(5,2),
    discount_amount DECIMAL(10,2),
    valid_until DATETIME,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (club_id) REFERENCES clubs(id)
);

-- Subscriptions
CREATE TABLE subscriptions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    club_id INT NOT NULL,
    start_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'canceled', 'suspended') DEFAULT 'active',
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (club_id) REFERENCES clubs(id)
);

-- Payments
CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    subscription_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('paid', 'pending', 'failed') DEFAULT 'pending',
    payment_gateway VARCHAR(50),
    FOREIGN KEY (subscription_id) REFERENCES subscriptions(id)
);

-- Reports
CREATE TABLE reports (
    id INT AUTO_INCREMENT PRIMARY KEY,
    club_id INT NOT NULL,
    generated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_subscribers INT,
    total_revenue DECIMAL(10,2),
    products_sold INT,
    FOREIGN KEY (club_id) REFERENCES clubs(id)
);

select * from users;