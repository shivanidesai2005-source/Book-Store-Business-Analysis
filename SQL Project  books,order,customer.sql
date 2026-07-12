use project ;

CREATE TABLE BOOKS (
	BOOK_ID SERIAL PRIMARY KEY,
	TITLE VARCHAR(100),
	AUTHOR VARCHAR(100),
	GENRE VARCHAR(50),
	PUBLISHED_YEAR INT,
	PRICE NUMERIC(10, 2),
	STOCK INT
);


CREATE TABLE CUSTOMERS (
	CUSTOMER_ID SERIAL PRIMARY KEY,
	NAME VARCHAR(100),
	EMAIL VARCHAR(100),
	PHONE VARCHAR (20),
	CITY VARCHAR(20),
	COUNTRY VARCHAR(50)
);

CREATE TABLE ORDERS (
	ORDER_ID SERIAL PRIMARY KEY,
	CUSTOMER_ID INT REFERENCES CUSTOMERS (CUSTOMER_ID),
	BOOK_ID INT REFERENCES BOOKS (BOOK_ID),
	ORDER_DATE DATE,
	QUANTITY INT,
	TOTAL_AMOUNT NUMERIC(10, 2)
);

select * from Books;
select * from Customers;
select * from Orders;

# retrive all books in "fiction" genre #
select title , genre from books
where genre = "fiction";

# find books published after the year 1950 #
select * from books
where published_year >= 1950; 

# list all customers from the canada #
select * from customers 
where country = "canada";

select * from customers 
order by country asc;

# show order placed in november 2023 #
select * from orders 
where order_date between "2023-11-01" and "2023-11-30";

# retrive the total stock of books available #
select sum(stock)
from books;

## find the details of the most expensive books##
select title , price   from books
order by price desc limit 1 ;

# show all customers who ordered more than 1 quantity of books  #
select c.name, o.quantity 
from customers c
join orders o
on c.customer_id = o.customer_id 
where quantity > 1 
group by name , quantity ;

# retrive all orders where the total amount exceeds $20 #
select * from orders 
where  total_amount > 20;

# list all genres available in the books table # 
select distinct genre from books;

# find the book with the lowest stock #
select title , stock from books
order by stock asc limit 1 ;

# calculate the total revnue generated from all orders # 
select sum(total_amount) as total_revenue 
from orders ;

## ADVANCED INSIGHTS using query ##

# retrive the total number of books sold for each genre #
select b.genre ,sum(o.quantity)
from books b
join orders o 
on b.book_id = o.book_id 
group by b.genre  ;

# find avg price of books in the "fantasy " genre #
select avg (price)
from books 
where genre = "fantasy";

# list customers who have placed at least 2 orders#
#step 1
select c.name ,o.quantity
from customers c
join orders o
on c.customer_id = o.customer_id 
where quantity = 2;

#step2
select o.customer_id,c.name,count(o.order_id )
from orders o            #table a # 
join customers  c         # table b #
on o.customer_id  = c.customer_id
group by o.customer_id       
having count(order_id)>= 2;

# find the most frequently ordered book # 
select o.order_id , b.title, o.quantity  
from books b
join orders o
on b.book_id = o.order_id
group by o.order_id,b.title,o.quantity 
order by  quantity desc limit 1 ;

# show the top 3 most expensive books of "fantasy "genre#
select *  from books
where genre= "fantasy"
order by price desc limit 3; 

# retrieve the total quantity of books sold by each author # 
select distinct b.author,sum(o.quantity) as total_quantity
from books b
join orders o
on b.book_id = o.book_id 
group by b.author ; 

 
# list the cities where customers who spent over $300 are located #
select distinct c.city ,total_amount
from orders o 
join customers c 
on o.customer_id = c.customer_id
where o.total_amount > 300;

# find the customers who spent the most on orders  #
select c.name , c.customer_id ,sum(o.total_amount) as total_spent
from orders o
join customers c 
on o.customer_id = c.customer_id 
group by c.customer_id, c.name
order by total_spent desc limit 1 ;

# calculate the stock remaining after fulfilling all orders order je aahet tyatun stock available 3 mines karaych # 
select b.book_id,b.title,b.stock,
coalesce(sum(quantity),0),
b.stock - coalesce(sum(quantity),0)
from books b 
left join orders o
on b.book_id=o.book_id
group by b.book_id;

# retrive the customer buys how many books with name and id #
select distinct c.customer_id ,c.name, sum(o.quantity)
from customers as c
join orders as o 
on c.customer_id=o.customer_id
group by customer_id,name
order by customer_id asc;

#_____________________________________________________________________________________________________________________________________________________________________________#
