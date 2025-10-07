create table products(
product_id SERIAL primary key,
name VARCHAR(100) not null ,
description text,
price NUMERIC(12,2) not null  check(price >= 0),
stock INT not null check(stock>=0),
created_at TIMESTAMP default CURRENT_TIMESTAMP,
is_active boolean not null 
);


-- Ekleme 
-- INSERT INTO Tablo_adi(kolon1,kolon2,...) values (deger1,deger2,...)

insert into products(name,price,stock,is_active)values('Msi Bravo',25000,25,TRUE);


insert into products(name,price,stock,is_active)VALUES('Iphone 16 pro',85000,10,TRUE),
('Iphone 15 Pro max',75000,25,FALSE),
('Samsung m51', 10000,35,true),
('XIAOMI Red mi note 17 pro', 35000, 25, false),
('MAC BOOK pro m4', 85000, 35,true);


-- SELECT KOLON1, KOLON2, KOLON3,  FROM TABLOADI
-- SELECT * FROM Tabloadı
select * from products;

select 25*89;


select name,price,stock,
created_at,
is_active
from products;
INSERT INTO products(name, description, price, stock, is_active) VALUES
('iPhone 16 Pro',null, 85000.00, 10, TRUE),
('iPhone 15 Pro Max', 'Gelişmiş kamera sistemine sahip önceki nesil amiral gemisi.', 75000.00, 25, FALSE),
('Samsung Galaxy M51', 'Büyük bataryalı, orta segment Android telefon.', 10000.00, 35, TRUE),
('Xiaomi Redmi Note 17 Pro', 'Yüksek performanslı ve uygun fiyatlı orta-üst segment telefon.', 35000.00, 25, FALSE),
('MacBook Pro M4 (14-inch)', null,85000.00, 35, TRUE),
('Sony PlayStation 5 Slim', 'Yeni ve daha ince tasarıma sahip oyun konsolu.', 25000.00, 50, TRUE),
('Dell XPS 13 Plus', 'Modern tasarımlı, premium Windows dizüstü bilgisayarı.', 60000.00, 15, TRUE),
('Logitech G Pro X Superlight 2', 'Profesyonel oyuncular için ultra hafif kablosuz mouse.', 4500.00, 100, TRUE),
('Microsoft Xbox Series X', 'En yeni nesil, yüksek performanslı Microsoft oyun konsolu.', 26500.00, 40, FALSE),
('GoPro HERO 13 Black', 'En son teknolojiye sahip aksiyon kamerası.', 18000.00, 60, TRUE);


select * from products;


-- select kolon1, kolon2,... from tabloadi where koşul

-- <, > , <= , >= , 
-- = EŞİT MİDİR 
-- !=,  <> eşit değil midir 


-- Product id alanı 1 olan ürünü listele.
select * from products where product_id =1;

-- price kolonuna göre fiyatı 10000 den fazla fiyatı olan ürünleri listeleyiniz.
select * from products where price > 10000


-- Aktif olan ürünleri listeleyiniz.
select * from products where is_active = true;

-- Ürün açıklaması olan bütün ürünleri listeleyiniz.
select * from products where description is not null;

-- Ürün açıklaması olmayan bütün ürünleri listeleyiniz.
select * from products where description is null;


-- mantıksal operatörler 
-- NOT, AND , OR 

-- Fiyat aralığı 15000 ile 55000 arasında olan bütün ürünleri listeleyiniz.

select * from products where price > 15000 and price < 50000;

-- Ürün açıklaması alanı olan veya Aktiflik durumu aktif olan ürünleri listeleyiniz.
select * from products where description is not null or is_active =true;

-- 	IN , BETWEEN , LIKE , ILIKE 


-- Fiyatları 85000, 35000, 25000 olan ürünleri listeleyeniz.
select * from products where price  = 85000 or price = 35000 or price = 25000

select * from products where price in (85000,25000,35000);


-- stok miktarları 15 ile 35 arasında olan bütün ürünleri listeleyiniz. 

select * from products where stock between 15 and 35;
select * from products where stock <= 35 and stock >=15;

