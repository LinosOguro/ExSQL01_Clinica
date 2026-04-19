create database clinica

use clinica

drop table if exists Paciente
create table Paciente (
    Num_Beneficiario integer not null,
    Nome varchar(100) not null,
    Logradouro varchar(200) not null, 
    Numero integer not null, 
    CEP char(8) not null,
    Complemento varchar(255) not null, 
    Telefone varchar(11) not null,
    primary key (Num_Beneficiario)
)

drop table if exists Especialidade
create table Especialidade (
    Id integer not null,
    Especialidade varchar(100) not null
    primary key (Id)
)

drop table if exists Medico
create table Medico (
    Codigo integer not null,
    Nome varchar(100) not null,
    Logradouro varchar(200) not null,
    Numero integer not null,
    CEP char(8) not null,
    Complemento varchar(255) not null,
    Contato varchar(11) not null,
    Especialidade_Id integer not null
    primary key (Codigo)
    foreign key (Especialidade_Id) references Especialidade (Id)
)

drop table if exists Consulta
create table Consulta (
    PacienteNum_Beneficiario integer not null,
    MedicoCodigo integer not null,
    Data_hora datetime not null, -- Muda para datetime. timestamp dá erro no insert
    Observacao varchar(255) not null,
    primary key (Data_hora),
    foreign key (PacienteNum_Beneficiario) references Paciente (Num_Beneficiario),
    foreign key (MedicoCodigo) references Medico (Codigo)
)

insert into Paciente (Num_Beneficiario, Nome, Logradouro, Numero, CEP, Complemento, Telefone)
values
(99901, 'Washington Silva', 'R. Anhaia', 150, '02345000', 'Casa', '922229999'),
(99902, 'Luis Ricardo', 'R. Voluntários da Pátria', 2251, '03254010', 'Bloco B. Apto 25', '923450987'),
(99903, 'Maria Elisa', 'Av. Águia de Haia', 1188, '06987020', 'Apto 1208', '912348765'),
(99904, 'José Araujo', 'R. XV de Novembro', 18, '03678000', 'Casa', '945674312'),
(99905, 'Joana Paula', 'R. 7 de Abril', 97, '01214000', 'Conjunto 3 - Apto 801', '912095674');

select * from Paciente

insert into Especialidade (Id, Especialidade) 
values
(1, 'Otorrinolaringologista'),
(2, 'Urologista'),
(3, 'Geriatra'),
(4, 'Pediatra');

select * from Especialidade

insert into Medico (Codigo, Nome, Logradouro, Numero, CEP, Complemento, Contato, Especialidade_Id) 
values
(100001, 'Ana Paula', 'R. 7 de Setembro', 256, '03698000', 'Casa', '915689456', 1),
(100002, 'Maria Aparecida', 'Av. Brasil', 32, '02145070', 'Casa', '922335454', 1),
(100003, 'Lucas Borges', 'Av. do Estado', 3210, '05241000', 'Apto 205', '963695855', 2),
(100004, 'Gabriel Oliveira', 'Av. Dom Helder Camara', 350, '03145000', 'Apto 602', '932458745', 3);

select * from Medico

insert into Consulta (PacienteNum_Beneficiario, MedicoCodigo, Data_hora, Observacao) 
values
(99901, 100002, '2021-09-04 13:20:00', 'Infecção Urina'),
(99902, 100003, '2021-09-04 13:15:00', 'Gripe'),
(99901, 100001, '2021-09-04 12:30:00', 'Infecção Garganta');

select * from Consulta

alter table Medico
add dia_atendimento varchar(20)

update Medico
set dia_atendimento =
    case codigo
        WHEN 100001 THEN '2ª feira'
        WHEN 100002 THEN '4ª feira'
        WHEN 100003 THEN '2ª feira'
        WHEN 100004 THEN '5ª feira'
    end

delete Especialidade
where Especialidade = 'Pediatra'
/* 
Ou 
delete Especialidade
where Id = 4
*/

select * from Especialidade

exec sp_rename 'dbo.Medico.dia_atendimento', 'dia_semana_atendimento', 'column'
-- exec sp_rename 'dbo.Medico.dia_semanda_atendimento', 'dia_atendimento', 'column'

select * from Medico

update Medico
set 
    Logradouro = 'Av. Bras Leme',
    Numero = 876,
    CEP = '02122000',
    Complemento = 'Apto 504'
where Nome = 'Lucas Borges';

select * from Medico

alter table Consulta
alter column Observacao varchar(200) not null


exec sp_help Paciente
exec sp_help Medico
exec sp_help Especialidade
exec sp_help Consulta