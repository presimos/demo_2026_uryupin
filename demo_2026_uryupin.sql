DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS manufacturers CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS pickup_points CASCADE;
DROP TABLE IF EXISTS order_statuses CASCADE;

-- 1. Роли
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Пользователи
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    role_id INT NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    login VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(50) NOT NULL,
    CONSTRAINT fk_users_roles FOREIGN KEY (role_id) 
        REFERENCES roles(id) ON DELETE RESTRICT
);

-- 3. Поставщики
CREATE TABLE suppliers (
    id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL UNIQUE
);

-- 4. Производители
CREATE TABLE manufacturers (
    id SERIAL PRIMARY KEY,
    manufacturer_name VARCHAR(100) NOT NULL UNIQUE
);

-- 5. Категории
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- 6. Товары
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    article VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    unit VARCHAR(20) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    max_discount INT DEFAULT 0 CHECK (max_discount >= 0 AND max_discount <= 100),
    discount INT DEFAULT 0 CHECK (discount >= 0 AND discount <= 100),
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
    description TEXT,
    photo VARCHAR(100),
    supplier_id INT NOT NULL,
    manufacturer_id INT NOT NULL,
    category_id INT NOT NULL,
    CONSTRAINT fk_products_suppliers FOREIGN KEY (supplier_id) 
        REFERENCES suppliers(id) ON DELETE RESTRICT,
    CONSTRAINT fk_products_manufacturers FOREIGN KEY (manufacturer_id) 
        REFERENCES manufacturers(id) ON DELETE RESTRICT,
    CONSTRAINT fk_products_categories FOREIGN KEY (category_id) 
        REFERENCES categories(id) ON DELETE RESTRICT
);

-- 7. Пункты выдачи
CREATE TABLE pickup_points (
    id SERIAL PRIMARY KEY,
    address TEXT NOT NULL
);

-- 8. Статусы заказов
CREATE TABLE order_statuses (
    id SERIAL PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL UNIQUE
);

-- 9. Заказы
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_number INT UNIQUE NOT NULL,
    client_id INT NOT NULL,
    pickup_point_id INT NOT NULL,
    order_date DATE,
    delivery_date DATE,
    pickup_code INT CHECK (pickup_code >= 0),
    status_id INT NOT NULL,
    CONSTRAINT fk_orders_users FOREIGN KEY (client_id) 
        REFERENCES users(id) ON DELETE RESTRICT,
    CONSTRAINT fk_orders_pickup_points FOREIGN KEY (pickup_point_id) 
        REFERENCES pickup_points(id) ON DELETE RESTRICT,
    CONSTRAINT fk_orders_statuses FOREIGN KEY (status_id) 
        REFERENCES order_statuses(id) ON DELETE RESTRICT
);

-- 10. Позиции заказа
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) 
        REFERENCES orders(id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) 
        REFERENCES products(id) ON DELETE RESTRICT,
    CONSTRAINT uq_order_product UNIQUE (order_id, product_id)
);

-- Роли
INSERT INTO roles (role_name) VALUES 
('Администратор'),
('Менеджер'),
('Авторизированный клиент');

-- Статусы заказов
INSERT INTO order_statuses (status_name) VALUES 
('Новый'),
('Завершен');

-- Поставщики
INSERT INTO suppliers (supplier_name) VALUES 
('Kari'),
('Обувь для вас');

-- Производители
INSERT INTO manufacturers (manufacturer_name) VALUES 
('Kari'),
('Marco Tozzi'),
('Рос'),
('Rieker'),
('Alessio Nesca'),
('CROSBY');

-- Категории
INSERT INTO categories (category_name) VALUES 
('Женская обувь'),
('Мужская обувь');

INSERT INTO users (role_id, full_name, login, password) VALUES 
(1, 'Никифорова Весения Николаевна', '94d5ous@gmail.com', 'uzWC67'),
(1, 'Сазонов Руслан Германович', 'uth4iz@mail.com', '2L6KZG'),
(1, 'Одинцов Серафим Артёмович', 'yzls62@outlook.com', 'JlFRCZ'),
(2, 'Степанов Михаил Артёмович', '1diph5e@tutanota.com', '8ntwUp'),
(2, 'Ворсин Петр Евгеньевич', 'tjde7c@yahoo.com', 'YOyhfR'),
(2, 'Старикова Елена Павловна', 'wpmrc3do@tutanota.com', 'RSbvHv'),
(3, 'Михайлюк Анна Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9'),
(3, 'Ситдикова Елена Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos'),
(3, 'Ворсин Петр Евгеньевич', '1qz4kw@mail.com', 'gynQMT'),
(3, 'Старикова Елена Павловна', '4np6se@mail.com', 'AtnDjr');

