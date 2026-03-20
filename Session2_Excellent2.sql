create table shop.Users (
                       user_id serial primary key ,
                       user_name varchar(50) unique not null ,
                       user_email varchar(100) unique not null ,
                       user_password varchar(100) not null ,
                       user_role varchar(20) check ( user_role in ('Customer', 'Admin'))
);

create table shop.Categories (
    category_id serial primary key ,
    category_name varchar(100) unique not null
);

create table shop.Products (
    product_id serial primary key ,
    product_name varchar(100) not null ,
    product_price numeric(10, 2) check ( product_price > 0 ),
    product_stock int check ( product_stock >= 0 ),
    category_id int ,
    foreign key (category_id) references categories(category_id)
);
-- create order_status as enum ('Pending', 'Shipped', 'Delivered', 'Cancelled')
create table shop.Orders (
    order_id serial primary key ,
    user_id int ,
    foreign key (user_id) references shop.Users(user_id) ,
    order_date date not null ,
    order_status varchar(20) check ( order_status in ('Pending', 'Shipped', 'Delivered', 'Cancelled') )
    -- status shop.order_status
);

create table shop.OrderDetails (
    order_detail_id serial primary key ,
    order_id int ,
    foreign key (order_id) references shop.Orders(order_id),
    product_id int ,
    foreign key  (product_id) references shop.Products(product_id),
    quantity int check ( quantity > 0 ),
    price_each numeric(10, 2) CHECK (price_each > 0)
);

create table shop.Payments (
    payment_id serial primary key ,
    order_id int ,
    foreign key(order_id) references shop.orders(order_id) ,
    amount numeric(10, 3) CHECK (amount >= 0) ,
    payment_date date not null ,
    method varchar(30) CHECK (method IN ('Credit Card','Momo','Bank Transfer','Cash'))
);