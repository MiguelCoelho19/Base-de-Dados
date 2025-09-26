Create DataBase bdprojeto;
Use bdprojeto;
 
Create table medico (
	idMedico int auto_increment,
	medico_nome varchar(50) not null,
    medico_hospital varchar(100) not null,
    medico_genero char,
    check(medico_genero='F' OR medico_genero='M' OR medico_genero='O'), -- verifica se o género do médico é válido(F/M/O)
    primary key (idMedico)
);
    
Create table contactoMedico(
	cm_idMedico int,
    cm_medico_tpContacto varchar(11),
    cm_medico_contacto varchar(40),
	primary key(cm_idMedico, cm_medico_tpContacto, cm_medico_contacto),
    check(trim(cm_medico_tpContacto) like("email") OR trim(cm_medico_tpContacto) like ("telefone")) -- verifica se o atributo tpContacto (Tipo de contacto) é "email" ou "telefone"
);

Create table utente(
	nifUtente varchar(9),
    utente_nome varchar(50) not null,
    utente_dtNasc date not null,
    utente_morada varchar(100),
    utente_codPostal varchar(8),
    utente_genero char not null,
    check (timestampdiff(year, utente_dtNasc, sysdate())>=18), -- verifica se o utente tem pelo menos 18 anos
    check (utente_genero='F' OR utente_genero='M' OR utente_genero='O'), -- verifica se o género do utente é válido(F/M/O)
    primary key (nifUtente)
); 

Create table contactoUtente(
	cu_nifUtente varchar(9),
    cu_utente_tpContacto varchar(11),
    cu_utente_contacto varchar(40),
    primary key(cu_nifUtente, cu_utente_tpContacto, cu_utente_contacto),
    check(trim(cu_utente_tpContacto) like("email") OR trim(cu_utente_tpContacto) like ("telefone")) -- verifica se o atributo tpContacto (Tipo de contacto) é "email" ou "telefone"
);

Create table farmacia(
	idFarmacia int auto_increment,
    farmacia_nome varchar(50) not null,
    farmacia_morada varchar(100) not null,
    farmacia_codPostal varchar(8) not null,
    farmacia_telefone numeric(9,0) not null,
    farmacia_email varchar(40) not null,
    primary key(idFarmacia)
);

Create table farmaceutico(
	idFarmaceutico int auto_increment,
    farmaceutico_nome varchar(50) not null,
    farmaceutico_morada varchar(100),
    farmaceutico_codPostal varchar(8),
    farmaceutico_dtNasc date not null,
    farmaceutico_idFarmacia int not null,
    farmaceutico_genero char not null,
    check (timestampdiff(year, farmaceutico_dtNasc, sysdate())>=18), -- verifica se o farmacêutico tem pelo menos 18 anos
    check(farmaceutico_genero='F' OR farmaceutico_genero='M' OR farmaceutico_genero='O'), -- verifica se o género do farmacêutico é válido(F/M/O)
    primary key(idFarmaceutico)
);

Create table contactoFarmaceutico(
	cf_idFarmaceutico int,
    cf_farmaceutico_tpContacto varchar(11),
    cf_farmaceutico_contacto varchar(40),
    primary key(cf_idFarmaceutico, cf_farmaceutico_tpContacto, cf_farmaceutico_contacto),
    check(trim(cf_farmaceutico_tpContacto) like("email") OR trim(cf_farmaceutico_tpContacto) like ("telefone")) -- verifica se o atributo tpContacto (Tipo de contacto) é "email" ou "telefone"
); 

Create table medicamento(
	numRegisto int auto_increment,
    medicamento_nome varchar(20) not null,
    medicamento_qtd int not null,
    primary key(numRegisto)
);

Create table receita(
	idReceita int auto_increment,
    receita_idMedico int not null,
    receita_nifUtente varchar(9) not null,
    primary key(idReceita)
);

Create table medicamento_receita(
		mr_idReceita int,
        mr_numRegisto int,
        mr_quantidade int not null,
        mr_preço float not null,
        primary key(mr_idReceita, mr_numRegisto)
); 

Create table servico_receita(
	sr_idServico int,
    sr_idReceita int unique,
    primary key(sr_idServico, sr_idReceita)
);

Create table servico_fatura(
	idServico int auto_increment,
    sftr_avaliacao varchar(9) not null,
    sftr_idFatura int unique,
    sftr_preçoTotal float not null,
    sftr_horaInicio datetime not null,
    sftr_horaFim datetime not null,
    sftr_descricao varchar(30) not null,
    check(timediff(sftr_horaInicio,sftr_horaFim)<0), -- verifica se a hora de inicio do serviço é inferior à hora do fim do serviço
    check(sftr_avaliacao="Mau" OR sftr_avaliacao="Bom" OR sftr_avaliacao="Excelente"), -- verifica se a avaliação do cliente em relação ao serviço é válido(Mau/Bom/Excelente)
    primary key (idServico)
); 

