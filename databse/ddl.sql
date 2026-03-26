create database medichain;
use medichain;
 
create table doctors(
doctor_id int auto_increment primary key,
full_name varchar(100) not null,
specialisation enum('Diabetologist','Cardiologist','General Physician','Hypertension Specialist') not null,
email varchar(100) not null unique,
phone char(10) not null,
license_number varchar(50) not null unique,
created_at timestamp default current_timestamp
);
 
create table patients(
patient_id int auto_increment primary key,
full_name varchar(100) not null,
dob date not null,
gender enum ("Male","Female","Other") not null,
email varchar(100) not null unique,
phone char(10) not null,
address text,
condition_type set("Diabetes Type 1","Diabetes Type 2","Hypertension","Heart Disease") not null,
doctor_id int not null,
registered_at timestamp default current_timestamp,
 
foreign key(doctor_id) references doctors(doctor_id)
on update cascade on delete restrict);
 
create table prescriptions(
prescription_id int auto_increment primary key,
patient_id int not null,
doctor_id int not null,
drug_name varchar(100) not null,
dosage_mg decimal(8,2) not null,
frequency enum('Once daily','Twice daily','Thrice daily','Every 8 hrs','As needed')
not null,
route enum('Oral', 'Injection','Topical','Inhaled') default  'Oral',
start_date date not null,
end_date date,
notes text,
is_active int default 1,
created_at timestamp default current_timestamp,

foreign key(patient_id) references patients(patient_id)
on update cascade on delete cascade,
 
foreign key(doctor_id) references doctors(doctor_id) on update cascade on delete restrict,

check(end_date is null or end_date>= start_date)
);
 
 
create table vitals_reference (
    ref_id int auto_increment primary key,
    condition_name varchar(100) not null,       
    vital_name  varchar(100) not null,       
    unit  varchar(20) not null,       
    normal_min decimal(8,2) not null,
    normal_max decimal(8,2) not null,
    critical_low decimal(8,2),                  
    critical_high decimal(8,2),                  
    description text,
 
    
);
 
 create table daily_vitals_log (
    log_id int auto_increment primary key,
    patient_id int not null,
    log_date date not null,
    log_time time not null,
    blood_sugar_fasting decimal(6,2),                  
    blood_sugar_postmeal decimal(6,2),             
    bp_systolic int,                     
    bp_diastolic int,                     
    heart_rate int,                      
  
    weight_kg decimal(5,2),
    notes text,
    logged_at timestamp default current_timestamp,
 
    
        foreign key (patient_id) references patients(patient_id)
        on update cascade on delete cascade,
 
    unique (patient_id, log_date, log_time)
);
 
 
create table side_effects_log (
    side_effect_id int auto_increment primary key,
    patient_id int not null,
    prescription_id int not null,
    reported_date date not null,
    symptom varchar(200) not null,      
    severity enum('mild','moderate','severe') not null,
    action_taken text,                          
    resolved int default 0,     
    created_at timestamp default current_timestamp,
 
    
        foreign key (patient_id) references patients(patient_id)
        on update cascade on delete cascade,
 
   
        foreign key (prescription_id) references prescriptions(prescription_id)
        on update cascade on delete cascade
);
 
 
create table alerts (
    alert_id int auto_increment primary key,
    patient_id int not null,
    log_id int not null,           
    vital_name varchar(100) not null,           
    recorded_value decimal(8,2) not null,
    threshold_value decimal(8,2) not null,
    breach_type enum('high','low','critical_high','critical_low') not null,
    alert_message text not null,
    is_read int default 0,
    created_at timestamp default current_timestamp,
 
    
        foreign key (patient_id) references patients(patient_id)
        on update cascade on delete cascade,
 
   
        foreign key (log_id) references daily_vitals_log(log_id)
        on update cascade on delete cascade
);
 
show tables;
 
 

 
 
 