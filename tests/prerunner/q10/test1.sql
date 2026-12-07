PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE product_stats(
  pid INT,
  name TEXT,
  yearMonth TEXT,
  view_cnt,
  add_cnt,
  order_cnt
);
INSERT INTO product_stats VALUES (201, 'Smartphone', '2024-10', 1, 1, 1);
INSERT INTO product_stats VALUES (201, 'Smartphone', '2025-05', 0, 0, 1);
INSERT INTO product_stats VALUES (201, 'Smartphone', '2025-06', 1, 1, 1);
INSERT INTO product_stats VALUES (201, 'Smartphone', '2025-07', 2, 2, 2);
INSERT INTO product_stats VALUES (201, 'Smartphone', '2025-08', 6, 9, 2);
INSERT INTO product_stats VALUES (201, 'Smartphone', '2025-09', 7, 11, 2);
INSERT INTO product_stats VALUES (202, 'Laptop', '2025-06', 1, 1, 1);
INSERT INTO product_stats VALUES (202, 'Laptop', '2025-08', 2, 2, 1);
INSERT INTO product_stats VALUES (202, 'Laptop', '2025-09', 2, 1, 1);
INSERT INTO product_stats VALUES (203, 'Tablet', '2025-06', 1, 1, 1);
INSERT INTO product_stats VALUES (203, 'Tablet', '2025-08', 1, 1, 1);
INSERT INTO product_stats VALUES (204, 'Bookcase', '2024-10', 1, 1, 1);
INSERT INTO product_stats VALUES (204, 'Bookcase', '2024-11', 1, 1, 1);
INSERT INTO product_stats VALUES (204, 'Bookcase', '2024-12', 1, 1, 1);
INSERT INTO product_stats VALUES (204, 'Bookcase', '2025-07', 1, 1, 1);
INSERT INTO product_stats VALUES (204, 'Bookcase', '2025-08', 1, 1, 1);
INSERT INTO product_stats VALUES (204, 'Bookcase', '2025-09', 2, 2, 2);
INSERT INTO product_stats VALUES (205, 'Toy Car', '2024-10', 1, 1, 1);
INSERT INTO product_stats VALUES (205, 'Toy Car', '2024-12', 1, 1, 1);
INSERT INTO product_stats VALUES (205, 'Toy Car', '2025-06', 0, 0, 1);
INSERT INTO product_stats VALUES (206, 'Headphones', '2024-10', 1, 1, 1);
INSERT INTO product_stats VALUES (206, 'Headphones', '2024-12', 1, 1, 1);
INSERT INTO product_stats VALUES (206, 'Headphones', '2025-07', 1, 1, 1);
INSERT INTO product_stats VALUES (206, 'Headphones', '2025-08', 2, 2, 2);
INSERT INTO product_stats VALUES (207, 'Smartwatch', '2025-07', 1, 1, 1);
INSERT INTO product_stats VALUES (208, 'Camera', '2025-06', 0, 0, 1);
INSERT INTO product_stats VALUES (208, 'Camera', '2025-07', 1, 1, 1);
INSERT INTO product_stats VALUES (208, 'Camera', '2025-08', 1, 1, 1);
INSERT INTO product_stats VALUES (209, 'Coffee Maker', '2024-11', 1, 1, 1);
INSERT INTO product_stats VALUES (209, 'Coffee Maker', '2024-12', 1, 1, 1);
INSERT INTO product_stats VALUES (209, 'Coffee Maker', '2025-09', 1, 1, 1);
COMMIT;
