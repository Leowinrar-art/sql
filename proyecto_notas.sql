create database notas_leo default character set  utf8;

use notas_leo;

create table estudiantes (

    id_est int not null primary key auto_increment,
    ced_est varchar (20) not null,
    nom_est varchar (20) not null,
    ape_est varchar (20)  not null,
    est_est varchar (1) not null

)engine=innodb;

create table profesores (

    id_pro int not null primary key auto_increment,
    ced_pro varchar (20) not null,
    nom_pro varchar (20) not null,
    ape_pro varchar (20)  not null,
    est_pro varchar (1) not null
)engine=innodb;


create table materias (

    id_mat int not null primary key auto_increment,
    nom_mat varchar (20) not null,
    fky_pro int not null,
    est_mat int not null,
    

foreign key (fky_pro) references profesores (id_pro) on delete restrict on update cascade
) engine=innodb;

create table inscripciones (
    id_ins int not null primary key auto_increment,
    fky_est int not null,
    fky_mat int not null,
    fecha_ins date not null,
    foreign key (fky_est) references estudiantes (id_est) on delete cascade,
    foreign key (fky_mat) references materias (id_mat) on delete cascade
) engine=innodb;

create table notas (
    id_nota int not null primary key auto_increment,
    fky_est int not null,
    fky_mat int not null,
    calificacion decimal(4,2) not null, 
    periodo varchar(10) not null,       
    foreign key (fky_est) references estudiantes (id_est) on delete cascade,
    foreign key (fky_mat) references materias (id_mat) on delete cascade
) engine=innodb;