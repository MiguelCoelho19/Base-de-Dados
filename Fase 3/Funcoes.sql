-- Devolve a diferença entre a data atual e a inserida
Drop function getIdade;
Delimiter //
Create function getIdade(
	data date
)
returns int
deterministic
Begin
	return timestampdiff(year,data,now());
End //
Delimiter ;
Select getIdade('2001-08-23');

-- Devolve o id da farmacia com o mesmo nome que o inserido
Delimiter //
Create function getIdFarmacia(
	fFarmaciaNome varchar(50))
Returns int
deterministic
Begin	
	Return (Select idFarmacia From Farmacia where farmacia_nome=fFarmaciaNome);
End//
Delimiter ;
Select getIdFarmacia("Farmácia ónio");

-- Devolve o id do farmaceutico com o mesmo nome que o inserido 
Delimiter //
Create function getIdFarmaceutico(
	fFarmaceuticoNome varchar(50))
Returns int
deterministic
Begin	
	Return (Select idFarmaceutico From Farmaceutico where farmaceutico_nome=fFarmaceuticoNome);
End//
Delimiter ;


-- Devolve o nif do utente com o mesmo nome que o inserido
Drop function getNifUtente;
Delimiter //
Create function getNifUtente(
	fUtenteNome varchar(50))
Returns varchar(9)
deterministic
Begin	
	Return (Select nifUtente From Utente where utente_nome=fUtenteNome);
End//
Delimiter ;
Select nifUtente From Utente where utente_nome="Gonçalo Pedro";
Select getNifUtente("Gonçalo Pedro");


-- Devolve o id do médico com o mesmo nome que o inserido
Delimiter //
Create function getIdMedico(
	fMedicoNome varchar(50))
Returns int
deterministic
Begin	
	Return (Select idMedico From Medico where medico_nome=fMedicoNome);
End//
Delimiter ;

-- Devolve o numero de registo de um medicamento com o mesmo nome que o inserido
Delimiter //
Create function getNumRegistoFromMedicamento(
	fMedicamentoNome varchar(50)
)
returns int
deterministic
Begin
	Return (Select numRegisto From medicamento where medicamento_nome=fMedicamentoNome);
End //
Delimiter ;

-- Verifica se existe uma certa quantidade de um medicamento  
Delimiter //
Create function enoughQuantity(
	fNumRegisto int,
    fQtd int
)
returns bool
deterministic
Begin
	return (fQtd<= (Select medicamento_qtd From medicamento where numRegisto=fNumRegisto));
End //
Delimiter ;

-- Verifica que a avaliaçao é valida
Drop function checkAvaliacao;
Delimiter //
Create function checkAvaliacao(
	fAvaliacao varchar(9)
)
returns bool
deterministic
Begin
	Return (fAvaliacao="Mau" OR fAvaliacao="Bom" OR fAvaliacao="Excelente");
End //
Delimiter ;

-- Retorna o preco total do medicamento inserido
Drop function getPrecoTotal;
Delimiter //
Create function getPrecoTotal(
	idReceita int
)
Returns float
deterministic
Begin
	Return (Select sum(mr_quantidade*mr_preço) from medicamento_receita where mr_idReceita = idReceita);
End //
Delimiter ;
Select sum(mr_quantidade*mr_preço) from medicamento_receita where mr_idReceita = 5;
Select getPrecoTotal(5);

-- Verifica se a primeira data é anterior à segunda data
Drop function checkHoras;
Delimiter //
Create function checkHoras(
	horaInicio datetime,
    horaFim datetime
)
Returns bool
deterministic
Begin
	Return (timestampdiff(minute,horaInicio,horaFim)>0);
End //
Delimiter ;


-- Verifica se o farmaceutico pertence à farmacia
Drop function checkFarmaceuticoInFarmacia;
Delimiter //
Create function checkFarmaceuticoInFarmacia(
	fIdFarmacia int,
    fIdFarmaceutico int
)
Returns bool
deterministic
Begin
	return (fIdFarmacia = (Select farmaceutico_idFarmacia From farmaceutico where idFarmaceutico=fIdFarmaceutico));
End //
Delimiter ;


-- Verifica se a receita existe
Drop function checkIdReceita;
Delimiter //
Create function checkIdReceita(
	fIdReceita int
)
Returns bool
deterministic
Begin
	return (fIdReceita = (Select idReceita From Receita where idReceita=fIdReceita));
End //
Delimiter ;

Select idReceita From Receita where idReceita=1;
Select checkIdReceita(20);


-- Verifica se o estado é valido
Drop function checkEstado;
Delimiter //
Create function checkEstado(
	fEstado varchar(9)
)
returns bool
deterministic
Begin
	Return (fEstado="Paga" OR fEstado="cancelada" OR fEstado="Emitida");
End //
Delimiter ;
Select * from estado;

-- Devolve o estado que corresponde ao id inserido
Delimiter //
Create function getEstado(
	fIdEstado int
)
returns varchar(9)
deterministic
Begin
	Return (Select estado_descricao from estado where idEstado = fIdEstado);
End //
Delimiter ;
Select * from estado;

SET GLOBAL log_bin_trust_function_creators = 1;


-- Funçao que devolve, para cada farmácia que tenha um nome igual ao inserido,
-- o máximo das faturas que tenham sido ou emitdas ou canceladas.
drop function maxDeFarmacia;
DELIMITER //
Create function maxDeFarmacia  (nome varchar(50))
returns int
NOT DETERMINISTIC
begin
	if nome is null	then set nome="";
    end if;
	return (Select round(max(mr_preço*mr_quantidade),2)
		from medicamentoReceitaFarmacia mr
		where (sfe_dtCancelada is not null OR sfe_dtEmitida is not null )and sfe_dtPagamento is null and farmacia_nome = nome);	
