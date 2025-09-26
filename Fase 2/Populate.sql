-- Script de inserção de dados --

use bdprojeto;

-- Inserção de dados na tabela "medico"
Insert into medico values(null,"Isabel Silva", "Hospital da Luz", 'F');
Insert into medico values(null,"Eduarde Santos", "Hospital Garcia da Horta", 'M');
Insert into medico values(null,"Margarida Ferreira", "Hospital São João", 'F');
Insert into medico values(null,"Rodrigo Gomes", "Hospital da Luz", 'M');
Insert into medico values(null,"Beatriz Teixeira", "Hospital do Barreiro", 'F');
    
-- Inserção de dados na tabela "contactoMedico"	
Insert into contactoMedico values(1, "telefone", "967263284");
Insert into contactoMedico values(1, "telefone", "917462893");
Insert into contactoMedico values(1, "email ", "isabel.silva@gmail.com");
Insert into contactoMedico values(2, "telefone", "927562802");
Insert into contactoMedico values(2, "email", "eduardo.santos@gmail.com");
Insert into contactoMedico values(3, "telefone", "921832934");
Insert into contactoMedico values(3, "email", "margarida.ferreira@gmail.com");
Insert into contactoMedico values(4, "telefone", "961231567");
Insert into contactoMedico values(5, "email", "beatriz.teixeira@gmail.com");

-- Inserção de dados na tabela "utente"
Insert into utente values(746259175, "Miguel Pereira", "1993-05-23", "Rua Miguel Pereira", "2834-220", "M");
Insert into utente values(733221623, "António Alves", "1999-08-23", "Rua António Alves", "2835-240", "M");
Insert into utente values(750677878, "Filipa Cardoso", "1973-11-02", "Rua Filipia Cardoso", "2830-190", "F");
Insert into utente values(704309616, "Ana Cruz", "1984-02-14", "Rua Ana Cruz", "2840-870", "F");
Insert into utente values(766677163, "Lucas Reis", "2000-09-18", "Rua Lucas Reis", "2830-358", "M");
Insert into utente values(749311180, "Pedro Pinheiro", "2002-01-30", "Rua Pedro Pinheiro", "2830-190", "M");
Insert into utente values(773262349, "José Gomes", "1980-08-10", "Rua José Gomes", "2840-250", "M");
Insert into utente values(768916659, "Ricardo Oliveira", "1953-11-27", "Rua Ricardo Gomes", "2640-352", "M");
Insert into utente values(786451384, "Ana Cabral", "2001-03-20", "Rua Ana Cabral", "2839-602", "F");
Insert into utente values(705446407, "Gonçalo Pedro", "2000-07-14", "Rua Gonçalo Pedro", "2890-964", "M");
Insert into utente values(727065246, "Ruben Martins", "1998-06-17", "Rua Ruben Martins", "2826-127", "M");

-- Inserção de dados na tabela "contactoUtente"
Insert into contactoUtente values(746259175, "telefone", "963836291");
Insert into contactoUtente values(746259175, "email", "miguel.pereira@gmail.com");
Insert into contactoUtente values(733221623, "telefone", "918464829");
Insert into contactoUtente values(750677878, "telefone", "927493021");
Insert into contactoUtente values(750677878, "telefone", "955638492");
Insert into contactoUtente values(704309616, "email", "ana.cruz@gmail.com");
Insert into contactoUtente values(766677163, "email", "lucas.reis@gmail.com");
Insert into contactoUtente values(766677163, "telefone", "965273912");
Insert into contactoUtente values(749311180, "telefone", "938748021");
Insert into contactoUtente values(749311180, "email ", "pedro.pinheiro@gmail.com");
Insert into contactoUtente values(773262349, "telefone", "927973940");
Insert into contactoUtente values(768916659, "telefone", "936547761");
Insert into contactoUtente values(768916659, "email", "ricardo.oliveira@gmail.com");
Insert into contactoUtente values(786451384, "telefone", "965458433");
Insert into contactoUtente values(786451384, "telefone", "958362820");
Insert into contactoUtente values(705446407, "telefone", "964327439");
Insert into contactoUtente values(727065246, "email", "ruben.martins@gmail.com");


