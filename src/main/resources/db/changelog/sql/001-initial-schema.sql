CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,      -- Логин
    password VARCHAR(255) NOT NULL,       -- Хеш пароля
    full_name VARCHAR(100) NOT NULL,
    role ENUM('customer', 'admin', 'cashier') DEFAULT 'customer',
);

CREATE TABLE performances (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    duration_minutes INT NOT NULL,
    age_rating VARCHAR(10) NOT NULL,
);

CREATE TABLE events (
    id INT PRIMARY KEY AUTO_INCREMENT,
    performance_id INT NOT NULL,
    'start_date' DATE NOT NULL,
    'start_time' TIME NOT NULL,
    FOREIGN KEY (performance_id) REFERENCES performances(id) ON DELETE CASCADE
);

CREATE TABLE seats (
    id INT PRIMARY KEY AUTO_INCREMENT,
    row VARCHAR(10) NOT NULL,
    number VARCHAR(10) NOT NULL,
    seat_type ENUM('standard', 'vip', 'balcony') DEFAULT 'standard',
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE pricing_rules (
    id INT PRIMARY KEY AUTO_INCREMENT,
    performance_id INT,
    seat_type ENUM('standard', 'vip', 'balcony') NOT NULL,
    base_price DECIMAL(10, 2) NOT NULL CHECK (base_price >= 0),
    FOREIGN KEY (performance_id) REFERENCES performances(id) ON DELETE CASCADE,
    UNIQUE KEY unique_pricing_rule (performance_id, seat_type)
);

CREATE TABLE tickets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    seat_id INT NOT NULL,
    user_id INT,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    status ENUM('available', 'reserved', 'sold', 'used') DEFAULT 'available',
    reserved_until TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    purchase_id VARCHAR(255),
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    FOREIGN KEY (seat_id) REFERENCES seats(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    UNIQUE KEY unique_ticket_per_event (event_id, seat_id)
);

