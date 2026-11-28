-- 1. Window Function
-- Rank students by marks within each course, highest first. Students with
-- identical marks in the same course must receive the same rank, and the next
-- rank must be skipped. Show course_id, student_id, marks and course_rank.
-- Sort by course_id, then course_rank, then student_id.

select course_id, student_id, marks, rank()over(
  partition by course_id
  order by marks desc
) as course_rank from exam order by course_id, course_rank, student_id;

-- 2. CTE Report
-- Using a WITH clause containing at least three CTEs, build one row per course
-- that has exam records, showing:

--   total_students   - how many students appeared
--   above_avg_count  - how many scored strictly above that course's own average;
--                      show 0 if none did
--   pass_percentage  - the percentage scoring 40 or above, rounded to two
--                      decimal places

-- Sort by course_id.


with avg_marks as(
  select course_id, avg(marks) as avg_mark from exam group by course_id
),

above_avg as (
  select a.course_id, count(e.student_id) as above_avg_count
  from avg_marks a left join exam e on a.course_id = e.course_id
  and e.marks > a.avg_mark
  group by a.course_id
),
pass as(
  select course_id,
  count(*) as total_students,
  sum( case when marks >= 40 then 1 else 0 end) as passed
  from exam group by course_id
)

select p.course_id,
p.total_students, a.above_avg_count,
100.0 * p.passed / p.total_students as pass_percentage
from pass p 
join above_avg a on p.course_id = a.course_id
order by p.course_id;