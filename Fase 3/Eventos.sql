Drop table faturacao_diaria;
Create table if not exists faturacao_diaria(
	id int primary key auto_increment,
    faturacao double not null,
    data date not null
);

Drop event event_faturacao_diaria;
Create event event_faturacao_diaria
on Schedule every 24 hour
Do
	Insert into faturacao_diaria(faturacao,data)values(round(getFaturacaoDiaria(),2), now());
    
Select *  from faturacao_diaria;
