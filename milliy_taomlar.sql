create database milliy_taomlar;
use milliy_taomlar;
create table Customer(
	id int primary key auto_increment,
    phone_number varchar(15),
    total_purchase int
);
insert into Customer (phone_number, total_purchase) values ("+998(90)7202810", 0);
create table Staff(
	id int primary key auto_increment,
    first_name varchar(20),
    last_name varchar(20),
    gender varchar(6),
    phone_number varchar(15),
    position varchar(30),
    salary int,
    hire_date datetime
);
update Staff set position = 'CHief';
create table Orders(
	id int primary key auto_increment,
    customer_id int,
    foreign key (customer_id) references Customer(id),
    staff_id int,
    foreign key (staff_id) references Staff(id),
    total_price int,
    ordered_date datetime
);
create table Category(
	id int primary key auto_increment,
	`name` varchar(30)
);
create table Product(
	id int primary key auto_increment,
    category_id int,
    foreign key (category_id) references Category(id),
	`name` varchar(20),
    price int,
    quantity int,
	is_available boolean
);
create table Meal(
	id int primary key auto_increment,
    category_id int,
    foreign key (category_id) references Category(id),
	`name` varchar(20),
    price int
);
create table OrderProduct(
	id int primary key auto_increment,
    order_id int,
    foreign key (order_id) references Orders(id),
    product_id int,
    foreign key (product_id) references Product(id),
    quantity int
);
create table OrderMeal(
	id int primary key auto_increment,
    order_id int,
    foreign key (order_id) references Orders(id),
    meal_id int,
    foreign key (meal_id) references Meal(id),
    quantity int
);