INSERT INTO pickup_points (address) VALUES 
('420151, г. Лесной, ул. Вишневая, 32'),
('125061, г. Лесной, ул. Подгорная, 8'),
('630370, г. Лесной, ул. Шоссейная, 24'),
('400562, г. Лесной, ул. Зеленая, 32'),
('614510, г. Лесной, ул. Маяковского, 47'),
('410542, г. Лесной, ул. Светлая, 46'),
('620839, г. Лесной, ул. Цветочная, 8'),
('443890, г. Лесной, ул. Коммунистическая, 1'),
('603379, г. Лесной, ул. Спортивная, 46'),
('603721, г. Лесной, ул. Гоголя, 41'),
('410172, г. Лесной, ул. Северная, 13'),
('614611, г. Лесной, ул. Молодежная, 50'),
('454311, г.Лесной, ул. Новая, 19'),
('660007, г.Лесной, ул. Октябрьская, 19'),
('603036, г. Лесной, ул. Садовая, 4'),
('394060, г.Лесной, ул. Фрунзе, 43'),
('410661, г. Лесной, ул. Школьная, 50'),
('625590, г. Лесной, ул. Коммунистическая, 20'),
('625683, г. Лесной, ул. 8 Марта'),
('450983, г.Лесной, ул. Комсомольская, 26'),
('394782, г. Лесной, ул. Чехова, 3'),
('603002, г. Лесной, ул. Дзержинского, 28'),
('450558, г. Лесной, ул. Набережная, 30'),
('344288, г. Лесной, ул. Чехова, 1'),
('614164, г.Лесной,  ул. Степная, 30'),
('394242, г. Лесной, ул. Коммунистическая, 43'),
('660540, г. Лесной, ул. Солнечная, 25'),
('125837, г. Лесной, ул. Шоссейная, 40'),
('125703, г. Лесной, ул. Партизанская, 49'),
('625283, г. Лесной, ул. Победы, 46'),
('614753, г. Лесной, ул. Полевая, 35'),
('426030, г. Лесной, ул. Маяковского, 44'),
('450375, г. Лесной ул. Клубная, 44'),
('625560, г. Лесной, ул. Некрасова, 12'),
('630201, г. Лесной, ул. Комсомольская, 17'),
('190949, г. Лесной, ул. Мичурина, 26');

INSERT INTO products (article, name, unit, price, discount, stock_quantity, description, supplier_id, manufacturer_id, category_id) VALUES 
('А112Т4', 'Ботинки', 'шт.', 4990, 3, 6, 'Женские Ботинки демисезонные kari', 1, 1, 1),
('F635R4', 'Ботинки', 'шт.', 3244, 2, 13, 'Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый', 2, 2, 1),
('H782T5', 'Туфли', 'шт.', 4499, 4, 5, 'Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный', 1, 1, 2),
('G783F5', 'Ботинки', 'шт.', 5900, 2, 8, 'Мужские ботинки Рос-Обувь кожаные с натуральным мехом', 1, 3, 2),
('J384T6', 'Ботинки', 'шт.', 3800, 2, 16, 'B3430/14 Полуботинки мужские Rieker', 2, 4, 2),
('D572U8', 'Кроссовки', 'шт.', 4100, 3, 6, '129615-4 Кроссовки мужские', 2, 3, 2),
('F572H7', 'Туфли', 'шт.', 2700, 2, 14, 'Туфли Marco Tozzi женские летние, размер 39, цвет черный', 1, 2, 1),
('D329H3', 'Полуботинки', 'шт.', 1890, 4, 4, 'Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый', 2, 5, 1),
('B320R5', 'Туфли', 'шт.', 4300, 2, 6, 'Туфли Rieker женские демисезонные, размер 41, цвет коричневый', 1, 4, 1),
('G432E4', 'Туфли', 'шт.', 2800, 3, 15, 'Туфли kari женские TR-YR-413017, размер 37, цвет: черный', 1, 1, 1),
('S213E3', 'Полуботинки', 'шт.', 2156, 3, 6, '407700/01-01 Полуботинки мужские CROSBY', 2, 6, 2),
('E482R4', 'Полуботинки', 'шт.', 1800, 2, 14, 'Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный', 1, 1, 1),
('S634B5', 'Кеды', 'шт.', 5500, 3, 6, 'Кеды Caprice мужские демисезонные, размер 42, цвет черный', 2, 6, 2),
('K345R4', 'Полуботинки', 'шт.', 2100, 2, 3, '407700/01-02 Полуботинки мужские CROSBY', 2, 6, 2),
('O754F4', 'Туфли', 'шт.', 5400, 4, 18, 'Туфли женские демисезонные Rieker артикул 55073-68/37', 2, 4, 1),
('G531F4', 'Ботинки', 'шт.', 6600, 2, 9, 'Ботинки женские зимние ROMER арт. 893167-01 Черный', 1, 1, 1),
('J542F5', 'Тапочки', 'шт.', 500, 3, 12, 'Тапочки мужские Арт.70701-55-67син р.41', 1, 1, 2),
('B431R5', 'Ботинки', 'шт.', 2700, 2, 5, 'Мужские кожаные ботинки/мужские ботинки', 2, 4, 2),
('P764G4', 'Туфли', 'шт.', 6800, 3, 15, 'Туфли женские, ARGO, размер 38', 1, 6, 1),
('C436G5', 'Ботинки', 'шт.', 10200, 2, 9, 'Ботинки женские, ARGO, размер 40', 1, 5, 1),
('F427R5', 'Ботинки', 'шт.', 11800, 4, 11, 'Ботинки на молнии с декоративной пряжкой FRAU', 2, 4, 1),
('N457T5', 'Полуботинки', 'шт.', 4600, 3, 13, 'Полуботинки Ботинки черные зимние, мех', 1, 6, 1),
('D364R4', 'Туфли', 'шт.', 12400, 2, 5, 'Туфли Luiza Belly женские Kate-lazo черные из натуральной замши', 1, 1, 1),
('S326R5', 'Тапочки', 'шт.', 9900, 3, 15, 'Мужские кожаные тапочки "Профиль С.Дали"', 2, 6, 2),
('L754R4', 'Полуботинки', 'шт.', 1700, 2, 7, 'Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный', 1, 1, 1),
('M542T5', 'Кроссовки', 'шт.', 2800, 5, 3, 'Кроссовки мужские TOFA', 2, 4, 2),
('D268G5', 'Туфли', 'шт.', 4399, 3, 12, 'Туфли Rieker женские демисезонные, размер 36, цвет коричневый', 2, 4, 1),
('T324F5', 'Сапоги', 'шт.', 4699, 2, 5, 'Сапоги замша Цвет: синий', 1, 6, 1),
('K358H6', 'Тапочки', 'шт.', 599, 3, 2, 'Тапочки мужские син р.41', 1, 4, 2),
('H535R5', 'Ботинки', 'шт.', 2300, 2, 7, 'Женские Ботинки демисезонные', 2, 4, 1);

