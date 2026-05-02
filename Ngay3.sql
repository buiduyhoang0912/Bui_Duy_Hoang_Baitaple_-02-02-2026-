-- 1
select t.full_name as ten_giang_vien, count(c.course_id) as so_luong_khoa_hoc
from teachers t
left join courses c 
	on t.teacher_id = c.teacher_id
group by t.teacher_id, t.full_name;

-- 2
select c.course_name as ten_khoa_hoc, count(e.student_id) * c.tuition_fee as tong_doanh_thu
from courses c
left join enrollments e 
	on c.course_id = e.course_id
group by c.course_id, c.course_name, c.tuition_fee;

-- 3 
select s.full_name as ten_sinh_vien,count(e.course_id) as so_luong_mon_hoc
from students s
join enrollments e 
	on s.student_id = e.student_id
group by s.student_id, s.full_name
having count(e.course_id) >= 3;

-- 4 
select c.course_name as ten_khoa_hoc, avg(e.score) as diem_trung_binh
from courses c
join enrollments e
	on c.course_id = e.course_id
group by c.course_id, c.course_name
having avg(e.score) < 5.0;
