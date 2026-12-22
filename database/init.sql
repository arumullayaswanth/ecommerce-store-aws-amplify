-- Run: psql -U postgres -f database/init.sql
-- Creates the ecommerce_shop database, tables and seed data.

SELECT 'CREATE DATABASE ecommerce_shop' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'ecommerce_shop')\gexec

\connect ecommerce_shop

CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  date TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS categories (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  route_name VARCHAR(40) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS products (
  id SERIAL PRIMARY KEY,
  category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  image_url TEXT NOT NULL,
  price NUMERIC(10, 2)
);

CREATE INDEX IF NOT EXISTS products_category_idx ON products(category_id);

TRUNCATE products, categories RESTART IDENTITY CASCADE;

WITH cat AS (INSERT INTO categories (title, route_name) VALUES ('Hats', 'hats') RETURNING id)
INSERT INTO products (category_id, name, image_url, price)
SELECT cat.id, v.name, v.image_url, v.price FROM cat, (VALUES
  ('Brown Brim', 'https://i.ibb.co/ZYW3VTp/brown-brim.png', 25),
  ('Blue Beanie', 'https://i.ibb.co/ypkgK0X/blue-beanie.png', 18),
  ('Brown Cowboy', 'https://i.ibb.co/QdJwgmp/brown-cowboy.png', 35),
  ('Grey Brim', 'https://i.ibb.co/RjBLWxB/grey-brim.png', 25),
  ('Green Beanie', 'https://i.ibb.co/YTjW3vF/green-beanie.png', 18),
  ('Palm Tree Cap', 'https://i.ibb.co/rKBDvJX/palm-tree-cap.png', 14),
  ('Red Beanie', 'https://i.ibb.co/bLB646Z/red-beanie.png', 18),
  ('Wolf Cap', 'https://i.ibb.co/1f2nWMM/wolf-cap.png', 14),
  ('Blue Snapback', 'https://i.ibb.co/X2VJP2W/blue-snapback.png', 16)
) AS v(name, image_url, price);

WITH cat AS (INSERT INTO categories (title, route_name) VALUES ('Sneakers', 'sneakers') RETURNING id)
INSERT INTO products (category_id, name, image_url, price)
SELECT cat.id, v.name, v.image_url, v.price FROM cat, (VALUES
  ('Adidas NMD', 'https://i.ibb.co/0s3pdnc/adidas-nmd.png', 220),
  ('Adidas Yeezy', 'https://i.ibb.co/dJbG1cT/yeezy.png', 280),
  ('Black Converse', 'https://i.ibb.co/bPmVXyP/black-converse.png', 110),
  ('Nike White AirForce', 'https://i.ibb.co/1RcFPk0/white-nike-high-tops.png', 160),
  ('Nike Red High Tops', 'https://i.ibb.co/QcvzydB/nikes-red.png', 160),
  ('Nike Brown High Tops', 'https://i.ibb.co/fMTV342/nike-brown.png', 160),
  ('Air Jordan Limited', 'https://i.ibb.co/w4k6Ws9/nike-funky.png', 190),
  ('Timberlands', 'https://i.ibb.co/Mhh6wBg/timberlands.png', 200)
) AS v(name, image_url, price);

WITH cat AS (INSERT INTO categories (title, route_name) VALUES ('Jackets', 'jackets') RETURNING id)
INSERT INTO products (category_id, name, image_url, price)
SELECT cat.id, v.name, v.image_url, v.price FROM cat, (VALUES
  ('Black Jean Shearling', 'https://i.ibb.co/XzcwL5s/black-shearling.png', 125),
  ('Blue Jean Jacket', 'https://i.ibb.co/mJS6vz0/blue-jean-jacket.png', 90),
  ('Grey Jean Jacket', 'https://i.ibb.co/N71k1ML/grey-jean-jacket.png', 90),
  ('Brown Shearling', 'https://i.ibb.co/s96FpdP/brown-shearling.png', 165),
  ('Tan Trench', 'https://i.ibb.co/M6hHc3F/brown-trench.png', 185)
) AS v(name, image_url, price);

WITH cat AS (INSERT INTO categories (title, route_name) VALUES ('Womens', 'womens') RETURNING id)
INSERT INTO products (category_id, name, image_url, price)
SELECT cat.id, v.name, v.image_url, v.price FROM cat, (VALUES
  ('Blue Tanktop', 'https://i.ibb.co/7CQVJNm/blue-tank.png', 25),
  ('Floral Blouse', 'https://i.ibb.co/4W2DGKm/floral-blouse.png', 20),
  ('Floral Dress', 'https://i.ibb.co/KV18Ysr/floral-skirt.png', 80),
  ('Red Dots Dress', 'https://i.ibb.co/N3BN1bh/red-polka-dot-dress.png', 80),
  ('Striped Sweater', 'https://i.ibb.co/KmSkMbH/striped-sweater.png', 45),
  ('Yellow Track Suit', 'https://i.ibb.co/v1cvwNf/yellow-track-suit.png', 135),
  ('White Blouse', 'https://i.ibb.co/qBcrsJg/white-vest.png', 20)
) AS v(name, image_url, price);

WITH cat AS (INSERT INTO categories (title, route_name) VALUES ('Mens', 'mens') RETURNING id)
INSERT INTO products (category_id, name, image_url, price)
SELECT cat.id, v.name, v.image_url, v.price FROM cat, (VALUES
  ('Camo Down Vest', 'https://i.ibb.co/xJS0T3Y/camo-vest.png', 325),
  ('Floral T-shirt', 'https://i.ibb.co/qMQ75QZ/floral-shirt.png', 20),
  ('Black & White Longsleeve', 'https://i.ibb.co/55z32tw/long-sleeve.png', 25),
  ('Pink T-shirt', 'https://i.ibb.co/RvwnBL8/pink-shirt.png', 25),
  ('Jean Long Sleeve', 'https://i.ibb.co/VpW4x5t/roll-up-jean-shirt.png', 40),
  ('Burgundy T-shirt', 'https://i.ibb.co/mh3VM1f/polka-dot-shirt.png', 25)
) AS v(name, image_url, price);