end //
DELIMITER ;
select maxDeFarmacia("Farmácia Santo Remédio");


-- Funçao que devolve, para cada farmácia que tenha um nome igual ao inserido,
-- o minimo das faturas que tenham sido ou emitdas ou canceladas.
drop function minDeFarmacia;
DELIMITER //
Create function minDeFarmacia  (nome varchar(50))
returns int
NOT DETERMINISTIC
begin
	if nome is null	then set nome="";
    end if;
	return (Select round(min(mr_preço*mr_quantidade),2)
		from medicamentoReceitaFarmacia mr
		where (sfe_dtCancelada is not null OR sfe_dtEmitida is not null )and sfe_dtPagamento is null and farmacia_nome = nome);	
end //
DELIMITER ;
select minDeFarmacia("Farmácia Santo Remédio");

-- Funçao que devolve, para cada farmácia que tenha um nome igual ao inserido,
-- a média das faturas que tenham sido ou emitdas ou canceladas.
drop function avgDeFarmacia;
DELIMITER //
Create function avgDeFarmacia  (nome varchar(50))
returns int
NOT DETERMINISTIC
begin
	if nome is null	then set nome="";
    end if;
	return (Select round(avg(mr_preço*mr_quantidade),2)
		from medicamentoReceitaFarmacia mr
		where (sfe_dtCancelada is not null OR sfe_dtEmitida is not null )and sfe_dtPagamento is null and farmacia_nome = nome);	
end //
DELIMITER ;
select avgDeFarmacia("Farmácia Santo Remédio");

-- Funçao que devolve, para cada farmácia que tenha um nome igual ao inserido,
-- o desvio padrão das faturas que tenham sido ou emitdas ou canceladas.
drop function stdDeFarmacia;
DELIMITER //
Create function stdDeFarmacia  (nome varchar(50))
returns int
NOT DETERMINISTIC
begin
	if nome is null	then set nome="";
    end if;
	return (Select round(std(mr_preço*mr_quantidade),2)
		from medicamentoReceitaFarmacia mr
		where (sfe_dtCancelada is not null OR sfe_dtEmitida is not null )and sfe_dtPagamento is null and farmacia_nome = nome);	
end //
DELIMITER ;
select stdDeFarmacia("Farmácia Santo Remédio");

-- Funçao que devolve, para cada farmácia que tenha um nome igual ao inserido,
-- o numero total das faturas que tenham sido ou emitdas ou canceladas.
drop function sumDeFarmacia;
DELIMITER //
Create function sumDeFarmacia  (nome varchar(50))
returns int
NOT DETERMINISTIC
begin
	if nome is null	then set nome="";
    end if;
	return (Select round(sum(mr_preço*mr_quantidade),2)
		from medicamentoReceitaFarmacia mr
		where (sfe_dtCancelada is not null OR sfe_dtEmitida is not null )and sfe_dtPagamento is null and farmacia_nome = nome);	
end //
DELIMITER ;
select sumDeFarmacia("Farmácia Santo Remédio");


-- Verifica se a data da fatura tem, 30 dias ou menos, ou se tem entre 30 e 60 dias
drop function calculoDataFatura;
DELIMITER //
Create function calculoDataFatura  (dataFatura timestamp)
returns varchar(50)
NOT DETERMINISTIC
begin
	if timestampdiff(day,dataFatura, sysdate())>30 and timestampdiff(day,dataFatura, sysdate())<60 then return "verificar pagamento";
    elseif timestampdiff(day,dataFatura, sysdate())<=30 then return "emitir pagamento";
    end if;
end //
DELIMITER ;
select calculoDataFatura('2020-06-14');

-- Verifica se o cliente está ativo, inserindo o seu nif
drop function clienteAtivoViaCliente;
DELIMITER //
Create function clienteAtivoViaCliente  (nif int)
returns varchar(50)
NOT DETERMINISTIC
begin
	declare dataFatura timestamp;
    set dataFatura= (select min(sftr_horaFim) from utente u
		join receita r on u.nifUtente=r.receita_nifUtente
		join servico_receita sr on r.idReceita=sr.sr_idReceita
		join servico_fatura sf on sr.sr_idServico=sf.sftr_idFatura
        where u.nifUtente=nif);
	if timestampdiff(month,dataFatura, sysdate())<12  then return "cliente ativo";
    else return "cliente inativo";
    end if;
end //
DELIMITER ;
select clienteAtivoViaCliente(704309616);


-- Verifica se o cliente está ativo, inserindo o id da fatura
drop function clienteAtivoViaFatura;
DELIMITER //
Create function clienteAtivoViaFatura  (id int)
returns varchar(50)
NOT DETERMINISTIC
begin
	declare dataFatura timestamp;
    set dataFatura= (select min(sftr_horaFim)
		from servico_fatura
        where sftr_idFatura=id);
	if timestampdiff(month,dataFatura, sysdate())<12  then return "cliente ativo";
    else return "cliente inativo";
    end if;
end //
DELIMITER ;

-- Devolve o preço total da fatura inserida
drop function valorTotalDaFatura;
DELIMITER //
Create function valorTotalDaFatura  (id int)
returns varchar(50)
NOT DETERMINISTIC
begin
	return (select sftr_preçoTotal from servico_fatura where id = sftr_idFatura);
end //
DELIMITER ;
select valorTotalDaFatura(6);
select clienteAtivoViaFatura(6);

-- Devolve o sumatorio do preco total de todas as faturas
Drop function getFaturacaoDiaria;
Delimiter //
Create function getFaturacaoDiaria()
returns double
not deterministic
begin 
	return (Select sum(sftr_preçoTotal) From servico_fatura);
end //
Delimiter ;