-- Ürün ismi alanı iP ile başlayan bütün ürünleri listeleyiniz.
select * from products where "name" like 'iP%';

-- Ürün ismi alanında metnin herhangi bir yerinde Pro kelimesi geçen ürünleri listeleyiniz. 
select * from products where name like '%Pro%';


-- Ürün ismi alanı max ile biten ürünleri listele
select * from products where "name" like '%Max';


-- Ürün ismi alanı iP ile başlayan bütün ürünleri listeleyiniz.
select * from products where "name" ilike 'iP%';

-- Ürün ismi alanında metnin herhangi bir yerinde Pro kelimesi geçen ürünleri listeleyiniz. 
select * from products where name ilike '%Pro%';


-- Ürün ismi alanı max ile biten ürünleri listele
select * from products where "name" ilike '%Max';

-- SIRALAMA (ORDER BY)

--select KOLONLAR FROM TABLOADI where koşul ORDER BY KOLON (artan veya azalan)
-- ürün fiyatı 35000 ile 80000 arasındaki ürünleri fiyat kolonuna göre artan bir şekilde sıralayınız. 
select * from products where price between 35000 and 80000 order by price;


-- ürün fiyatı 35000 ile 80000 arasındaki ürünleri fiyat kolonuna göre azalan bir şekilde sıralayınız. 
-- Artan asc (ascending)
-- azalan Desc (Descending )
select * from products where price between 35000 and 80000 order by price desc;

-- ürünleri isim kolonuna göre a dan z ye göre sıralayınız.
select * from products order by "name";


insert into products("name",
price,
stock,
is_active) values('deneme',25000,35,TRUE);

-- Silme operasyonları 
-- DELETE FROM tabloadı where koşul;

delete from products restart identity;



-- TRUNCATE TABLE 
-- TABLONUN İÇİNDEKİ VERİLERİ TAMAMEN BOŞALTMAK İSTERSEK TRUNCATE TABLE  Yöntemini kullanmamız gerekir.

truncate table products restart identity;


delete from products where product_id = 16;
select * from products ;



-- Güncelleme 
-- UPDATE tabloadı set kolon = değer where koşul


update products set name = 'Selamlar', price = 564;


-- id si 2 olan ürünün adını iPhone 16 pro yapınız ve açıklama kısmına çok güzel bir telefon şeklinde değişiklikler yapınız.

update products  set "name" = 'iPhone 16 pro', 
description = 'çok güzel bir telefon'
where product_id = 2;

-- id si 3 olan ürünün adını iPhone 16 pro max yapınız ve açıklama kısmına çok güzel bir telefon şeklinde değişiklikler yapınız.
update products  set "name" = 'iPhone 16 pro max', 
description = 'çok güzel bir telefon'
where product_id = 3;

-- Tüm ürünlerin fiyat değerlerlini  %20 lik kdv li fayat halinde tekrardan güncelleyiniz.
update products set price = price *1.20;

select * from products;


-- Tüm ürünlerin stok miktarlarını 5 azaltarak güncelleyiniz.
update products set stock = stock -5 where stock>5;



-- ALTER TABLE ÖZELLİKLERİ
-- products tablosunda category_name adında bir kolon eklenmesi isteniyor.

alter table products add column category_name VARCHAR(50)

-- category_name alanına default değer atama 
alter table products alter column category_name set default 'kategori'


-- products tablosunun adını Products_tbl
alter table products rename to Products_tbl;

alter table Products_tbl rename to Products;

select *from products;


-- KDV ADında bir tablo ekleyiniz mevcut tüm ürünlerde 20 yazsın
alter table products add column kdv int ;

update products set kdv =20;


insert into products("name",
price,
stock,
is_active) values('deneme2',20000,15,TRUE);

alter table products alter column kdv set default 20;

--kdv kolonu 0 dan küçük değerleri kabul etmemelidir.
alter table products add constraint chk_kdv CHECK(kdv >0);

insert into products("name",
price,
stock,
is_active,kdv) values('deneme3',20000,15,true,-5);


-- products tablosunda kdv ye uygulanan kısıtlamayı kaldırma
alter table products drop constraint chk_kdv

drop table if exists  products 