-- Inserção de dados na tabela "farmacia"
Insert into farmacia values(null, "Farmácia Bem Estar", "Rua Bem Estar", "2850-320", "212439239", "farmacia.bem.estar@gmail.com");
Insert into farmacia values(null, "Farmácia Santo Remédio", "Rua Santo Remédio", "2820-190", "212123533", "farmacia.santo.remedio@gmail.com");
Insert into farmacia values(null, "Farmácia Farmais", "Rua Farmais", "2830-760", "212863910", "farmacia.farmais@gmail.com");

-- Inserção de dados na tabela "farmaceutico"
Insert into farmaceutico values(null, "Bernardo Pacheco", "Rua Bernardo Pacheco", "2820-190", "1992-07-25", 1, "M");
Insert into farmaceutico values(null, "Helena Torres", "Rua Helena Torres", "2830-352", "2000-11-05", 1, "F");
Insert into farmaceutico values(null, "Bruno Amorim", "Rua Bruno Amorim", "2810-971", "1987-03-31", 2, "M");
Insert into farmaceutico values(null, "Amanda Paiva", "Rua Amanda Paiva", "2850-450", "1975-12-09", 3, "F");
Insert into farmaceutico values(null, "Sofia Dias", "Rua Sofia Dias", "2822-300", "1984-08-10", 3, "F");
Insert into farmaceutico values(null, "João Valente", "Rua João Valente", "2831-910", "1969-04-28", 3, "M");
Insert into farmaceutico values(null, "Alexandre Tavares", "Rua Alexandre Tavates", "2833-939", "1962-05-12", 1, "M");
Insert into farmaceutico values(null, "Teresa Oliveira", "Rua Teresa Oliveira", "2836-840", "1999-02-13", 2, "F");
Insert into farmaceutico values(null, "Diogo Pita", "Rua Diogo Pita", "2877-797", "1999-04-25", 1, "M");

-- Inserção de dados na tabela "contactoFarmacuetico"
Insert into contactoFarmaceutico values(1, "telefone", "937236291");
Insert into contactoFarmaceutico values(2, "telefone", "92588538");
Insert into contactoFarmaceutico values(2, "email", "helena.torres@gmail.com");
Insert into contactoFarmaceutico values(3, "email", "bruno.amorim@gmail.com");
Insert into contactoFarmaceutico values(4, "telefone", "916765298");
Insert into contactoFarmaceutico values(4, "telefone", "965322338");
Insert into contactoFarmaceutico values(5, "telefone", "986273816");
Insert into contactoFarmaceutico values(5, "email", "sofia.dias@gmail.com");
Insert into contactoFarmaceutico values(6, "telefone", "957762893");
Insert into contactoFarmaceutico values(7, "telefone", "933158360");
Insert into contactoFarmaceutico values(9, "email", "teresa.oliveira@gmail.com");
Insert into contactoFarmaceutico values(9, "telefone", "974527182");

-- Inserção de dados na tabela "estado"
Insert into estado values(null, "paga");
Insert into estado values(null, "cancelada");
Insert into estado values(null, "emitida");

-- Inserção de dados na tabela "medicamento"
Insert into medicamento values (null, "Kompensan-s", 34);
Insert into medicamento values (null, "Brufen", 41);
Insert into medicamento values (null, "Maxilase", 16);
Insert into medicamento values (null, "Paracetamol", 8); 
Insert into medicamento values (null, "Aerius", 22);
Insert into medicamento values (null, "Xanax", 29);
Insert into medicamento values (null, "Dormidina", 5);

-- Inserção de dados na tabela "farmacia_medicamento"
Insert into farmacia_medicamento values(1, 1);
Insert into farmacia_medicamento values(1, 2);
Insert into farmacia_medicamento values(1, 3);
Insert into farmacia_medicamento values(1, 4);
Insert into farmacia_medicamento values(2, 1);
Insert into farmacia_medicamento values(2, 3);
Insert into farmacia_medicamento values(3, 4);
Insert into farmacia_medicamento values(3, 2);
Insert into farmacia_medicamento values(3, 5);
Insert into farmacia_medicamento values(1, 5);
Insert into farmacia_medicamento values(2, 6);

-- Inserção de dados na tabela "receita"
Insert into receita values(null, 1, 750677878);
Insert into receita values(null, 2, 733221623);
Insert into receita values(null, 3, 749311180);
Insert into receita values(null, 4, 766677163);
Insert into receita values(null, 5, 704309616);
Insert into receita values(null, 5, 704309616);
Insert into receita values(null, 2, 773262349);
Insert into receita values(null, 3, 768916659);
Insert into receita values(null, 5, 786451384);
Insert into receita values(null, 1, 705446407);
Insert into receita values(null, 4, 727065246);
Insert into receita values(null, 3, 766677163);


