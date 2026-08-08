use e_commerce;

alter table customers add primary key (customer_id);
alter table products add primary key (product_id);
alter table orders add primary key (order_id);
alter table order_items add primary key (order_item_id);

alter table orders
add constraint fk_orders_customer
foreign key(customer_id) references customers(customer_id);

alter table order_items
add constraint fk_items_order
foreign key(order_id) references orders(order_id);

alter table order_items
add constraint fk_items_product
foreign key(product_id) references products(product_id);

alter table products
add constraint chk_price check (price > 0);

alter table products
add constraint chk_stock check (stock >= 0);

alter table orders
add constraint chk_total check (total_amount >= 0);

alter table order_items
add constraint chk_quantity check (quantity > 0);

alter table order_items
add constraint chk_selling_price check (selling_price > 0);

alter table customers
add constraint uq_customer_email unique (email);

create index idx_customer_city
on customers(city);

create index idx_product_category
on products(category);

create index idx_order_date
on orders(order_date);

create index idx_order_customer
on orders(customer_id);

update products
set price = price * 1.10
where category = 'Electronics';

select * from customers
where customer_id not in (select customer_id from orders);

delete from customers
where customer_id not in(select customer_id from orders);

update products p
join order_items oi
on p.product_id = oi.product_id
set p.stock = p.stock - oi.quantity
where p.stock >= oi.quantity;