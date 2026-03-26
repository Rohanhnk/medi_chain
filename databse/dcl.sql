

select user, host from mysql.user;
 
create user 'medichain_admin'@'localhost' identified by 'Admin';
create user 'medichain_doctor'@'localhost' identified by 'Doctor';
create user 'medichain_patient'@'localhost' identified by 'Patient';
 
 
grant all privileges on medichain.* to 'medichain_admin'@'localhost' with grant option;
 
grant select on medichain.patients to 'medichain_doctor'@'localhost';
grant select on medichain.doctors to 'medichain_doctor'@'localhost';
grant select on medichain.prescriptions to 'medichain_doctor'@'localhost';
grant select on medichain.daily_vitals_log to 'medichain_doctor'@'localhost';
grant select on medichain.side_effects_log to 'medichain_doctor'@'localhost';
grant select on medichain.alerts to 'medichain_doctor'@'localhost';
grant select on medichain.vitals_reference to 'medichain_doctor'@'localhost';
 
grant insert, update on medichain.prescriptions to 'medichain_doctor'@'localhost';
grant update (is_read) on medichain.alerts to 'medichain_doctor'@'localhost';
grant update (action_taken, resolved) on medichain.side_effects_log to 'medichain_doctor'@'localhost';
 
 
grant insert on medichain.daily_vitals_log to 'medichain_patient'@'localhost';
 
grant select on medichain.daily_vitals_log to 'medichain_patient'@'localhost';
grant select on medichain.prescriptions to 'medichain_patient'@'localhost';
grant select on medichain.alerts to 'medichain_patient'@'localhost';
 
 
 
grant insert on medichain.side_effects_log to 'medichain_patient'@'localhost';
grant select on medichain.side_effects_log to 'medichain_patient'@'localhost';
 
-- patients can acknowledge their own alerts
grant update (is_read) on medichain.alerts to 'medichain_patient'@localhost;