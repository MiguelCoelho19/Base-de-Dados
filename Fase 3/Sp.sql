use bdprojeto;
-- PROCEDURES
-- PROCEDURES - INSERTS
-- Procedure que insere os dados de um novo utente na sua respetiva tabela e caso haja algum contacto
-- este é inserido na tabela de contactos dos utentes
Delimiter //
create procedure sp_InsertUtente(
	in pNifUtente varchar(9),
	in pNomeUtente varchar(50),
    in pDataNascUtente date,
    in pMoradaUtente varchar(100),
    in pCodPostalUtente varchar(8),
    in pGeneroUtente char,
    in pTelefoneUtente varchar(11),
    in pEmailUtente varchar(100),
    out pMsgResult varchar(50)
)
Begin
	declare nifUtente int default 0;
    Declare exit handler for sqlexception Set pMsgResult = "Registo não inserido com sucesso!";
	if (timestampdiff(year, pDataNascUtente, sysdate())<18) then
		set pMsgResult = "Idade inferior a 18 anos.";
	elseif (pGeneroUtente !='F' AND pGeneroUtente !='M' AND pGeneroUtente !='O') then 
	    set pMsgResult = "Género inválido.";
	else
		Insert into utente values (pNifUtente, pNomeUtente, pDataNascUtente, 
								   pMoradaUtente,pCodPostalUtente,pGeneroUtente);
                                   
		if (pTelefoneUtente is not null) then
			Insert into contactoutente values (pNifUtente, "telefone", pTelefoneUtente);
		end if;
        
        if (pEmailUtente is not null) then
			Insert into contactoutente values (pNifUtente, "email", pEmailUtente);
		end if;
		
        set pMsgResult = "Registo Inserido com sucesso";
    end if;
End//
Delimiter ;

-- Procedure que insere os dados de um novo médico na sua respetiva tabela e caso haja algum contacto
-- este é inserido na tabela de contactos dos médicos
Delimiter //
Create procedure sp_InsertMedico(
	in pIdMedico int,
	in pNomeMedico varchar(50),
    in pHospitalMedico varchar(100),
    in pGeneroMedico char,
    in pTelefoneMedico varchar(11),
    in pEmailMedico varchar(100),
    out pMsgResult varchar(50)
)
Begin
	declare idMedico int default 0;
    Declare exit handler for sqlexception Set pMsgResult = "Registo não inserido com sucesso!";
	if  (pGeneroMedico !='F' AND pGeneroMedico !='M' AND pGeneroMedico !='O') then 
	    set pMsgResult = "Género inválido.";
	else
		Insert into Medico values (pIdMedico, pNomeMedico, pHospitalMedico, pGeneroMedico);
        
        set idMedico=last_insert_id();
		if (pTelefoneMedico is not null) then
			Insert into contactomedico values (idMedico, "telefone", pTelefonemedico);
		end if;
        
        if (pEmailMedico is not null) then
			Insert into contactomedico values (idMedico, "email", pEmailMedico);
		end if;
		
        set pMsgResult = "Registo Inserido com sucesso";
    end if;
End//
Delimiter ;

-- Procedure que insere os dados de uma nova farmácia na sua respetiva tabela 
Delimiter //
Create procedure sp_InsertFarmacia(
	in pIdFarmacia int,
    in pNomeFarmacia varchar(50),
    in pMoradaFarmacia varchar(100),
    in pCodPostalFarmacia varchar(8),
    in pTelefoneFarmacia decimal(9,0),
    in pEmailFarmacia varchar(40),
    out pMsgResult varchar(50)
)
Begin
	Declare exit handler for sqlexception Set pMsgResult = "Registo não inserido com sucesso!";
	Insert into farmacia values (pIdFarmacia, pNomeFarmacia, pMoradaFarmacia, pCodPostalFarmacia, 
								pTelefoneFarmacia, pEmailFarmacia);
	Set pMsgResult = "Registo inserido com sucesso";
End//
Delimiter ;

