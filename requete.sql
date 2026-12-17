#defi_sql

#challenge1
select
d.id_devise,
d.nom as equipment,
d.etat,
l.adresse
from Devices d
join location l on d.id_location = l.id_location
where l.nom = 'usine casablanca'

#challeng2
select 
s.nom as sensor_name, 
s.type,
d.numero, 
d.etat, 
d.nom as nom_equipment 
from Sensors s 
join Devices d on d.id_devise = s.id_devise 
where d.nom = 'ESP32-A1';

#challenge3
select
g.nom as name_groupe,
g.description,
d.nom as equipment
from Groupes g 
join groupetodevice gtd on gtd.id_groupe = g.id_groupe 
join Devices d on d.id_devise = gtd.id_devise 
where g.nom = 'production';

#challenge4
select 
d.nom as equipment_name,
d.etat as equipment_etat,
d.numero as numero,
count(gtd.id_groupe) as repition
from Devices d 
join groupetodevice gtd on gtd.id_devise = d.id_devise
group by d.nom,d.etat,d.numero
having count(gtd.id_groupe)>1;

#challenge5
select
s.nom as sensors,
s.type as sensors_type,
avg(m.valeur) as moyenne 
from Sensors s  
join Measurements m on m.id_sensors = s.id_sensors 
group by s.nom, s.type;

#challenge6
select
s.nom as sensors,
s.type as type_sensor,
MAX(m.valeur) as valeur_max 
from Sensors s 
join Measurements m on m.id_sensors = s.id_sensors 
group by s.nom, s.type 
order by Max(valeur) DESC 
LIMIT 1;

#challenge7
select
l.nom as lieu,
l.adresse, 
count(d.id_location) as Nombre_de_device 
from location l  
join Devices d on d.id_location = l.id_location 
group by l.nom,l.adresse;

#challenge8
select  
s.nom as sensor_name,
s.type as type_sensor,
m.valeur from Sensors s 
join Measurements m on m.id_sensors = s.id_sensors 
where m.id_Measurements in ( 
    select max(id_measurements) 
    from Measurements 
    group by id_sensors
    );
#challenge9
select 
l.nom as lieu, l.adresse ,count(d.id_location) 
from location l 
join Devices d on d.id_location = l.id_location
group by l.nom,l.adresse
order by count(d.id_location) DESC
limit 1;

#challenge10
select
d.nom as equipement,
d.etat ,count(m.valeur)
from Devices d
join Sensors s on s.id_devise = d.id_devise
join Measurements m on s.id_sensors = m.id_sensors
group by d.nom,d.etat;