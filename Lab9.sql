CREATE DATABASE AmazonDB;

USE AmazonDB;


CREATE TABLE category(

    categoryID INT PRIMARY KEY AUTO_INCREMENT,
    categoryName VARCHAR(20) NOT NULL CHECK ( CHAR_LENGTH(categoryName) >3)


);

CREATE TABLE product(

    productID INT PRIMARY KEY AUTO_INCREMENT, -- no size
    name VARCHAR(20) NOT NULL CHECK ( CHAR_LENGTH(name)>3 ),
    price DOUBLE NOT NULL CHECK ( price>0 ), -- decimal or double
    categoryID INT NOT NULL, -- it is primary in other table should i write not null?
    FOREIGN KEY (categoryID) REFERENCES category (categoryID)


);


CREATE TABLE merchant(
    merchantID INT PRIMARY KEY AUTO_INCREMENT,
    merchantName VARCHAR(20) NOT NULL UNIQUE CHECK ( CHAR_LENGTH(merchantName) > 3 ),
    totalProductsSold INT NOT NULL DEFAULT 0 CHECK ( totalProductsSold >=0 ) -- نتأكد انه يساوي صفر واذا ما ادخل شي يكون 0

);


CREATE TABLE merchantStock(
    merchantStockID INT PRIMARY KEY AUTO_INCREMENT,
    productID INT NOT NULL , -- primary in another table
    merchantID INT NOT NULL , -- primary in another table
    UNIQUE (productID,merchantID),
    FOREIGN KEY (productID) REFERENCES product (productID),
    FOREIGN KEY (merchantID) REFERENCES merchant (merchantID),
    stock INT NOT NULL CHECK ( stock>=0 )
);

INSERT INTO category ( categoryName)
VALUES ('phones');
SELECT * FROM category;
INSERT INTO category ( categoryName)
VALUES ('Labtop');
SELECT * FROM category;

INSERT INTO product (name, price,categoryID)
VALUES ('iphone',5000,1);
SELECT * FROM product;
INSERT INTO product (name, price,categoryID)
VALUES ('Dell',6000,2);
SELECT * FROM product;

INSERT INTO merchant (merchantName)
VALUES ('Jarir');
SELECT * FROM merchant;
INSERT INTO merchant (merchantName)
VALUES ('Extra');
SELECT * FROM merchant;


INSERT INTO merchantStock (productID, merchantID, stock)
VALUES (1,1,50);
SELECT * FROM merchantstock;


