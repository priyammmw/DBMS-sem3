-- 1. Cursor-Based Doctor Appointment Summary · 5 marks
-- Write a function doctor_appointment_summary(doc_id) that uses an explicit
-- cursor to loop through every appointment belonging to the given doctor, and
-- returns one row per appointment with these columns:

--   patient_name - the patient's name
--   appt_date    - the appointment date
--   appt_status  - the appointment status
--   diagnosis    - the diagnosis from treatment, if one exists; otherwise the
--                  text 'Not yet treated'

-- You must use an actual CURSOR with OPEN / FETCH / a loop / CLOSE inside the
-- function body - do not just write a plain SELECT and skip the cursor.

-- Test it by calling:
--   SELECT * FROM doctor_appointment_summary(2) ORDER BY appt_date;


create or replace function doctor_appointment_summary(doc_id int)
returns table(
  patient_name varchar,
  appt_date date,
  appt_status varchar,
  diagnosis varchar
)
language plpgsql as $$
declare
cur cursor for select p.name, a.appointment_date, a.status, t.diagnosis 
from appointment a join patient p on p.patient_id = a.patient_id
left join treatment t on t.appointment_id = a.appointment_id
where a.doctor_id = doc_id;
rec record;
 begin
open cur;
loop
fetch cur into rec;
exit when not found;
patient_name := rec.name;
appt_date := rec.appointment_date;
appt_status := rec.status;
diagnosis := COALESCE(rec.diagnosis, 'Not yet treated');
return next;
end loop;
close cur;
end;
$$;

select * from doctor_appointment_summary(2) order by appt_date;

-- 2. Status Change Audit Trigger
-- Write a trigger (and the function it calls) that fires after an UPDATE on
-- appointment, and - only when the status column actually changes - inserts
-- one row into appointment_log recording the appointment_id, the old status
-- and the new status.

-- You do not need to create appointment_log yourself; it already exists,
-- empty, with columns log_id, appointment_id, old_status, new_status,
-- changed_at.

-- Name your trigger function log_status_change and your trigger
-- trg_status_audit.


create or replace function log_status_change()
returns trigger as $$
begin
if new.status is distinct from old.status then insert into appointment_log(appointment_id, old_status, new_status)
values(old.appointment_id, old.status, new.status);
end if;
return new;
end;
$$ language plpgsql;
create trigger trg_status_audit after update on appointment for each row execute function log_status_change();