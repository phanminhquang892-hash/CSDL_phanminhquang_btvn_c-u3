use minimart;

-- tính tổng số tiền thu được (chỉ completed)
select sum(od.total_price) as tong_doanh_thu
from order_details od
join orders o on od.order_id = o.id
where o.status = 'completed';

-- thống kê số lượng sản phẩm và giá trung bình theo danh mục
select category as ten_danh_muc,
       count(*) as so_luong_sp,
       avg(price) as gia_trung_binh
from products
group by category;

-- khách hàng chi tiêu trên 5000000
select c.full_name as ten_khach,
       sum(od.total_price) as tong_tien
from customers c
join orders o on c.id = o.customer_id
join order_details od on o.id = od.order_id
where o.status = 'completed'
group by c.full_name
having sum(od.total_price) > 500000;

-- sản phẩm có giá cao hơn trung bình toàn hệ thống
select *
from products
where price > (select avg(price) from products);
