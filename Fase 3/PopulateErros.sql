use bdprojeto;

-- Não cumpre com a restrição do utente ter que ter no mínimo 18 anos. Esta restrição também se encontra na
-- tabela "farmaceutico"
Insert into utente values (756432278, "Luís Santos", "2005-08-09", "Rua Luís Santos" , "2730-350", "M");

-- Não cumpre com a restrição do género do utente ter que ser 'F' ou 'M' ou 'O'. Esta restrição também se
-- encotra nas tabelas "farmaceutico" e "medico"
Insert into utente values (756432278, "Teste", "1990-08-09", "Rua Teste" , "2730-350", "A");

-- Não cumpre com a restrição de na tabela servico_fatura_estado, uma das datas tem estar pelo menos preenchida
Insert into servico_fatura_estado values(99,99,null,null,null);

-- Não cumpre com a restrição de que na tabela estado, o atributo "estado_descricao" só pode ter os seguintes
-- valores: paga,emitida,cancelada.
Insert into estado values(null, "teste");

-- Não cumpre com a restrição de que o atributo "tpContacto" das tabelas "contactoUtente" só pode ter dois 
-- critérios(telefone ou email). Esta restrição também se encontra nas tabelas "contactoMedico" e 
-- "contactoFarmaceutico"
Insert into contactoUtente values(773262349, "teste", 999999999);

-- Não cumpre com a restrição de, na tabela "servico_fatura" o atributo "sftr_horaInicio" tem que ser inferior ao 
-- atributo "sftr_horaFim".
Insert into servico_fatura values (null, "Bom", 99, 99.99, "2020-07-08 11:30:21", "2020-07-08 10:30:21", "Levantamento de medicamento(s)");

-- Não cumpre com a restrição de, na tabela "servico_fatura" o atributo "sftr_avaliacao" tem apenas 3 critérios
-- (mau,bom,excelente)
Insert into servico_fatura values (null, "teste", 99, 99.99, "2020-07-08 11:30:21", "2020-07-08 12:30:21", "Levantamento de medicamento(s)");
 
 



