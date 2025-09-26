use bdprojeto;
-- QUERYS:

-- Query que seleciona os utentes que solicitaram um serviço na farmácia "Farmácia Bem Estar", juntamente com
-- a data em que solicitaram, que são maiores de 18 anos e do sexo masculino(utilizando uma view).
Select utente_nome as "Nome Utente", utente_genero as "Género", 
	timestampdiff(year,utente_dtNasc,sysdate()) as "Idade", 
	farmacia_nome as "Farmácia em que foi realizado o serviço",
    date_format(sftr_horaInicio, '%Y-%c-%d') as "Data do Serviço"
From utenteFarmaciaServico
Where idFarmacia=(Select idFarmacia From farmacia where farmacia_nome="Farmácia Bem Estar") 
	AND utente_genero="M"
    AND timestampdiff(year,utente_dtNasc,sysdate())>18;

-- ---------------------------------------------------------------------------
-- Query que seleciona todas as fatura emitas(mostrando a data em que o serviço foi prestado e quanto tempo dorou) 
-- por farmacêuticas (ou seja sexo feminino), com mais de 18 anos e que trabalham na farmácia "Farmácia Farmais"
-- (utilizando uma view). Notar que uma fatura paga também é emitida.

Select farmaceutico_nome as "Nome Farmacêutico",
		timestampdiff(year,farmaceutico_dtNasc,sysdate()) as "Idade", 
        farmaceutico_genero as "Género",
		farmacia_nome as "Farmácia", 
        estado_descricao as "Descrição",  
        sfe_dtEmitida as "Data em que foi emitida"
From farmaceuticoFarmaciaServico
Where farmaceutico_genero="F" 
	AND timestampdiff(year,farmaceutico_dtNasc,sysdate()) > 18
    AND farmacia_nome = "Farmácia Farmais"
    AND sfe_dtEmitida is not null;

-- ---------------------------------------------------------------------------
-- Query que seleciona todos os farmaceuticos que tiverem o seu serviço avaliado em "Bom",  
-- em que o preço total da fatura é inferior à média do preço total de todas as farmácias 
-- e o seu género é masculino

Select farmaceutico_nome as "Nome Farmaceutico", farmaceutico_genero as "Género", 
	sftr_avaliacao as "Avaliação", sftr_preçoTotal as "Preço Total"
From farmaceuticoServico
Where sftr_avaliacao="Bom" AND sftr_preçoTotal<(Select avg(sftr_preçoTotal) From servico_fatura) 
	and farmaceutico_genero="M";
    
-- ---------------------------------------------------------------------------
-- Query que seleciona o número de farmacêuticos que trabalham em cada farmácia, agrupado por farmácia e
-- ordenado pelo o nome da mesma.

Select farmacia_nome as "Farmácia", count(idFarmaceutico) as "Número de Farmacêuticos" 
from farmaceutico, farmacia
where  farmaceutico_idFarmacia=idFarmacia
group by farmaceutico_idFarmacia
order by farmacia_nome;

-- ---------------------------------------------------------------------------
-- Query que seleciona o nome do utente juntamente com o nome do médico que receitou a receita (ao utente),
-- mais o preço total/final da fatura, a date em que o serviço foi realizado e a duração do serviço, ordenada 
-- pelo o nome do utente.

Select us.utente_nome as "Nome Utente", medico_nome as "Nome Médico", sftr_preçoTotal as "Preço Total",
date_format(sftr_horaInicio, '%Y-%c-%d') as "Data do Serviço", 
time_format(timediff( sftr_horaFim,sftr_horaInicio), '%H:%i:%s') as "Duração do Serviço"
From UtenteServico us
order by us.utente_nome; 

-- ---------------------------------------------------------------------------
-- Query que seleciona, para cada farmácia que tenha "em" no nome, o máximo, o mínimo, a média e o desvio
-- padrão das faturas que tenham sido ou emitdas ou canceladas, agrupado por farmácia.

Select farmacia_nome as "Farmácia", 
	   round(max(mr_preço*mr_quantidade),2) as 'Preço Total Máximo',
       round(min(mr_preço*mr_quantidade),2) as 'Preço Total Mínimo',
       round(avg(mr_preço*mr_quantidade),2) as 'Média do Preço Total',
       round(std(mr_preço*mr_quantidade),2) as 'Desvio Padrão do Preço Total'
from medicamentoReceitaFarmacia mr
where (sfe_dtCancelada is not null OR sfe_dtEmitida is not null )and sfe_dtPagamento is null
group by farmacia_nome 
having farmacia_nome like "%em%";

