-- Tentativa de inserção de um utente que te menos de 18 anos
Call sp_InsertUtente("623432445", "Margarida Monteiro", "2003-09-08", "Rua Margarida Monteiro", "2234-324", 
						'F', "962342442",NULL, @InsertUtenteInvalidoIdadeResult);
Select @InsertUtenteInvalidoIdadeResult;					

-- Tentativa de inserção de um utente que tem o género inválido
Call sp_InsertUtente("623432445", "Margarida Monteiro", "1987-09-22", "Rua Margarida Monteiro", "2234-324", 
						'A', "962342442",NULL, @InsertUtenteInvalidoGeneroResult);
Select @InsertUtenteInvalidoGeneroResult;
                        
-- Inserção de um novo utente
Call sp_InsertUtente("623432445", "Margarida Monteiro", "1987-09-22", "Rua Margarida Monteiro", "2234-324", 
						'F', "962342442",NULL, @InsertUtenteValidoResult);
Select @InsertUtenteValidoResult;


-- Tentativa de inserção de um médico que tem o género inválido
Call sp_InsertMedico(null, "Fábio Oliveira", "Hospital Garcia da Horta", 'A', NULL, 
						"fabio.oliveira@gmail.com", @InsertMedicoInvalidoGeneroResult);
Select @InsertMedicoInvalidoGeneroResult;

-- Inserção de um novo médico
Call sp_InsertMedico(null, "Fábio Oliveira", "Hospital Garcia da Horta", 'M', NULL, 
						"fabio.oliveira@gmail.com", @InsertMedicoValidoResult);
Select @InsertMedicoValidoResult;

-- Inserção de uma nova farmácia
call sp_InsertFarmacia(null,"Farmácia Confiança", "Rua Confiança", "296-272", "212834374", 
						"farmacia.confiança@gmail.com", @InsertFarmaciaResult);
Select @InsertFarmaciaResult;

-- Tentativa de inserção de um farmacêutico que tem a idade inválido
Call sp_InsertFarmaceutico (null, "Rodrigo Costa", "Rua Rodrigo Costa", 
							"2234-455", "2002-08-24", 5, 'M', 
                            "917238923", "rodrigo.costa@gmail.com",  @InsertFarmaceiticoInvalidoIdadeResult);
Select @InsertFarmaceiticoInvalidoIdadeResult;

-- Tentativa de inserção de um farmacêutico numa farmácia inexistente
Call sp_InsertFarmaceutico (null, "Rodrigo Costa", "Rua Rodrigo Costa", 
							"2234-455", "1981-02-07", 99, 'M', 
                            "917238923", "rodrigo.costa@gmail.com",  @InsertFarmaceiticoInvalidoFarmaciaResult);
Select @InsertFarmaceiticoInvalidoFarmaciaResult;

-- Tentativa de inserção de um farmacêutico que tem o género inválido
Call sp_InsertFarmaceutico (null, "Rodrigo Costa", "Rua Rodrigo Costa", 
							"2234-455", "1981-02-07", 5, 'A', 
                            "917238923", "rodrigo.costa@gmail.com",  @InsertFarmaceiticoInvalidoGeneroResult);
Select @InsertFarmaceiticoInvalidoGeneroResult;

-- Inserção de um novo farmacêutico
Call sp_InsertFarmaceutico (null, "Rodrigo Costa", "Rua Rodrigo Costa", 
							"2234-455", "1981-02-07", 5, 'M', 
                            "917238923", "rodrigo.costa@gmail.com",  @InsertFarmaceiticoValidoResult);
Select @InsertFarmaceiticoValidoResult;

-- Tentativa de inserção de uma nova receita cujo o médico não existe
Call sp_InsertReceita(99,"623432445", @InsertReceitaInvalidaIdMedicoResult);
Select @InsertReceitaInvalidaIdMedicoResult;

-- Tentativa de inserção de uma nova receita cujo o utente não existe
Call sp_InsertReceita(8,"999999999", @InsertReceitaInvalidaNifUtenteResult);
Select @InsertReceitaInvalidaNifUtenteResult;

-- Inserção de uma nova receita
Call sp_InsertReceita(8,"623432445", @InsertReceitaValidaResult);
Select @InsertReceitaValidaResult;

-- Tentativa de inserção de um medicamento numa receita inexistente
call sp_InsertMedicamentoIntoReceita(99, "Aerius", 3, 4.99, @InsertMedicamentoIntoReceitaInvalidoIdReceitaResult);
Select @InsertMedicamentoIntoReceitaInvalidoIdReceitaResult;

-- Tentativa de inserção de um medicamento numa receita onde o medicamento é inexistente
call sp_InsertMedicamentoIntoReceita(14, "AAAAA", 3, 4.99, @InsertMedicamentoIntoReceitaInvalidoMedicamentoResult);
Select @InsertMedicamentoIntoReceitaInvalidoMedicamentoResult;