-- Procedure que insere os dados de um novo farmacêutico na sua respetiva tabela e caso haja algum contacto
-- este é inserido na tabela de contactos dos farmacêuticos
Delimiter //
Create procedure sp_InsertFarmaceutico(
	in pIdFarmaceutico int,
    in pNomeFarmaceutico varchar(50),
    in pMoradaFarmaceutico varchar(100),
    in pCodPostalFarmaceutico varchar(8),
    in pDataNascFarmaceutico date,
    in pIdFarmacia int,
    in pGeneroFarmaceutico char,
    in pTelefoneFarmaceutico decimal(9,0),
    in pEmailFarmaceutico varchar(40),
    out pMsgResult varchar(50)
)
Begin
	Declare idFarmacia int default 0;
    declare idFarmaceutico int default 0;
	Declare exit handler for sqlexception Set pMsgResult = "Registo não inserido com sucesso!";
    
	if (timestampdiff(year, pDataNascFarmaceutico, sysdate())<18) then
		set pMsgResult = "Idade inferior a 18 anos.";
	elseif (pGeneroFarmaceutico !='F' AND pGeneroFarmaceutico !='M' AND pGeneroFarmaceutico !='O') then 
	    set pMsgResult = "Género inválido.";
	elseif ((Select idFarmacia From farmacia where idFarmacia=pIdFarmacia) is null) then
		set pMsgResult = "Não existe nunhuma farmácia com este ID.";
	else 
		Insert into farmaceutico values (pIdFarmaceutico, pNomeFarmaceutico, pMoradaFarmaceutico,
										pCodPostalFarmaceutico, pDataNascFarmaceutico, pIdFarmacia, pGeneroFarmaceutico);
                                        
        set idFarmaceutico = last_insert_id();                                
		if (pTelefoneFarmaceutico is not null) then
			Insert into contactofarmaceutico values (idFarmaceutico, "telefone", pTelefoneFarmaceutico);
		end if;
        
        if (pEmailFarmaceutico is not null) then
			Insert into contactofarmaceutico values (idFarmaceutico, "email", pEmailFarmaceutico);
		end if;
        
        set pMsgResult = "Registo Inserido com sucesso";
	end if;
End//
Delimiter ;


-- Procedure que insere os dados de uma nova receia na sua respetiva tabela
Delimiter //
Create procedure sp_InsertReceita(
	in pNifUtente varchar(9),
    in pIdMedico int,
    out pMsgResult varchar(50)    
)
Begin
	Declare exit handler for sqlexception Set pMsgResult = "Registo não inserido com sucesso!";
	if((Select nifUtente From utente where nifUtente=pNifUtente)Is null) then
		set pMsgResult = "Não existe nenhum utente com este NIF.";
	elseif ((Select idMedico From Medico where idMedico = pIdMedico) is null) then
		set pMsgResult = "Não existe nenhum médico com este ID.";
	else
		insert into receita values(null, pIdMedico, pNifUtente);
        set pMsgResult = "Registo inserido com sucesso";
	end if;
End //
Delimiter ;


-- Procedure que insere um medicamento numa receita
Delimiter //
Create procedure sp_InsertMedicamentoIntoReceita(
	in pIdReceita int,
    in pMedicamentoNome varchar(50),
    in pQtd int,
    in pPreco float,
    out pMsgResult varchar(50)
)
Begin
	Declare numRegisto int default 0;
	Declare exit handler for sqlexception Set pMsgResult = "Registo não inserido com sucesso!";
    set numRegisto = getNumRegistoFromMedicamento(pMedicamentoNome);
    if((Select idReceita From receita where idReceita=pIdReceita) is null) then
		set pMsgResult = "Não existe nenhuma receita com este ID.";
	elseif(numRegisto is null) then
		set pMsgResult = "Não existe nenhum medicamento com este nome.";
    elseif(enoughQuantity(numRegisto,pQtd)) then
		Insert into medicamento_receita values (pIdReceita, numRegisto, pQtd, pPreco);
		set pMsgResult = "Registo inserido com sucesso.";
	else
		set pMsgResult = "Quantidade insuficiente em stock";
	end if;
End //
Delimiter ;

-- Procedure que insere um medicamento numa farmácia
Delimiter //
Create procedure sp_InsertMedicamentoIntoFarmacia(
	in pIdFarmacia int,
    in pMedicamentoNome varchar(50),
    out pMsgResult varchar(50)
)
Begin
    Declare numRegisto int default 0;
    set numRegisto = getNumRegistoFromMedicamento(pMedicamentoNome);
    
    if((Select idFarmacia From farmacia where idFarmacia=pIdFarmacia) is null) then
		set pMsgResult = "Não existe nenhuma farmácia com este ID.";
	elseif (numRegisto is null) then
		set pMsgResult = "Não existe nenhum medicamento com este nome.";
	else
		Insert into farmacia_medicamento values(idFarmacia,numRegisto);
        set pMsgResult= "Registo inserido com sucesso";
	end if;
End//
Delimiter ;

