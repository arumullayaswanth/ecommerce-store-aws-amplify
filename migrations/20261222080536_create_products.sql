-- create products
create table public.products (
  id bigint generated always as identity primary key,
  category text not null,
  name text not null,
  image_url text not null,
  price numeric(10, 2) not null,
  created_at timestamptz not null default now()
);

create index products_category_idx on public.products (category);

alter table public.products enable row level security;

-- The catalog is public and read-only: anyone can read it, nobody can write through the Data API.
create policy "products_select_all" on public.products for select
  to anon, authenticated using (true);

grant select on public.products to anon, authenticated;

insert into public.products (category, name, image_url, price) values
  ('hats', 'Brown Brim', 'https://i.ibb.co/ZYW3VTp/brown-brim.png', 25),
  ('hats', 'Blue Beanie', 'https://i.ibb.co/ypkgK0X/blue-beanie.png', 18),
  ('hats', 'Brown Cowboy', 'https://i.ibb.co/QdJwgmp/brown-cowboy.png', 35),
  ('hats', 'Grey Brim', 'https://i.ibb.co/RjBLWxB/grey-brim.png', 25),
  ('hats', 'Green Beanie', 'https://i.ibb.co/YTjW3vF/green-beanie.png', 18),
  ('hats', 'Palm Tree Cap', 'https://i.ibb.co/rKBDvJX/palm-tree-cap.png', 14),
  ('hats', 'Red Beanie', 'https://i.ibb.co/bLB646Z/red-beanie.png', 18),
  ('hats', 'Wolf Cap', 'https://i.ibb.co/1f2nWMM/wolf-cap.png', 14),
  ('hats', 'Blue Snapback', 'https://i.ibb.co/X2VJP2W/blue-snapback.png', 16),
  ('sneakers', 'Adidas NMD', 'https://i.ibb.co/0s3pdnc/adidas-nmd.png', 220),
  ('sneakers', 'Adidas Yeezy', 'https://i.ibb.co/dJbG1cT/yeezy.png', 280),
  ('sneakers', 'Black Converse', 'https://i.ibb.co/bPmVXyP/black-converse.png', 110),
  ('sneakers', 'Nike White AirForce', 'https://i.ibb.co/1RcFPk0/white-nike-high-tops.png', 160),
  ('sneakers', 'Nike Red High Tops', 'https://i.ibb.co/QcvzydB/nikes-red.png', 160),
  ('sneakers', 'Nike Brown High Tops', 'https://i.ibb.co/fMTV342/nike-brown.png', 160),
  ('sneakers', 'Air Jordan Limited', 'https://i.ibb.co/w4k6Ws9/nike-funky.png', 190),
  ('sneakers', 'Timberlands', 'https://i.ibb.co/Mhh6wBg/timberlands.png', 200),
  ('jackets', 'Black Jean Shearling', 'https://i.ibb.co/XzcwL5s/black-shearling.png', 125),
  ('jackets', 'Blue Jean Jacket', 'https://i.ibb.co/mJS6vz0/blue-jean-jacket.png', 90),
  ('jackets', 'Grey Jean Jacket', 'https://i.ibb.co/N71k1ML/grey-jean-jacket.png', 90),
  ('jackets', 'Brown Shearling', 'https://i.ibb.co/s96FpdP/brown-shearling.png', 165),
  ('jackets', 'Tan Trench', 'https://i.ibb.co/M6hHc3F/brown-trench.png', 185),
  ('womens', 'Blue Tanktop', 'https://i.ibb.co/7CQVJNm/blue-tank.png', 25),
  ('womens', 'Floral Blouse', 'https://i.ibb.co/4W2DGKm/floral-blouse.png', 20),
  ('womens', 'Floral Dress', 'https://i.ibb.co/KV18Ysr/floral-skirt.png', 80),
  ('womens', 'Red Dots Dress', 'https://i.ibb.co/N3BN1bh/red-polka-dot-dress.png', 80),
  ('womens', 'Striped Sweater', 'https://i.ibb.co/KmSkMbH/striped-sweater.png', 45),
  ('womens', 'Yellow Track Suit', 'https://i.ibb.co/v1cvwNf/yellow-track-suit.png', 135),
  ('womens', 'White Blouse', 'https://i.ibb.co/qBcrsJg/white-vest.png', 20),
  ('mens', 'Camo Down Vest', 'https://i.ibb.co/xJS0T3Y/camo-vest.png', 325),
  ('mens', 'Floral T-shirt', 'https://i.ibb.co/qMQ75QZ/floral-shirt.png', 20),
  ('mens', 'Black & White Longsleeve', 'https://i.ibb.co/55z32tw/long-sleeve.png', 25),
  ('mens', 'Pink T-shirt', 'https://i.ibb.co/RvwnBL8/pink-shirt.png', 25),
  ('mens', 'Jean Long Sleeve', 'https://i.ibb.co/VpW4x5t/roll-up-jean-shirt.png', 40),
  ('mens', 'Burgundy T-shirt', 'https://i.ibb.co/mh3VM1f/polka-dot-shirt.png', 25);