INSERT INTO orders (order_number, client_id, pickup_point_id, order_date, delivery_date, pickup_code, status_id) VALUES 
(1, 4, 1, '2025-02-27', '2025-04-20', 901, 2),
(2, 1, 11, '2022-09-28', '2025-04-21', 902, 2),
(3, 2, 2, '2025-03-21', '2025-04-22', 903, 2),
(4, 3, 11, '2025-02-20', '2025-04-23', 904, 2),
(5, 4, 2, '2025-03-17', '2025-04-24', 905, 2),
(6, 1, 15, '2025-03-01', '2025-04-25', 906, 2),
(7, 2, 3, '2025-03-01', '2025-04-26', 907, 2),  -- Исправлена дата 30.02 не существует
(8, 3, 19, '2025-03-31', '2025-04-27', 908, 1),
(9, 4, 5, '2025-04-02', '2025-04-28', 909, 1),
(10, 4, 19, '2025-04-03', '2025-04-29', 910, 1);

-- Заказ 1: А112Т4, 2, F635R4, 2
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(1, (SELECT id FROM products WHERE article = 'А112Т4'), 2),
(1, (SELECT id FROM products WHERE article = 'F635R4'), 2);

-- Заказ 2: H782T5, 1, G783F5, 1
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(2, (SELECT id FROM products WHERE article = 'H782T5'), 1),
(2, (SELECT id FROM products WHERE article = 'G783F5'), 1);

-- Заказ 3: J384T6, 10, D572U8, 10
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(3, (SELECT id FROM products WHERE article = 'J384T6'), 10),
(3, (SELECT id FROM products WHERE article = 'D572U8'), 10);

-- Заказ 4: F572H7, 5, D329H3, 4
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(4, (SELECT id FROM products WHERE article = 'F572H7'), 5),
(4, (SELECT id FROM products WHERE article = 'D329H3'), 4);

-- Заказ 5: А112Т4, 2, F635R4, 2
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(5, (SELECT id FROM products WHERE article = 'А112Т4'), 2),
(5, (SELECT id FROM products WHERE article = 'F635R4'), 2);

-- Заказ 6: H782T5, 1, G783F5, 1
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(6, (SELECT id FROM products WHERE article = 'H782T5'), 1),
(6, (SELECT id FROM products WHERE article = 'G783F5'), 1);

-- Заказ 7: J384T6, 10, D572U8, 10
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(7, (SELECT id FROM products WHERE article = 'J384T6'), 10),
(7, (SELECT id FROM products WHERE article = 'D572U8'), 10);

-- Заказ 8: F572H7, 5, D329H3, 4
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(8, (SELECT id FROM products WHERE article = 'F572H7'), 5),
(8, (SELECT id FROM products WHERE article = 'D329H3'), 4);

-- Заказ 9: B320R5, 5, G432E4, 1
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(9, (SELECT id FROM products WHERE article = 'B320R5'), 5),
(9, (SELECT id FROM products WHERE article = 'G432E4'), 1);

-- Заказ 10: S213E3, 5, E482R4, 5
INSERT INTO order_items (order_id, product_id, quantity) VALUES 
(10, (SELECT id FROM products WHERE article = 'S213E3'), 5),
(10, (SELECT id FROM products WHERE article = 'E482R4'), 5);