-- Procedure que insere um novo registo de um serviço na sua respetiva tabela, e
-- nas tabelas que têm ligação com a tabela serviço. Ex: servico_farmacia
Delimiter //
Create procedure sp_InsertNewServico(
	in pAvaliacao varchar(9),
    in pHoraInicio datetime,
    in pHoraFim datetime,
    in pIdFarmacia int,
    in pIdFarmaceutico varchar(50),
    in pIdReceita int,
    in pEstado varchar(15),
    in pDataEstado date,
    out pMsgResult varchar(100)
)
Begin
	DECLARE msg TEXT;
	Declare pIdServico int default 0;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;

	if(not checkAvaliacao(pAvaliacao)) then
		set pMsgResult = "Avalicao inválida";
	elseif (checkHoras(pHoraInicio,pHoraFim)=0) then
		set pMsgResult = "A data/hora de início é superior à data/hora do fim.";
	elseif ((Select idFarmacia From Farmacia where idFarmacia=pIdFarmacia) is null) then
		set pMsgResult = "Não existe nenhuma farmácia com este ID.";
	elseif (not checkFarmaceuticoInFarmacia(pIdFarmacia, pIdFarmaceutico)
			OR checkFarmaceuticoInFarmacia(pIdFarmacia, pIdFarmaceutico) is null) then
		set pMsgResult = "Não existe nenhum farmaceutico com este ID nesta farmácia!";
	elseif (checkIdReceita(pIdReceita) is null) then
		set pMsgResult = "Não existe nenhuma receita com este ID!";
	elseif (not checkEstado(pEstado)) then
		set pMsgResult = "Estado inválido";
	else
		Insert into servico_fatura values(null,pAvaliacao, null,getPrecoTotal(pIdReceita), 
											pHoraInicio, pHoraFim, "Levantamento de medicamto(s)");
		set pIdServico = last_insert_id();
        Update servico_Fatura set sftr_idFatura = pIdServico where idServico = pIdServico; 
		
		Insert into servico_farmaceutico values(pIdServico,getIdFarmaceutico(pNomeFarmaceutico));
        Insert into servico_farmacia values(pIdServico,getIdFarmacia(pNomeFarmacia));
        Call sp_InsertEstadoInServico(pIdServico, pEstado, pDataEstado, @result);
        Insert into servico_receita values(pIdServico, pIdReceita);
		set pMsgResult = "Registo inserido com sucesso";
	end if;
End //
Delimiter ;


-- Procedure que insere um estado ao serviço. Este procedure é chamada automaticamente dentro 
-- da procedure que insere um novo serviço por isso não será testada
Delimiter //
Create procedure sp_InsertEstadoInServico(
	in pIdServico int,
    in pEstado varchar(9),
    in pDataEstado date,
    out pMsgResult varchar(50)
)
Begin
	if(not checkEstado(pEstado)) then
		set pMsgResult = "Estado Inválido";
	else
		if(pEstado="paga") then
			Insert into servico_fatura_estado values(pIdServico,1,null,null,pDataEstado);
		elseif (pEstado="cancelada") then 
			Insert into servico_fatura_estado values(pIdServico,2,pDataEstado,null,null);
		else
			Insert into servico_fatura_estado values(pIdServico,3,null,pDataEstado,null);
		end if;
        set pMsgResult = "Registo Inserido com sucesso.";
	end if;
End //
Delimiter ;

-- PROCEDURES - UPDATES

-- Procedure que atualiza os dados de um utente
Delimiter //
Create procedure sp_UpdateUtente(
	in pNifUtente varchar(9),
    in pNomeUtente varchar(50),
    in pDataNascUtente date,
    in pMoradaUtente varchar(100),
    in pCodPostalUtente varchar(8),
    in pGeneroUtente char,
    in pTelefoneUtente varchar(11),
    in pEmailUtente varchar(50),
    out pMsgResult varchar(100)
)
Begin
	DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    
    if((Select nifUtente from utente where nifUtente=pNifUtente) is null) then
		set pMsgResult="Não existe nenhum utente com este NIF";
	else
    if(pNomeUtente is NULL) then
		set pNomeUtente = (Select utente_nome From utente where nifUtente = pNifUtente);
	end if;
    if(pDataNascUtente is Null) then
		set pDataNascUtente = (Select utente_dtNasc From utente where nifUtente = pNifUtente);
    end if;
    if(pMoradaUtente is Null) then
		set pMoradaUtente = (Select utente_morada From utente where nifUtente = pNifUtente);
    end if;
    if(pCodPostalUtente is Null) then
		set pCodPostalUtente = (Select utente_CodPostal From utente where nifUtente = pNifUtente);
    end if;
    if(pGeneroUtente is Null) then
		set pGeneroUtente = (Select utente_genero From utente where nifUtente = pNifUtente);
    end if;
	
    Update utente set utente_nome=pNomeUtente, 
					  utente_dtNasc=pDataNascUtente, 
                      utente_morada=pMoradaUtente, 
                      utente_CodPostal=pCodPostalUtente, 
                      utente_genero=pGeneroUtente
		where nifUtente = pNifUtente;
	
    if (pTelefoneUtente is not null) then
			Update contactoutente set cu_utente_contacto = pTelefoneUtente 
				where cu_nifUtente = pNifUtente AND cu_utente_tpContacto ="telefone";
	end if;
        
    if (pEmailUtente is not null) then
			Update contactoutente set cu_utente_contacto = pEmailUtente 
				where cu_nifUtente = pNifUtente AND cu_utente_tpContacto = "email";
	end if;
    
    set pMsgResult = "Utente atualizado com sucesso";
    end if;
