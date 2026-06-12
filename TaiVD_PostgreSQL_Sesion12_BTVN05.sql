create database session12;

create schema btvn05;

set search_path to btvn05;

-- 1. tạo bảng employees
create table employees
(
    emp_id   serial primary key,
    name     varchar(50),
    position varchar(50)
);

insert into employees (name, position)
values ('nguyễn văn a', 'nhân viên bán hàng');

-- 2. tạo bảng employee_log
create table employee_log
(
    log_id      serial primary key,
    emp_name    varchar(50),
    action_time timestamp
);

--3. Viết TRIGGER AFTER UPDATE để ghi log khi thông tin nhân viên thay đổi
create or replace function log_employee_change()
    returns trigger
    language plpgsql
as
$$
begin
    insert into employee_log(emp_name, action_time)
    values (new.name, now());

    return new;

end;
$$;

create or replace trigger trg_log_emoployee_change
    after update
    on employees
    for each row
execute function log_employee_change();

--4. Thực hiện UPDATE và kiểm tra bảng employee_log
update employees
set name='Tài đẹp trai'
where emp_id = 1;

select *
from employees;

select *
from employee_log;