-- --------------------------------------------------------------------
-- Query que seleciona a avaliação e o respetivo farmacêutico agrupado e ordenado pelo id do servico.

Select idServico as "Id Servico", farmaceutico_nome as "Nome Farmacêutico", sftr_avaliacao as "Avaliação" 
from servico_fatura
join servico_farmaceutico on idServico=sfrmctc_idServico
join farmaceutico on sfrmctc_idFarmaceutico=idFarmaceutico
group by idServico
having sftr_avaliacao in ("Bom", "Excelente")
order by idServico;

-- ---------------------------------------------------------------------------
-- Query que une os utentes com os farmacêuticos, mostrando o nome, a idade e o género de cada um, 
-- ordenada pelo nome.

(Select utente_nome as "Nome", timestampdiff(year,utente_dtNasc,sysdate())as "Idade", utente_genero as "Género"
From utente) 
UNION
(Select farmaceutico_nome, timestampdiff(year,farmaceutico_dtNasc,sysdate()), farmaceutico_genero
From farmaceutico) order by nome;

-- ---------------------------------------------------------------------------
-- Query que seleciona todos os medicamentos existentes e as respetivas farmácias em que se encotram (podendo
-- haver medicamentos que não estejam inseridos em nenhuma delas), ordenada pelo o nome da farmácia.  

Select farmacia_nome as "Farmácia", medicamento_nome as "Medicamento", medicamento_qtd as "Quantidade em Stock"
From farmacia
right join farmacia_medicamento on idFarmacia=fm_idFarmacia
right join medicamento on fm_numRegisto=numRegisto
order by farmacia_nome;

-- VIEWS: 

-- View que liga o utente à farmácia onde o serviço foi solicitado
Create view utenteFarmaciaServico as 
Select * From utente u
join receita r on u.nifUtente=r.receita_nifUtente
join servico_receita sr on r.idReceita=sr.sr_idReceita
join servico_fatura sftr on sr.sr_idServico = sftr.idServico
join servico_farmacia sf on sr.sr_idServico=sf.sfrmc_idServico
join farmacia f on sfrmc_idFarmacia=f.idFarmacia;

-- View que une o farmaceutico à fatura e ao seu estado, e à farmácia em que realizou o serviço
Create view farmaceuticoFarmaciaServico as
Select * From farmaceutico frmctc
join farmacia f on frmctc.farmaceutico_idFarmacia=f.idFarmacia
join servico_farmaceutico sfrmctc on frmctc.idFarmaceutico=sfrmctc.sfrmctc_idFarmaceutico
join servico_fatura sftr on sfrmctc.sfrmctc_idServico=sftr.idServico
join servico_fatura_estado sfe on sftr.idServico=sfe.sfe_idServico
join estado e on sfe.sfe_idEstado=e.idEstado;

-- View que relaciona os dados do serviço com o respetivo farmaceutico
Create view farmaceuticoServico as
Select * From farmaceutico frmctc
join servico_farmaceutico sfrmctc on frmctc.idFarmaceutico=sfrmctc.sfrmctc_idFarmaceutico
join servico_fatura sftr on sfrmctc.sfrmctc_idServico=sftr.idServico;

-- View que une o utente à receita
Create view utenteReceita as
Select * from utente u
join receita r on u.nifUtente=r.receita_nifUtente;

-- View que une o utente ao médico pela receita
Create view utenteMedico as
Select * from utenteReceita
join medico on idMedico = receita_idMedico;

-- View que une a view "utenteMedico" ao serviço/fatura
Create view utenteServico as
Select * from utenteMedico
join servico_receita sr on idReceita = sr.sr_idReceita
join servico_fatura sf on sr.sr_idServico=sf.idServico;

-- View que une os medicamentos de uma receita com o serviço onde essa receita é utilizado 
-- com o estado da fatura
Create view medicamentoReceitaFarmacia as 
Select *
from medicamento_receita mr
join medicamento m on mr.mr_numRegisto=m.numRegisto 
join farmacia_medicamento fm on fm.fm_numRegisto= m.numRegisto
join farmacia f on f.idFarmacia = fm.fm_idFarmacia
join servico_receita sr on mr.mr_idReceita=sr.sr_idReceita
join servico_fatura_estado sfe on sr.sr_idServico = sfe.sfe_idServico
join estado on sfe.sfe_idEstado = idEstado;