End //
Delimiter ;


-- Procedure para atualizar os dados de um medico
Delimiter //
Create procedure sp_UpdateMedico(
	in pIdMedico int,
    in pNomeMedico varchar(50),
    in pHospitalMedico varchar(100),
    in pGeneroMedico char,
    in pTelefoneMedico varchar(11),
    in pEmailMedico varchar(50),
    out pMsgResult varchar(100)
)
Begin
	DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    if((Select idMedico From medico where idMedico=pIdMedico)Is null) then
		set pMsgResult = "Não existe nenhum médico com este ID.";
	else
    if(pNomeMedico is NULL) then
		set pNomeMedico = (Select medico_nome From medico where idMedico= pIdMedico);
	end if;
    if(pHospitalMedico is Null) then
		set pHospitalMedico = (Select medico_hospital From medico where idMedico= pIdMedico);
    end if;
    if(pGeneroMedico is Null) then
		set pGeneroMedico = (Select medico_genero From medico where idMedico= pIdMedico);
    end if;
	
    Update medico set medico_nome=pNomeMedico, 
					  medico_hospital=pHospitalMedico, 
                      medico_genero=pGeneroMedico
		where idMedico = pIdMedico;
	
    if (pTelefoneMedico is not null) then
			Update contactomedico set cm_medico_contacto = pTelefoneMedico
				where cm_idMedico = pIdMedico AND cm_medico_tpContacto ="telefone";
	end if;
        
    if (pEmailMedico is not null) then
			Update contactomedico set cm_medico_contacto = pEmailMedico
				where cm_idMedico = pIdMedico AND cm_medico_tpContacto ="email";
	end if;
    
    set pMsgResult = "Médico atualizado com sucesso";
    end if;
End //
Delimiter ;


Delimiter //
Create procedure sp_UpdateFarmaceutico(
	in pIdFarmaceutico varchar(9),
    in pNomeFarmaceutico varchar(50),
    in pMoradaFarmaceutico varchar(100),
    in pCodPostalFarmaceutico varchar(8),
    in pDataNascFarmaceutico date,
    in pIdFarmaciaFarmaceutico int,
    in pGeneroFarmaceutico char,
    in pTelefoneFarmaceutico varchar(11),
    in pEmailFarmaceutico varchar(50),
    out pMsgResult varchar(100)
)
Begin
	DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    if((Select idFarmaceutico From farmaceutico where idFarmaceutico=pIdFarmaceutico) is NULL) then
		set pMsgResult = "Não existe nenhum farmacêutico com este ID.";
	else
		if(pNomeFarmaceutico is NULL) then
		set pNomeFarmaceutico = (Select farmaceutico_nome From farmaceutico where idFarmaceutico = pIdFarmaceutico);
	end if;
    if(pDataNascfarmaceutico is Null) then
		set pDataNascfarmaceutico = (Select farmaceutico_dtNasc From farmaceutico where idFarmaceutico = pIdFarmaceutico);
    end if;
    if(pMoradaFarmaceutico is Null) then
		set pMoradaFarmaceutico = (Select farmaceutico_morada From farmaceutico where idFarmaceutico = pIdFarmaceutico);
    end if;
    if(pCodPostalFarmaceutico is Null) then
		set pCodPostalFarmaceutico = (Select farmaceutico_codPostal From farmaceutico where idFarmaceutico = pIdFarmaceutico);
    end if;
    if(pGeneroFarmaceutico is Null) then
		set pGeneroFarmaceutico = (Select farmaceutico_genero From farmaceutico where idFarmaceutico = pIdFarmaceutico);
    end if;
    if(pIdFarmaciaFarmaceutico is Null) then
		set pIdFarmaciaFarmaceutico = (Select farmaceutico_idFarmacia From farmaceutico where idFarmaceutico = pIdFarmaceutico);
    end if;
	
    Update farmaceutico set farmaceutico_nome=pNomeFarmaceutico, 
							farmaceutico_dtNasc=pDataNascFarmaceutico, 
							farmaceutico_morada=pMoradaFarmaceutico, 
							farmaceutico_CodPostal=pCodPostalFarmaceutico, 
							farmaceutico_genero=pGeneroFarmaceutico,
                            farmaceutico_idFarmacia=pIdFarmaciaFarmaceutico
		where idFarmaceutico = pIdFarmaceutico;
	
    if (pTelefoneFarmaceutico is not null) then
			Update contactofarmaceutico set cf_Farmaceutico_contacto = pTelefoneFarmaceutico
				where cf_idFarmaceutico = pIdFarmaceutico AND cf_farmaceutico_tpContacto ="telefone";
	end if;
        
    if (pEmailFarmaceutico is not null) then
			Update contactofarmaceutico set cf_Farmaceutico_contacto = pEmailFarmaceutico
				where cf_idFarmaceutico = pIdFarmaceutico AND cf_farmaceutico_tpContacto ="email";
	end if;
    
    set pMsgResult = "Farmacêutico atualizado com sucesso";
