-- De 003

create database room_management;
use room_management;

-- CAU 1:
create table users(
	user_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    account_type varchar(50) not null,
    join_date date not null
    );
    
create table auction_items(
	item_id varchar(5) primary key,
    item_name varchar(100) not null unique,
    category varchar(50) not null,
	start_price decimal(15,2) not null,
    end_time datetime not null,
    status varchar(20) not null default 'Active'
);

create table bids(
	bid_id int auto_increment primary key,
    item_id varchar(5) not null,
    user_id varchar(5) not null,
    bid_amount decimal(15,2) not null,
    bid_time datetime not null,
    foreign key (item_id) references auction_items(item_id) on delete cascade,
    foreign key (user_id) references users(user_id)
);

create table winners(
	winner_id int auto_increment primary key,
    item_id varchar(5) not null unique,
    user_id varchar(5) not null,
    final_price decimal(15,2) not null,
    win_date date not null,
    foreign key (item_id) references auction_items(item_id),
	foreign key (user_id) references users(user_id)
);

-- CAU 2:
alter table bids
add constraint unique_item_user unique (item_id, user_id);

-- CAU 3:
insert into users
values ('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
	   ('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
	   ('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
       ('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');
       
insert into auction_items
values ('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
       ('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
       ('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
       ('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');
       
insert into bids
values (1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
       (2, 'I02', 'U02', 16000000, '2025-11-10 10:30:00'),
       (3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
       (4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
	   (5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');
       
-- CAU 4:
update auction_items
set start_price = start_price*11.5
where item_id = 'I01';

-- CAU 5:
update users 
set account_type = 'VIP'
where user_id = 'U02';

-- CAU 6:
delete from bids
where bid_amount < 15000000;

-- CAU 7:
alter table bids
add constraint check_bid_amount check(bid_amount > 0);

-- CAU 9:
alter table users
add location varchar(100) ;

-- CAU 10:
select* from auction_items 
where category = 'Tech' or category = 'Jewelry';

-- CAU 11:
select full_name, email
from users
where full_name like'%a%';

-- CAU 12:
select item_id, item_name, end_time
from auction_items
order by end_time asc;

-- CAU 13:
select*from auction_items
order by start_price desc
limit 3;

-- CAU 14:
select item_name, category
from auction_items
limit 2 offset 1;

-- CAU 15:
update auction_items
set start_price = start_price*0.9
where hour(end_time) < 12;

-- CAU 16:
update users
set full_name = lower(full_name);

-- CAU 17:
delete from auction_items
where status =  'Canceled';

-- CAU 18:
select bid_id, full_name, item_name, bid_amount
from bids
join users on users.user_id = bids.user_id
join auction_items on auction_items.item_id = bids.item_id
where status = 'Active';

-- CAu 19:
select bids.user_id, users.full_name, auction_items.item_name 
from bids
left join auction_items on auction_items.item_id = bids.item_id
left join users on users.user_id = bids.user_id;

-- CAU 20:
select item_id, sum(bid_amount) total_bid
from bids
group by item_id;

-- CAU 21:
select user_id, count(item_id) so_san_pham
from bids 
group by user_id
having count(item_id) > 2 ;

-- CAU 22:
select*from bids
where bid_amount < all (
	select AVG(bid_amount)
    from bids
);
 
 -- CAU 23:
 select full_name, account_type
 from users
 join bids on bids.user_id = users.user_id
 join auction_items on auction_items.item_id = bids.item_id
 where auction_items.item_name = 'Rolex Datejust 1970';
 
 -- CAU 24:
select*from auction_items
where month(end_time) = 11 and year(end_time) = 2025 ;

-- CAu 25:
select bids.item_id, full_name, bids.bid_amount
from bids 
join users on users.user_id = bids.user_id
where bids.bid_amount = (
	select max(bid_amount)
    from bids 
);
