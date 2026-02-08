select department_id,location_id, from hr.departments;
select * from hr.employees;
select employee_id,last_name,salary,12*(salary+100) as salario_anual from hr.employees;
select last_name,job_id,salary,commission_pct from hr.employees;
select first_name||' '||last_name as full_name from hr.employees;
select distinct (department_id) from hr.employees;
select employee_id, last_name,job_id,department_id from hr.employees where department_id=90 and job_id ='AD_VP';
select sysdate from dual;