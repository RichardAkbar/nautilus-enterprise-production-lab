CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  description VARCHAR(255),
  price DECIMAL(12,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0
);
CREATE TABLE IF NOT EXISTS orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  status VARCHAR(30) NOT NULL,
  total DECIMAL(12,2) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO products (name, description, price, stock) VALUES
('Nautilus Laptop Pro', 'Developer workstation', 1599.00, 25),
('Nautilus Cloud Mouse', 'Wireless ergonomic mouse', 49.00, 120),
('Nautilus USB-C Dock', 'Multiport docking station', 129.00, 60);
INSERT INTO orders (customer_name, status, total) VALUES
('Demo Customer A', 'PAID', 1648.00),
('Demo Customer B', 'PENDING', 129.00);