-- Inserção de um medicamento numa receita
call sp_InsertMedicamentoIntoReceita(14, "Aerius", 3, 4.99, @InsertMedicamentoIntoReceitaValidoResult);
Select @InsertMedicamentoIntoReceitaValidoResult;

-- Tentativa de inserção de um medicamento numa farmácia inexistente
Call sp_InsertMedicamentoIntoFarmacia(99, "Kompensan-s", @InsertMedicamentoIntoFarmaciaInvalidoIdFarmaciaResult);
Select @InsertMedicamentoIntoFarmaciaInvalidoIdFarmaciaResult;

-- Tentativa de inserção de um medicamento inexistente numa farmácia
Call sp_InsertMedicamentoIntoFarmacia(5, "AAAAAAA", @InsertMedicamentoIntoFarmaciaInvalidoMedicamentoResult);
Select @InsertMedicamentoIntoFarmaciaInvalidoMedicamentoResult;

-- Inserção de um medicamento numa farmácia
Call sp_InsertMedicamentoIntoFarmacia(5, "Kompensan-s", @InsertMedicamentoIntoFarmaciaValidoResult);
Select @InsertMedicamentoIntoFarmaciaValidoResult;

-- Tentativa de inserção de um novo serviço com uma avaliação inválida
Call sp_InsertNewServico("AAA", "2020-06-18 15:34:10", "2020-06-18 15:41:39", 5, 21, 14, "paga", 
							"2020-06-18", @InsertServicoInvalidoAvaliacaoResult);
Select @InsertServicoInvalidoAvaliacaoResult;						

-- Tentativa de inserção de um novo serviço com a data/hora de início superior à data/hora do fim
Call sp_InsertNewServico("Bom", "2020-06-19 15:34:10", "2020-06-18 15:41:39", 5, 21, 14, "paga", 
							"2020-06-18", @InsertServicoInvalidoDataHoraResult);
Select @InsertServicoInvalidoDataHoraResult;

-- Tentativa de inserção de um novo serviço numa farmácia inexistente
Call sp_InsertNewServico("Bom", "2020-06-18 15:34:10", "2020-06-18 15:41:39", 99, 21, 14, "paga", 
							"2020-06-18", @InsertServicoInvalidoIdFarmaciaResult);
Select @InsertServicoInvalidoIdFarmaciaResult;

-- Tentativa de inserção de um novo serviço feito por um farmaceutico inexistente
Call sp_InsertNewServico("Bom", "2020-06-18 15:34:10", "2020-06-18 15:41:39", 5, 99, 14, "paga", 
							"2020-06-18", @InsertServicoInvalidoIdFarmaceuticoResult);
Select @InsertServicoInvalidoIdFarmaceuticoResult;

-- Tentativa de inserção de um novo serviço com uma receita inexistente
Call sp_InsertNewServico("Bom", "2020-06-18 15:34:10", "2020-06-18 15:41:39", 5, 21, 99, "paga", 
							"2020-06-18", @InsertServicoInvalidoIdReceitaResult);
Select @InsertServicoInvalidoIdReceitaResult;

-- Tentativa de inserção de um novo serviço com um estado inválido
Call sp_InsertNewServico("Bom", "2020-06-18 15:34:10", "2020-06-18 15:41:39", 4, 20, 13, "aaa", 
							"2020-06-18", @InsertServicoInvalidoEstadoResult);
Select @InsertServicoInvalidoEstadoResult;

-- Inserção de um novo serviço
Call sp_InsertNewServico("Bom", "2020-06-18 15:34:10", "2020-06-18 15:41:39", 5, 21, 14, "paga", 
							"2020-06-18", @InsertServicoValidoResult);
Select @InsertServicoValidoResult;

-- Testes - UPDATES
-- Tentativa de atualização de um utente inexistente
Call sp_updateutente("999999999","Margarida Monteirooo",NULL, NULL, NULL, NULL, NULL, 
						"margarida.monteiro@gmail.com", @UpdateUtenteInvalidoNifResult);
Select @UpdateUtenteInvalidoNifResult;

-- Atualização do nome e adição de um email do utente com o NIF = 623432445 
Call sp_updateutente("623432445","Margarida Monteirooo",NULL, NULL, NULL, NULL, NULL, 
						"margarida.monteiro@gmail.com", @UpdateUtenteValidoResult);
Select @UpdateUtenteValidoResult;

Select * from contactomedico where cm_idMedico=7;
Select * from medico;
-- Tentativa de atualização dos dados de um médico inxesistente
call sp_UpdateMedico(99, "Fábio Oliveiraaa", NULL, NULL, "965126234",NULL, @UpdateMedicoInvalidoResult);
Select @UpdateMedicoInvalidoResult;

-- Atualização do nome e adição de um número de telefone ao médico com o ID=8
call sp_UpdateMedico(8, "Fábio Oliveiraaa", NULL, NULL, "965126234",NULL, @UpdateMedicoValidoResult);
Select @UpdateMedicoValidoResult;