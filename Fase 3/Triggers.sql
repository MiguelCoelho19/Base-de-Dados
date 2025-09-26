Delimiter //
Create trigger before_medicamento_receita_insert 
before insert
on medicamento_receita
for each row
begin
	if(not enoughQuantity(new.mr_numRegisto, new.mr_quantidade)) then
		signal sqlstate '45000' set message_text="Stock insuficiente!";
	end if;
end //
Delimiter ;

Drop trigger after_medicamento_receita_update;
Delimiter //
Create trigger after_medicamento_receita_update
after update
on medicamento_receita
for each row
Begin
	Declare tIdServico int;
    set tIdServico = (Select idServico from servico_fatura 
					join servico_receita on sr_idServico=idServico
                    join receita on sr_idReceita = idReceita
                    where idReceita = new.mr_idReceita);
	Update servico_fatura set sftr_preçoTotal = new.mr_quantidade* new.mr_preço where idServico=tIdServico;
End //
Delimiter ;

Create table utente_audit(
	id int auto_increment primary key,
    nifUtente int not null unique,
    oldNome varchar(50) not null,
    oldDtNasc date not null,
    oldMorada varchar(100) not null,
    oldCodPostal varchar(8) not null,
    changeDate datetime default null,
    action varchar(50) default null
);

Delimiter //
Create trigger before_utente_update
Before update on utente
for each row
Begin
	Insert into utente_audit values (NULL, old.nifUtente,old.utente_nome, old.utente_dtNasc, 
										old.utente_morada, old.utente_codPostal, now(),"update"); 
End //
Delimiter ;
Select * from utente_audit;
Drop table servico_audit;
Create table servico_audit(
	id int auto_increment primary key,
    idServico int not null unique,
    oldAvaliacao varchar(9) not null,
    idFatura int not null unique,
    oldPreçoTotal float not null,
    oldHoraInicio datetime not null,
    oldHoraFim datetime not null,
    oldDescricao varchar(30) not null,
    changeDate datetime not null,
    action varchar(50) not null
);

Drop trigger before_servico_update;
Delimiter //
Create trigger before_servico_update
before update on servico_fatura
for each row
Begin
	Insert into servico_audit values(null, old.idServico, old.sftr_avaliacao, old.sftr_idFatura,
									old.sftr_preçoTotal, old.sftr_horaInicio, old.sftr_horaFim,
                                    old.sftr_descricao, now(), "update");
End //
Delimiter ;