-- Inserção de dados na tabela "medicamento_receita"
Insert into medicamento_receita values (1,3, 2, 15.25);
Insert into medicamento_receita values (2,2, 1, 12.00);
Insert into medicamento_receita values (3,4, 3, 9.95);
Insert into medicamento_receita values (4,3, 1, 15.25);
Insert into medicamento_receita values (5,1, 1, 8.95);
Insert into medicamento_receita values (5,2, 2, 12.00);
Insert into medicamento_receita values (8,4, 1, 9.95);
Insert into medicamento_receita values (9,5, 1, 4.99);
Insert into medicamento_receita values (9,6, 1, 6.20);
Insert into medicamento_receita values (10,5, 2, 4.99);
Insert into medicamento_receita values (11,4, 1, 12.00);
Insert into medicamento_receita values (12,1, 2, 9.95);

-- Inserção de dados na tabela "servico_fatura"
Insert into servico_fatura values (null, "Bom", 1, 32.95, "2020-04-20 14:32:10", "2020-04-20 14:38:25", "Levantamento de medicamto(s)");
Insert into servico_fatura values (null, "Mau", 2, 30.50, "2020-05-08 09:15:54", "2020-05-08 09:30:10", "Levantamento de medicamto(s)");
Insert into servico_fatura values (null, "Excelente", 3, 15.25, "2020-04-14 17:57:10", "2020-04-14 18:00:39", "Levantamento de medicamto(s)");
Insert into servico_fatura values (null, "Bom", 4, 29.85, "2020-03-31 23:52:17", "2020-04-01 00:02:43", "Levantamento de medicamto(s)");
Insert into servico_fatura values (null, "Mau", 5, 12.00, "2020-06-01 11:07:24", "2020-06-01 11:54:25", "Levantamento de medicamto(s)");
Insert into servico_fatura values (null, "Excelente", 6, 9.25, "2020-01-05 13:23:54", "2020-01-05 13:26:15", "Levantamento de medicamto(s)");
Insert into servico_fatura values (null, "Bom", 7, 11.19, "2020-05-16 12:58:43", "2020-05-16 13:03:06", "Levantamento de medicamto(s)");
Insert into servico_fatura values (null, "Mau", 8, 9.98, "2020-04-26 08:10:14", "2020-04-26 08:32:17", "Levantamento de medicamto(s)");

-- Inserção de dados na tabela "servico_receita"
Insert into servico_receita values(1,5);
Insert into servico_receita values(2,1);
Insert into servico_receita values(3,4);
Insert into servico_receita values(4,3);
Insert into servico_receita values(5,2);
Insert into servico_receita values(6,8);
Insert into servico_receita values(7,9);
Insert into servico_receita values(8,10);

-- Inserção de dados na tabela "servico_fatura_estado"
Insert into servico_fatura_estado values(1,1,null, "2020-04-20", "2020-04-20");
Insert into servico_fatura_estado values(2,2,"2020-05-08", null, null);
Insert into servico_fatura_estado values(3,3,null, "2020-04-14", null);
Insert into servico_fatura_estado values(4,3,null, "2020-04-01", null);
Insert into servico_fatura_estado values(5,1,null, "2020-06-01", "2020-06-02");
Insert into servico_fatura_estado values(6,1,null, "2020-01-05", "2020-01-05");
Insert into servico_fatura_estado values(7,3,null, "2020-05-16", null );
Insert into servico_fatura_estado values(8,2,"2020-04-26", null, null);

-- Inserção de dados na tabela "servico_farmacia"
Insert into servico_farmacia values(1,2);
Insert into servico_farmacia values(2,3);
Insert into servico_farmacia values(3,2);
Insert into servico_farmacia values(4,1);
Insert into servico_farmacia values(5,3);
Insert into servico_farmacia values(6,1);
Insert into servico_farmacia values(7,1);
Insert into servico_farmacia values(8,2);


-- Inserção de dados na tabela "servico_farmaceutico"
Insert into servico_farmaceutico values(1,2);
Insert into servico_farmaceutico values(2,1);
Insert into servico_farmaceutico values(3,4);
Insert into servico_farmaceutico values(4,1);
Insert into servico_farmaceutico values(5,5);
Insert into servico_farmaceutico values(6,2);
Insert into servico_farmaceutico values(7,7);
Insert into servico_farmaceutico values(8,9);