end if;    
End //
Delimiter ;

-- Procedure que atualiza os dados de uma farmacia
Delimiter //
Create procedure sp_UpdateFarmacia(
	in pIdFarmacia int,
    in pNomeFarmacia varchar(50),
    in pMoradaFarmacia varchar(100),
    in pCodPostalFarmacia varchar(8),
    in pTelefoneFarmacia decimal(9,0),
    in pEmailFarmacia varchar(40),
    out pMsgResult varchar(100)
)
Begin
DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    if((Select idFarmacia From farmacia where idFarmacia =pIdFarmacia) is NULL) then
		set pMsgResult = "Não existe nenhuma farmácia com este ID.";
	else
		if(pNomeFarmacia is NULL) then
			set pNomeFarmacia = (Select farmacia_nome From farmacia where idFarmacia = pIdFarmacia);
		end if;
        if(pMoradaFarmacia is NULL) then
			set pMoradaFarmacia = (Select farmacia_morada From farmacia where idFarmacia = pIdFarmacia);
		end if;
        if(pCodPostalFarmacia is NULL) then
			set pCodPostalFarmacia = (Select farmacia_CodPostal From farmacia where idFarmacia = pIdFarmacia);
		end if;
        if(pTelefoneFarmacia is NULL) then
			set pTelefoneFarmacia = (Select farmacia_Telefone From farmacia where idFarmacia = pIdFarmacia);
		end if;
        if(pEmailFarmacia is NULL) then
			set pEmailFarmacia = (Select farmacia_email From farmacia where idFarmacia = pIdFarmacia);
		end if;
        
        Update Farmacia set farmacia_nome = pNomeFarmacia,
							farmacia_morada = pMoradaFarmacia,
                            farmacia_codPostal = pCodPostalFarmacia,
                            farmacia_telefone = pTelefoneFarmacia,
                            farmacia_email = pEmailFarmacia
			where ifFarmacia=pIdFarmacia;
        set pMsgResult = "Farmácia atualizada com sucesso";
        
	end if;
End//
Delimiter ;

Drop procedure sp_UpdateMedicamento;
Delimiter //
Create procedure sp_UpdateMedicamento(
	in pNumRegisto int,
    in pNomeMedicamento varchar(20),
    in pQtdMedicamento int,
    out pMsgResult varchar(100))
Begin
	DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    if((Select numRegisto from medicamento where numRegisto=pNumRegisto) is NULL) then
		set pMsgResult = "Não existe nenhum medicamento com este número de registo.";
	else 
		if(pNomeMedicamento is NULL) then
			set pNomeMedicamento = (Select medicamento_nome from medicamento where numRegisto=pNumRegisto);
		end if;
        if(pQtdMedicamento is NULL) then
			set pQtdMedicamento = (Select medicamento_qtd from medicamento where numRegisto=pNumRegisto);
		end if;
        
        Update medicamento set medicamento_nome=pNomeMedicamento,
							   medicamento_qtd=pQtdMedicamento
			where numRegisto=pNumRegisto;
		set pMsgResult = "Medicamento atualizado com sucesso.";
    end if;
End //
Delimiter ;

