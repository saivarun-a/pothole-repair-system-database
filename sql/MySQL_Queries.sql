use pothole_repair_systsem;

#1 Simple Query
# Retrieve all the details of contractor
select * from contractor;

#2 Aggregate Query
# Retrieve lowest amount that needs to be paid to company_id = 3201
select company_id, min(bill_amount) as lowest_amount_3201 
from pays_contractor 
where company_id=3201;

#3 Inner Join
# Retrieve user's name pothole_id and department_id
select u.name, p.pothole_id, p.department_id
from user u, pothole_complaint p
where u.username = p.username;

#4 Nested Query
# Retrieve lowest amount that needs to be paid to any contractor
select company_id, department_id, bill_amount as lowest_amount_overall 
from pays_contractor 
where bill_amount =
				(select min(bill_amount) from pays_contractor);
                
#5 Correlated Query
# Retrieve department_id, state, engineer_id, amount where amount is greater than average amount of that particular department
select d.department_id, d.state, e.engineer_id, e.company_name, p.amount
from road_transportation_department d, pays p, engineer e
where p.amount >
			(select avg(amount)
            from pays p1
            where d.department_id = p1.department_id)
	and p.department_id = d.department_id
    and p.engineer_id = e.engineer_id;


#6 EXISTS
# Retrieve engineer_id, company_name who have submitted a report as both inspection and quality engineer
select distinct e.engineer_id, e.company_name
from engineer e
where exists(
  select *
  from quality_report qr
  where qr.engineer_id = e.engineer_id
) and exists (
  select *
  from inspection_report ir
  WHERE ir.engineer_id = e.engineer_id
);

#7 ALL/ANY
# Retrieve engineer_id, company_name who have submitted a quality report with rating 5
select e.engineer_id, e.company_name
from engineer e
where 5 = any(
  select qr.rating
  from quality_report qr
  where e.engineer_id = qr.engineer_id
);

#8 Subquery in select
# Retrieve department_id and total amount that the department need to pay to its contractor
select d.department_id, 
	(select sum(bill_amount) 
    from pays_contractor p 
    where d.department_id = p.department_id) as total_amount 
from road_transportation_department d;

