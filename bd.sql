DROP DATABASE IF EXISTS cadastropessoa;
CREATE DATABASE cadastropessoa;

use cadastropessoa;

CREATE TABLE pessoa (
  cpf char(14) NOT NULL PRIMARY KEY,
  nome varchar(100) NULL,
  contato char(11) NULL
);

insert into pessoa (cpf, nome, contato) values('09274618762538','Pedro','20974628193');

create table agenda(
  cod int primary key auto_increment,
  cpf char(14) not null,
  foreign key (cpf) references pessoa(cpf),
  data date not null,
  descricao varchar(100) not null
);

alter table pessoa add senha varchar(20) not null;

select*from agenda;
select*from pessoa