-- Procedure que atualiza uma receita em relação aos medicamentos
Delimiter //
Create procedure sp_UpdateMedicamentoReceita(
	in pIdReceita int,
    in pNumRegisto int,
    in pQtd int,
    in pPreco float,
    out pMsgResult varchar(100)
)
Begin
	DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    if((Select mr_idReceita From medicamento_receita where mr_idReceita=pIdReceita)is NULL) then
		set pMsgResult = "Não existe nenhuma receita com este ID.";
	elseif (pNumRegisto not in (Select mr_numRegisto from medicamento_receita where mr_idReceita=pIdReceita)) then
		set pMsgResult = "Esta receita não contém o medicamento pretendido";
    else
		if(pQtd is null) then
			set pQtd = (Select mr_quantidade from medicamento_receita where mr_idReceita=pIdReceita and mr_numRegisto=pNumRegisto);
		end if;
        if(pPreco is null) then
			set pPreco = (Select mr_preço from medicamento_receita where mr_idReceita=pIdReceita and mr_numRegisto=pNumRegisto);
        end if;
        
        Update medicamento_receita set mr_quantidade = pQtd,
									   mr_preço = pPreco
			where mr_idReceita = pIdReceita AND mr_numRegisto = pNumRegisto;
		set pMsgResult = "Receita atualizada com sucesso";
    end if;
End //
Delimiter ;

-- Procedure que atualiza um serviço
Select * from servico_fatura;

Delimiter //
Create procedure sp_UpdateServico(
	in pIdServico int,
    in pAvaliacao varchar(9),
    in pPrecoTotal float,
    in pHoraInicio datetime,
    in pHoraFim datetime,
    in pDescricao varchar(30),
    out pMsgResult varchar(100)
)
Begin 
	DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    if((Select idServico from servico_fatura where idServico=pIdServico) is NULL) then
		set pMsgResult = "Não existe nenhum serviço com este ID.";
	else
		if(pAvaliacao is null) then
			set pAvaliacao = (Select sftr_avaliacao from servico_fatura where idServico = pIdServico);
        end if;
        if(pPrecoTotal is null) then
			set pPrecoTotal = (Select sftr_preçoTotal from servico_fatura where idServico = pIdServico);
        end if;
        if(pHoraInicio is null) then
			set pHoraInicio = (Select sftr_horaInicio from servico_fatura where idServico = pIdServico);
        end if;
        if(pHoraFim is null) then
			set pHoraFim = (Select sftr_horaFim from servico_fatura where idServico = pIdServico);
        end if;
        if(pDescricao is null) then
			set pDescricao = (Select sftr_descricao from servico_fatura where idServico = pIdServico);
        end if;
        
        if(not checkAvaliacao(pAvaliacao)) then
			set pMsgResult = "Avaliação inválida";
		elseif (checkHoras(pHoraInicio,pHoraFim)=0) then
			set pMsgResult = "A hora de início é superior à hora do fim.";
		else
			update servico_fatura set sftr_avaliacao = pAvaliacao,
									  sftr_preçoTotal = pPrecoTotal,
                                      sftr_horaInicio = pHoraInicio,
                                      sftr_horaFim = pHoraFim,
                                      sftr_descricao=pDescricao
				where idServico=pIdservico;
			set pMsgResult = "Serviço atualizado com sucesso";
        end if;
    end if;
End //
Delimiter ;

-- Procedure que atualiza o estado do serviço
Delimiter //
Create procedure sp_UpdateEstadoOfServico(
	in pIdServico int,
    in pIdEstado int,
    in pDtCancelada date,
    in pDtEmitida date,
    in pDtPagamento date,
    out pMsgResult varchar(100)
)
Begin
	DECLARE msg TEXT;
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN
	GET CURRENT DIAGNOSTICS CONDITION 1
      msg = MESSAGE_TEXT;
      select msg;
	End;
    if ((Select sfe_idServico from servico_fatura_estado where sfe_idServico=pIdServico)is null) then
		set pMsgResult = "Não existe nenhum serviço com este ID.";
    else
		if(pIdEstado is NULL) then
			set pIdEstado = (Select sfe_idEstado from servico_fatura_estado where sfe_idServico=pIdServico);
        end if;
		if(checkEstado(getEstado(pIDEstado))=0) then
			set pMsgResult = "Não existe nenhum estado com este ID.";
        else
			if(pDtCancelada is null) then
				set pDtCancelada = (Select sfe_dtCancelada from servico_fatura_estado where sfe_idServico=pIdServico);
			end if;
            if(pDtEmitida is null) then
				set pDtEmitida = (Select sfe_dtEmitida from servico_fatura_estado where sfe_idServico=pIdServico);
			end if;
            if(pDtPagamento is null) then
				set pDtPagamento = (Select sfe_dtPagamento from servico_fatura_estado where sfe_idServico=pIdServico);
			end if;
            
            update servico_fatura_estado set sfe_idEstado = pIdEstado,
											 sfe_dtCancelada = pDtCancelada,
                                             sfe_dtEmitida = pDtEmitida,
                                             sfe_dtPagamento = pDtPagamento
				where sfe_idServico = pIdServico;
			set pMsgResult = "Estado do serviço atualizado com sucesso";
        end if;
    end if;
