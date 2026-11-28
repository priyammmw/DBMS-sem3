-- 1. Stored Procedures for Patient Registration and Treatment
-- Write two procedures.

-- register_patient(p_id, p_name, p_age, p_contact)
--   Inserts one row into patient using the four given values.

-- enter_treatment(a_id, t_id, diag, t_date, presc_id, med, dose)
--   Inserts one row into treatment (treatment_id = t_id, appointment_id =
--   a_id, diagnosis = diag, treatment_date = t_date), then inserts one row
--   into prescription (prescription_id = presc_id, treatment_id = t_id,
--   medicine = med, dosage = dose) - both in the same call.

-- Then call both procedures with these values:

--   register_patient: p_id = 7, p_name = Neha, p_age = 38,
--                      p_contact = 9990007777

--   enter_treatment: a_id = 701, t_id = 802, diag = Seasonal allergy,
--                     t_date = 2026-08-01, presc_id = 902,
--                     med = Cetirizine, dose = 10mg once daily


create or replace procedure register_patient(
  p_id int,
  p_name varchar(100),
  p_age int,
  p_contact varchar(15)
  
)

language plpgsql as $$ begin insert into patient(patient_id, name, age, contact)
values(p_id, p_name, p_age, p_contact);
end;
$$;

create or replace procedure enter_treatment(
  a_id int,
  t_id int, 
  diag varchar(200),
  t_date date,
  presc_id int,
  med varchar(100),
  dose varchar(50)
)

language plpgsql
as $$ begin
insert into treatment(treatment_id, appointment_id, diagnosis, treatment_date)
values(t_id, a_id, diag, t_date);

insert into prescription(prescription_id, treatment_id, medicine, dosage)
values(presc_id, t_id, med, dose);
end;
$$;
call register_patient(7,'Neha',38,'9990007777');
call enter_treatment(701,802,'Seasonal allergy','2026-08-01',902,'Cetirizine','10mg once daily');