 
 	
-- Tạo bảng Danh mục
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO categories (name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

SELECT c.name AS 'Tên danh mục', p.title AS 'Tiêu đề bài viết'
FROM categories c
LEFT JOIN posts p ON c.category_id = p.cat_id;

SELECT title, name 
FROM posts 
LEFT JOIN categories ON posts.cat_id = categories.category_id;

SELECT name, title 
FROM categories 
LEFT JOIN posts ON categories.category_id = posts.cat_id;

SELECT title FROM posts 
WHERE cat_id IS NULL;

SELECT name 
FROM categories
LEFT JOIN posts ON categories.category_id = posts.cat_id
WHERE posts.post_id IS NULL;

SELECT name, COUNT(post_id)
FROM categories
LEFT JOIN posts ON categories.category_id = posts.cat_id
GROUP BY name;

SELECT title, name FROM posts
INNER JOIN categories ON posts.cat_id = categories.category_id
WHERE name LIKE '%Công nghệ%';