End //
Delimiter ;

-- PROCEDURES - DELETE
-- Procedure que elimina todos os dados ligados a um utente, desde os seus contactos até aos serviços
-- que solicitou
DELIMITER //
Create procedure sp_deleteUtente(
	in nif varchar(9),
    out pMsgResult varchar(100)
)
begin
	if((Select nifUtente From utente where nifUtente=nif) is null) then
		set pMsgResult="Não existe nenhum utente com este NIF.";
	else
		Delete from contactoUtente where cu_nifUtente=nif;
        Delete from servico_receita 
			where sr_idReceita = (Select idReceita From receita where receita_nifUtente=nif);
        Delete from medicamento_receita 
			where mr_idReceita = (Select idReceita From receita where receita_nifUtente=nif);
        Delete from receita where receita_nifUtente=nif;
		Delete from utente where nifUtente =nif;
        
        Set pMsgResult = "Este utente foi removido com sucesso";
    end if;
end//
DELIMITER ;

-- PROCEDURES - SELECTS
-- Procedure que obtem um lista de utentes que solicitaram um serviço numa farmácia recebida por parametro, juntamente com
-- a data em que solicitaram, que têm uma idade igual à idade recebida por parâmetro e do sexo recebido por parâmetro
Drop procedure sp_SelectUtentes;
Delimiter //
Create procedure sp_SelectUtentes(
	in pNomeFarmacia varchar(100),
    in pUtenteIdade int,
    in pUtenteGenero char,
    out pMsgResult varchar(100)
)
Begin
    Select utente_nome as "Nome Utente", utente_genero as "Género", 
	getIdade(utente_dtNasc) as "Idade", 
	farmacia_nome as "Farmácia em que foi realizado o serviço",
    date_format(sftr_horaInicio, '%Y-%c-%d') as "Data do Serviço" From utenteFarmaciaServico
    where farmacia_nome=pNomeFarmacia 
		AND getIdade(utente_dtNasc)=pUtenteidade 
		and utente_genero=pUtenteGenero;
    
End//
Delimiter ;
Select * from utenteFarmaciaServico ;
Call sp_SelectUtentes("Farmácia Bem Estar", 18, 'M', @SelectUtenteResult);
Select @SelectUtenteResult;



Drop procedure sp_SelectTop5Incomes;
Delimiter //
Create procedure sp_SelectTop5Incomes()
Begin
	Select idServico as "Id Serviço", sftr_preçototal as "Preço Total" 
    From servico_fatura 
    order by sftr_preçototal desc 
    limit 5;
End //
Delimiter ;

drop procedure pesquisaFarmaceutico;
DELIMITER //
Create procedure pesquisaFarmaceutico(
	in avaliacao varchar(50), in preco float, in sexo char)
begin
	Select farmaceutico_nome, farmaceutico_genero, sftr_avaliacao, sftr_preçoTotal
    From farmaceuticoServico
	Where sftr_avaliacao=avaliacao 
		and sftr_preçoTotal>preco
		and farmaceutico_genero = sexo;
end//
DELIMITER ;
call pesquisaFarmaceutico("Bom", 3, 'F');


drop procedure numeroMedioFaturas;
DELIMITER //
Create procedure numeroMedioFaturas(
	in avaliacao varchar(50), in minutes int)
begin
	Select avg(sftr_preçoTotal)
		from servico_fatura
		Where sftr_avaliacao=avaliacao 
			and timestampdiff(minute, sftr_horaInicio, sftr_horaFim)>minutes;
end//
DELIMITER ;
call numeroMedioFaturas("Bom", 5);



drop procedure minFaturas;
DELIMITER //
Create procedure minFaturas(
	in avaliacao varchar(50), in minutes int)
begin
	Select min(sftr_preçoTotal)
		from servico_fatura
		Where sftr_avaliacao=avaliacao 
			and timestampdiff(minute, sftr_horaInicio, sftr_horaFim)>minutes;
