insert into sakila.customer(store_id,first_name,last_name,email,address_id)
values(2,'ANNA','HILL','ANNA.HILL@sakilacustomer.org',5);
set sql_safe_updates = 0;
update sakila.customer
set email = 'JENNIFER.DAVIS@sakilacustomer.com'
where first_name = 'JENNIFER';
update sakila.customer
set active = 0
where customer_id = 25;
/* Trong nhiều hệ thống kinh doanh, soft delete (đánh dấu không hoạt động)
 thường được ưu tiên hơn hard delete (xóa vĩnh viễn) vì các lý do quan trọng sau:
1. Bảo vệ dữ liệu phục vụ kiểm tra và truy vết (audit trail)
Soft delete cho phép giữ lại lịch sử giao dịch, lịch sử khách hàng hoặc thao tác của
nhân viên để phục vụ kiểm toán, điều tra gian lận, hoặc đối chiếu khi có tranh chấp.
Xóa vĩnh viễn khiến thông tin này biến mất hoàn toàn.
2. Phân tích dữ liệu và dự báo chính xác hơn: Dữ liệu đã “ngừng hoạt động” vẫn hữu ích
cho phân tích xu hướng: ví dụ khách hàng từng mua nhưng rời bỏ, sản phẩm từng tồn tại
nhưng ngừng kinh doanh, hoặc nhân viên đã nghỉ việc. Nếu hard delete, dữ liệu bị mất
 → phân tích sai lệch.
3. An toàn và khả năng khôi phục: Soft delete giúp dễ dàng khôi phục bản ghi nếu xóa
nhầm — điều rất quan trọng trong vận hành thực tế. Hard delete thì không thể hoặc rất khó khôi phục.