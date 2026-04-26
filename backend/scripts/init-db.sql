-- Grocery Shopping App — MySQL schema & seed data
CREATE DATABASE IF NOT EXISTS grocery_app CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE grocery_app;

CREATE TABLE IF NOT EXISTS categories (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  slug VARCHAR(120) NOT NULL UNIQUE,
  icon VARCHAR(32) NULL,
  sort_order INT UNSIGNED NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS users (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  name VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_users_email (email)
);

CREATE TABLE IF NOT EXISTS products (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id INT UNSIGNED NOT NULL,
  name VARCHAR(200) NOT NULL,
  description VARCHAR(500) NULL,
  price DECIMAL(10, 2) NOT NULL,
  unit VARCHAR(20) NOT NULL DEFAULT 'each',
  image_url VARCHAR(500) NULL,
  stock INT UNSIGNED NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE,
  INDEX idx_products_category (category_id)
);

INSERT INTO categories (name, slug, icon, sort_order) VALUES
  ('Produce', 'produce', 'leaf', 1),
  ('Dairy & Eggs', 'dairy', 'egg', 2),
  ('Bakery', 'bakery', 'bread', 3),
  ('Pantry', 'pantry', 'jar', 4),
  ('Beverages', 'beverages', 'cup', 5)
ON DUPLICATE KEY UPDATE name = VALUES(name);

INSERT INTO products (category_id, name, description, price, unit, image_url, stock) VALUES
  (1, 'Bananas', 'Ripe yellow bananas', 0.59, 'lb', 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=400', 120),
  (1, 'Organic Spinach', 'Baby spinach 5 oz', 3.49, 'pack', 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=400', 40),
  (1, 'Tomatoes', 'Vine tomatoes', 2.99, 'lb', 'https://images.unsplash.com/photo-1546470427-e26264939901?w=400', 60),
  (2, 'Whole Milk', '1 gallon', 4.29, 'each', 'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=400', 35),
  (2, 'Large Eggs', '12 count', 3.99, 'dozen', 'https://images.unsplash.com/photo-1582722872445-44dc5f07e3c7?w=400', 50),
  (2, 'Greek Yogurt', 'Plain 32 oz', 5.49, 'each', 'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=400', 25),
  (3, 'Sourdough Loaf', 'Artisan baked', 5.99, 'each', 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400', 20),
  (3, 'Bagels', '6 pack assorted', 4.49, 'pack', 'https://images.unsplash.com/photo-1586444248902-2f64eddc13df?w=400', 30),
  (4, 'Basmati Rice', '2 lb bag', 6.99, 'each', 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400', 45),
  (4, 'Olive Oil', 'Extra virgin 500ml', 8.99, 'bottle', 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=400', 28),
  (5, 'Sparkling Water', '12 pack cans', 5.99, 'pack', 'https://images.unsplash.com/photo-1523362628745-0c100150b504?w=400', 55),
  (5, 'Orange Juice', 'No pulp 52 fl oz', 4.49, 'bottle', 'https://images.unsplash.com/photo-1600271886742-f049cd451bba?w=400', 22);
