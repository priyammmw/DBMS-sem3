-- 1. Transactions and Savepoints
-- Book a new appointment for patient Sanjay (patient_id 5) with Dr. Rao
-- (doctor_id 4) on 2026-08-03 at 14:00:00, using a transaction with a
-- savepoint, as follows:

-- 1. Start a transaction.
-- 2. Insert the new appointment: appointment_id = 705, patient_id = 5,
--    doctor_id = 4, appointment_date = 2026-08-03, appointment_time = 14:00:00,
--    status = Scheduled.
-- 3. Set a savepoint named after_booking.
-- 4. By mistake, update appointment 705's status to Completed - the
--    appointment has not happened yet, so this is the wrong value, even
--    though it is a value the table allows.
-- 5. Roll back to the savepoint after_booking. This undoes only the mistaken
--    update, keeping the original insert intact.
-- 6. Commit the transaction.

-- Write the full sequence of statements. After your script runs, appointment
-- 705 must exist with status Scheduled - not Completed.

start transaction;

insert into appointment(appointment_id, patient_id, doctor_id, appointment_date, appointment_time, status)
values(705, 5, 4, '2026-08-03', '14:00:00', 'Scheduled');

savepoint after_booking;

update appointment set status = 'Completed' where appointment_id = 705;

rollback to savepoint after_booking;

commit;
select * from appointment where appointment_id = 705;