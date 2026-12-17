-- QueryWise sample database: a small online shop.
-- Only primary keys are indexed on purpose. Foreign keys in PostgreSQL do NOT
-- get an index automatically, so joins and filters on them start out slow.


CREATE TABLE customers (
    id          integer PRIMARY KEY,
    email       text        NOT NULL,
    full_name   text        NOT NULL,
    country     text        NOT NULL,
    created_at  timestamptz NOT NULL
);

CREATE TABLE products (
    id        integer PRIMARY KEY,
    name      text          NOT NULL,
    category  text          NOT NULL,
    price     numeric(10,2) NOT NULL
);

CREATE TABLE orders (
    id           integer PRIMARY KEY,
    customer_id  integer       NOT NULL,
    status       text          NOT NULL,
    created_at   timestamptz   NOT NULL,
    total        numeric(12,2) NOT NULL
);

CREATE TABLE order_items (
    id          bigint PRIMARY KEY,
    order_id    integer       NOT NULL,
    product_id  integer       NOT NULL,
    quantity    integer       NOT NULL,
    unit_price  numeric(10,2) NOT NULL
);
-- Fills the shop schema with synthetic data. 20000, 2000,
-- 100000 and 300000 are replaced by scripts/seed.py according to --scale.
SELECT setseed(0.42);

INSERT INTO customers (id, email, full_name, country, created_at)
SELECT g,
       'user' || g || '@' || (ARRAY['gmail.com','yahoo.com','outlook.com','example.org'])[1 + g % 4],
       (ARRAY['Asha','Ravi','Mei','Lucas','Sara','Omar','Ana','Kenji','Priya','Liam'])[1 + g % 10]
         || ' ' ||
       (ARRAY['Sharma','Chen','Silva','Khan','Smith','Tanaka','Garcia','Iyer','Brown','Kim'])[1 + (g / 10) % 10],
       (ARRAY['IN','US','BR','JP','DE','GB','FR','CA','AU','SG'])[1 + floor(random() * 10)::int],
       now() - (random() * interval '1000 days')
FROM generate_series(1, 20000) g;

INSERT INTO products (id, name, category, price)
SELECT g,
       'Product ' || g,
       (ARRAY['books','electronics','toys','garden','kitchen','sports','beauty','music'])[1 + g % 8],
       round((5 + random() * 495)::numeric, 2)
FROM generate_series(1, 2000) g;

INSERT INTO orders (id, customer_id, status, created_at, total)
SELECT g,
       1 + floor(random() * 20000)::int,
       CASE WHEN r < 0.80 THEN 'delivered'
            WHEN r < 0.90 THEN 'shipped'
            WHEN r < 0.97 THEN 'pending'
            ELSE 'cancelled' END,
       now() - (random() * interval '730 days'),
       round((10 + random() * 990)::numeric, 2)
FROM (SELECT g, random() AS r FROM generate_series(1, 100000) g) s;

INSERT INTO order_items (id, order_id, product_id, quantity, unit_price)
SELECT g,
       1 + floor(random() * 100000)::int,
       1 + floor(random() * 2000)::int,
       1 + floor(random() * 4)::int,
       round((5 + random() * 495)::numeric, 2)
FROM generate_series(1, 300000) g;


ANALYZE customers;
ANALYZE products;
ANALYZE orders;
ANALYZE order_items;
