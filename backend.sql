CREATE TABLE users(
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    city VARCHAR(100)
);

CREATE TABLE schools(
    id INT AUTO_INCREMENT PRIMARY KEY,
    school_code VARCHAR(50) UNIQUE,
    name VARCHAR(200) NOT NULL,
    board VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    fees_range ENUM('below50k','50k-1L','above1L'),
    rating TINYINT CHECK(rating BETWEEN 1 AND 5),
    description TEXT,
    image_url VARCHAR(255),
    website VARCHAR(255),
    address VARCHAR(255)
);

CREATE TABLE favorites(
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    school_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(id),
    FOREIGN KEY(school_id) REFERENCES schools(id)
);

CREATE TABLE reviews(
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    school_id INT,
    rating TINYINT CHECK(rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(id),
    FOREIGN KEY(school_id) REFERENCES schools(id)
);