end//
DELIMITER ;
call minFaturas("Bom", 5);


drop procedure stdFaturas;
DELIMITER //
Create procedure stdFaturas(
	in avaliacao varchar(50), in minutes int)
begin
	Select std(sftr_preçoTotal)
		from servico_fatura
		Where sftr_avaliacao=avaliacao 
			and timestampdiff(minute, sftr_horaInicio, sftr_horaFim)>minutes;
end//
DELIMITER ;
call stdFaturas("Bom", 5);

drop procedure estatisticaServico;
DELIMITER //
Create procedure estatisticaServico()
begin
	(Select sftr_avaliacao, count(*)
		from servico_fatura
		Where sftr_avaliacao="Mau")
	union
	(Select sftr_avaliacao, count(*)
		from servico_fatura
		Where sftr_avaliacao="Bom")
	union
    (Select sftr_avaliacao, count(*)
		from servico_fatura
		Where sftr_avaliacao="Excelente");
end//
DELIMITER ;
call estatisticaServico();



drop procedure sp_SelectFatura;
DELIMITER //
Create procedure pesquisaFatura(
	in avaliacao varchar(50), in minutes int, in age int)
begin
	Select *
		from servico_fatura
		Where sftr_avaliacao=avaliacao 
			and timestampdiff(minute, sftr_horaInicio, sftr_horaFim)>minutes
            and timestampdiff(month, sftr_horaFim, sysdate())<age;
end//
DELIMITER ;
call pesquisaFatura("Bom", 5, 2);
select * from servico_fatura;

Drop procedure sp_build_serviço_utente_list;
Delimiter //
Create procedure sp_build_serviço_utente_list(in pNifUtente varchar(9),out pserviço_utente varchar(10000))
Begin
	Declare v_finished int default 0;
    Declare cursor_utenteNome varchar(50);
    Declare cursor_idServico int;
    Declare cursor_preçoTotal float;
    Declare cursor_horaInicio datetime;
    Declare cursor_horaFim datetime;
    Declare cursor_descricao varchar(50);
	
    Declare serviço_utente_cursor cursor for
    Select  idServico, sftr_preçoTotal, sftr_horaInicio, sftr_horaFim, sftr_descricao 
    From utenteservico where nifUtente = pNifUtente;   
    
    Declare continue handler for not found set v_finished=1;
    set cursor_utenteNome = (Select utente_nome From utente where nifUtente=pNifUtente);
    
    Set pServiço_Utente = Concat(pNifUtente, "|", cursor_utenteNome);
    
    Open serviço_utente_cursor;
    
    getInfo: loop
    Fetch serviço_utente_cursor into cursor_idServico, cursor_preçoTotal, cursor_horaInicio, 
										cursor_horaFim, cursor_descricao;
	if(v_finished=1) then 
		leave getInfo; 
    end if;
    
    Set pServiço_Utente = Concat(pServiço_Utente, "|", cursor_idServico,"|", cursor_preçoTotal,"|", 
								cursor_horaInicio,"|", cursor_horaFim,"|", cursor_descricao, ";");
	
    end loop getInfo;
    Close serviço_utente_cursor;
End//
Delimiter ;
Select * from utente;
Call sp_build_serviço_utente_list("749311180",@UtenteServicosInfo);
Select @UtenteServicosInfo;

Drop procedure build_farmaceutico_contactos_list;
Delimiter //
Create procedure build_farmaceutico_contactos_list(
	in pIdFarmaceutico int,
	out pContactosList varchar(10000)
)Begin
	Declare v_finished int default 0;
    Declare v_contacto varchar(100) default "";
    Declare farmaceuticoNome varchar(50);
    Declare contacto_cursor cursor for
    Select cf_farmaceutico_contacto 
    from contactoFarmaceutico
    where cf_idFarmaceutico=pIdFarmaceutico;
    Declare continue handler for not found set v_finished=1;
	set farmaceuticoNome = (Select farmaceutico_nome From farmaceutico where idFarmaceutico=pIdFarmaceutico);
    
    set pContactosList = Concat(pIdFarmaceutico,"|",farmaceuticoNome);
    open contacto_cursor;
	getContacto: loop
    
    Fetch contacto_cursor into v_contacto;
    
    if v_finished=1 then
		leave getContacto;
	end if;
    
    set pContactosList = concat(pContactosList , "|", v_contacto);
	 
	end loop getContacto;
    close contacto_cursor;
    
End//
Delimiter ;
Call build_farmaceutico_contactos_list(2, @FarmaceuticoContactos);
Select @FarmaceuticoContactos;