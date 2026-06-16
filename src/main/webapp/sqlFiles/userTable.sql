create database ucsylibrary;

use ucsylibrary;

create table users(
	id int auto_increment,
    	name varchar(50) not null,
    	email varchar(50) not null,
	password varchar(50) not null,
    	contact_no varchar(50),
    	u_role varchar(10) not null default 'user',
    	primary key(id)
);