Create table servico_farmacia(
	sfrmc_idServico int,
    sfrmc_idFarmacia int,
    primary key(sfrmc_idServico)
);

Create table servico_farmaceutico(
	sfrmctc_idServico int,
    sfrmctc_idFarmaceutico int,
    primary key(sfrmctc_idServico)
); 

Create table farmacia_medicamento(
	fm_idFarmacia int,
    fm_numRegisto int,
    primary key(fm_idFarmacia, fm_numRegisto)
); 

Create table servico_fatura_estado(
	sfe_idServico int,
    sfe_idEstado int,
    sfe_dtCancelada date,
    sfe_dtEmitida date,
    sfe_dtPagamento date,
    check(sfe_dtCancelada is not null OR sfe_dtEmitida is not null OR sfe_dtPagamento is not null), -- verifica se pelo menos uma das datas está preenchida
    primary key(sfe_idServico, sfe_idEstado)
); 


Create table estado(
	idEstado int unique not null auto_increment,
    estado_descricao varchar(15) not null,
    check(trim(estado_descricao) like("paga") 
		OR trim(estado_descricao) like ("cancelada") 
        OR trim(estado_descricao) like ("emitida")), -- verifica se o "estado_descricao" é valido(paga,cancelada ou emitida)
    primary key (idEstado)
);

-- Adição das chaves estrangeiras

Alter table contactoMedico 
	add constraint fk_cm_cm_idMedico foreign key (cm_idMedico) references medico(idMedico)
    on delete cascade
	on update cascade;
    
Alter table contactoUtente
	add constraint fk_cu_cu_nifUtente foreign key(cu_nifUtente) references utente(nifUtente)
    on delete cascade
	on update cascade;

    
Alter table farmaceutico
	add constraint fk_farmaceutico_idFarmacia foreign key (farmaceutico_idFarmacia) references farmacia(idFarmacia)
    on delete cascade
    on update cascade;

Alter table contactoFarmaceutico
	add constraint fk_cf_cf_idFarmaceutico foreign key (cf_idFarmaceutico) references farmaceutico(idFarmaceutico)
    on delete cascade
    on update cascade;
    
Alter table receita
	add constraint fk_receita_receita_idMedico foreign key (receita_idMedico) references medico(idMedico)
		on delete cascade
        on update cascade, 
	add constraint fk_receita_receita_nifUtente foreign key (receita_nifUtente) references utente(nifUtente)
		on delete cascade
        on update cascade;
                
Alter table medicamento_receita
	add constraint fk_mr_idReceita foreign key (mr_idReceita) references receita(idReceita)
		on delete cascade
        on update cascade,
	add constraint fk_mr_numRegisto foreign key	(mr_numRegisto) references medicamento(numRegisto)
		on delete cascade
        on update cascade;


Alter table servico_farmacia
	add constraint fk_sfrmc_idServico foreign key(sfrmc_idServico) references servico_fatura(idServico)
		on delete cascade
        on update cascade,
	add constraint fk_sfrmc_idFarmacia foreign key(sfrmc_idFarmacia) references farmacia(idFarmacia)
		on delete cascade
		on update cascade;
        

Alter table servico_farmaceutico
	add constraint fk_sfrmctc_idServico foreign key(sfrmctc_idServico) references servico_fatura(idServico)
		on delete cascade
        on update cascade,
	add constraint fk_sfrmctc_idFarmaceutico foreign key(sfrmctc_idFarmaceutico) references farmaceutico(idFarmaceutico)
		on delete cascade
        on update cascade;
        

Alter table farmacia_medicamento
	add constraint fk_fm_fm_idFarmacia foreign key(fm_idFarmacia) references farmacia(idFarmacia)
		on delete cascade
        on update cascade,
	add constraint fk_fm_fm_numRegisto foreign key(fm_numRegisto) references medicamento(numRegisto)
		on delete cascade
        on update cascade;
        

Alter table servico_fatura_estado
	add constraint fk_sfe_sfe_idServico foreign key(sfe_idServico) references servico_fatura(idServico)
		on delete cascade
        on update cascade,
	add constraint fk_sfe_sfe_idEstado foreign key(sfe_idEstado) references estado(idEstado)
		on delete cascade
        on update cascade;
        
Alter table servico_receita
	add constraint fk_sr_sr_idServico foreign key(sr_idServico) references servico_fatura(idServico)
		on delete cascade
        on update cascade,
	add constraint fk_sr_sr_idReceita foreign key(sr_idReceita) references receita(idReceita)
		on delete cascade
        on update cascade;

