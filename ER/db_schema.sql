-- *********************************************
-- * SQL MySQL generation                      
-- *--------------------------------------------
-- * DB-MAIN version: 11.0.2              
-- * Generator date: Sep 20 2021              
-- * Generation date: Tue Jun 10 08:50:44 2025 
-- * LUN file: /home/user/Desktop/Exercises/8:6:2025/SchemaER.lun 
-- * Schema: FULL SCHEMA LOGICAL v 2/1-1-1 
-- ********************************************* 


-- Database Section
-- ________________ 

DROP DATABASE IF EXISTS PRONTO_SOCCORSO;

create database if not exists PRONTO_SOCCORSO;
use PRONTO_SOCCORSO;


-- Tables Section
-- _____________ 

create table CARTELLE_CLINICHE (
     idCartella int not null auto_increment,
     CF varchar(50) not null,
     constraint IDCARTELLA_CLINICA primary key (idCartella),
     constraint FKregistrato_ID unique (CF));

create table COLORI (
     nome varchar(50) not null,
     nPazienti int not null,
     constraint IDCOLORE primary key (nome));

create table CONFEZIONI (
     aic int not null,
     nome varchar(50) not null,
     scatoleMagazzino int not null,
     tipologiaConfezione ENUM('unita_singole','solido','liquido') not null,
     giorniValiditaDaApertura int,
     pesoMaxGr int,
     capacitàMaxMl int,
     utilizziTot int,
     codice_farmaco int not null,
     nome_formato varchar(50) not null,
     constraint IDCONFEZIONE primary key (aic));

create table CONFEZIONI_IN_ORDINE (
     ID_ORDINE int not null,
     aic_confezione int not null,
     quantita_ordinata int not null,
     constraint IDQUANTITA_CONFEZIONI_IN_ORDINE primary key (aic_confezione, ID_ORDINE));

create table CONFEZIONI_IN_REPARTO (
     nome_reparto varchar(50) not null,
     aic_confezione int not null,
     quantita_utilizzata int not null,
     constraint IDCONFEZIONI_IN_REPARTO primary key (nome_reparto, aic_confezione));

create table CONSEGNE_REPARTO (
     ID_CONSEGNA int not null auto_increment,
     CF_Magazz varchar(50) not null,
     dataOra datetime not null,
     nome_reparto varchar(50) not null,
     ID_RICHIESTA int,
     constraint ID_ID primary key (ID_CONSEGNA),
     constraint IDCONSEGNA_REPARTO unique (CF_Magazz, dataOra));

create table COORDINATRICI_INFERMIERISTICHE (
     username varchar(50) not null,
     passwordCoordInf varchar(50) not null,
     CF varchar(50) not null,
     nome varchar(50) not null,
     cognome varchar(50) not null,
     constraint FKregistrCord_ID primary key (CF),
     constraint IDCOORDINATRICE_INFERMIERISTICA unique (username));

create table DIAGNOSI (
     ID_VISITA int not null,
     dataDiagnosi date not null,
     descrizione varchar(200) not null,
     CF_Med varchar(50) not null,
     constraint FKDIA_VIS_ID primary key (ID_VISITA));

create table DIMISSIONI (
     ID_VISITA int not null,
     dataDimissione date not null,
     note varchar(200) not null,
     CF_Med varchar(50) not null,
     constraint FKDIM_VIS_ID primary key (ID_VISITA));

create table ESAMI (
     ID_ESAME int not null auto_increment,
     dataOraCreazione datetime not null,
     ID_VIS int not null,
     nome varchar(50) not null,
     dataOraProgrammataEsecuzione datetime not null,
     CF_Med varchar(50) not null,
     in_reparto varchar(50) not null,
     constraint ID primary key (ID_ESAME),
     constraint IDESAME unique (ID_VIS, dataOraCreazione));

create table ESECUZIONI (
     ID_ESAME int not null,
     dataOraEsecuzione datetime not null,
     referto varchar(50),
     CF_Tec varchar(50) not null,
     constraint FKESE_ESA_ID primary key (ID_ESAME));

create table FARMACI (
     codice_farmaco int not null,
     nome varchar(50) not null,
     nome_produttore varchar(50) not null,
     constraint IDFARMACO_1_ID primary key (codice_farmaco),
     constraint IDFARMACO unique (nome_produttore, nome));

create table FARMACI_CON_PRINCIPIO (
     atc_principio int not null,
     codice_farmaco int not null,
     constraint IDCONTIENE primary key (codice_farmaco, atc_principio));

create table FORMATI (
     codice_farmaco int not null,
     nome varchar(50) not null,
     tipologiaFormato ENUM('unita_singole','solido','liquido') not null,
     nome_forma_farmaceutica varchar(50) not null,
     constraint IDFORMATO primary key (codice_farmaco, nome));

create table FORME_FARMACEUTICHE (
     nome varchar(50) not null,
     somministrazione varchar(50) not null,
     constraint IDFORMA_FARMACEUTICA primary key (nome));

create table INFERMIERI (
     username varchar(50) not null,
     passwordInf varchar(50) not null,
     CF varchar(50) not null,
     nome varchar(50) not null,
     cognome varchar(50) not null,
     constraint FKR_1 primary key (CF),
     constraint IDINFERMIERE unique (username));

create table MAGAZZINIERI (
     username varchar(50) not null,
     passwordMag varchar(50) not null,
     CF varchar(50) not null,
     nome varchar(50) not null,
     cognome varchar(50) not null,
     constraint FKregistrMag primary key (CF),
     constraint IDMAGAZZINIERE unique (username));

create table MEDICI (
     username varchar(50) not null,
     passwordMed varchar(50) not null,
     CF varchar(50) not null,
     nome varchar(50) not null,
     cognome varchar(50) not null,
     constraint FKregistrMed_ID primary key (CF),
     constraint IDMEDICO unique (username));

create table ORDINI (
     ID_ORDINE int not null auto_increment,
     CF_Magazz varchar(50) not null,
     dataOraInvio datetime not null,
     tipologiaOrdine ENUM('aperto','chiuso') not null,
     dataOraConsegna datetime,
     constraint ID_ID primary key (ID_ORDINE),
     constraint IDORDINE unique (CF_Magazz, dataOraInvio));

create table PAZIENTI (
     username varchar(50) not null,
     passwordPaz varchar(50) not null,
     CF varchar(50) not null,
     cognome varchar(50) not null,
     nome varchar(50) not null,
     dataNascita date not null,
     constraint FKR_ID primary key (CF),
     constraint IDPAZIENTE unique (username));

create table PRINCIPI_ATTIVI (
     atc int not null,
     nome varchar(50) not null,
     constraint IDPRINCIPIO_ATTIVO primary key (atc),
     constraint IDPRINCIPIO_ATTIVO_1 unique (nome));

create table PROCEDURE_TERAPEUTICHE (
     ID_PROCEDURA int not null auto_increment,
     dataOraCreazione datetime not null,
     ID_VISITA int not null,
     nome varchar(50) not null,
     note varchar(200) not null,
     CF_Med varchar(50) not null,
     constraint ID primary key (ID_PROCEDURA),
     constraint IDPROCEDURA_TERAPEUTICA unique (ID_VISITA, dataOraCreazione));

create table PRODUTTORI (
     nome varchar(50) not null,
     constraint IDPRODUTTORE primary key (nome));

create table QUANTITA_CONFEZIONI_RICHIESTE (
     ID_RICHIESTA int not null,
     aic_confezione int not null,
     quantità int not null,
     constraint IDQUANTITA_CONFEZIONI_RICHIESTE primary key (aic_confezione, ID_RICHIESTA));

create table REPARTI (
     nome varchar(50) not null,
     constraint IDREPARTO_ID primary key (nome));

create table RICHIESTE_ESPLICITE_FARMACI (
     ID_RICHIESTA int not null auto_increment,
     CF_Med varchar(50) not null,
     dataOra datetime not null,
     nome_reparto varchar(50) not null,
     completata boolean not null,
     constraint ID primary key (ID_RICHIESTA),
     constraint IDRICHIESTA_ESPLICITA_FARMACI unique (CF_Med, dataOra));

create table SOMMINISTRARE (
     ID_PROCEDURA int not null,
     dataOraEsecuzione datetime not null,
     CF_Inferm varchar(50) not null,
     constraint FKSOM_PRO_ID primary key (ID_PROCEDURA));

create table SOMMINISTRAZIONI (
     ID_PROCEDURA int not null,
     dataOra datetime not null,
     tipologiaSomministrazione ENUM('unita_singole','solido','liquido') not null,
     doseGr int,
     doseMl int,
     velocita float(10),
     quantita int,
     id_unita int not null,
     constraint IDSOMMINISTRAZIONE primary key (ID_PROCEDURA, dataOra));

create table SPECIALIZZATI_MEDICI (
     nome_specializz varchar(50) not null,
     CF_Med varchar(50) not null,
     constraint IDspecializzatoMed primary key (nome_specializz, CF_Med));

create table SPECIALIZZATI_TECNICI (
     nome_specializz varchar(50) not null,
     CF_Tec varchar(50) not null,
     constraint IDspecializzatoTec primary key (nome_specializz, CF_Tec));

create table SPECIALIZZAZIONI (
     tipo varchar(50) not null,
     nome varchar(50) not null,
     constraint IDSPECIALIZZAZIONI_ID primary key (nome));

create table SPECIALIZZAZIONI_ACCETTATE (
     nome_specializz varchar(50) not null,
     nome_reparto varchar(50) not null,
     constraint IDspecializzAccettate primary key (nome_specializz, nome_reparto));

create table TECNICI_SANITARI (
     username varchar(50) not null,
     passwordTec varchar(50) not null,
     CF varchar(50) not null,
     nome varchar(50) not null,
     cognome varchar(50) not null,
     constraint FKregistrTec_ID primary key (CF),
     constraint IDTECNICO_SANITARIO unique (username));

create table TRIAGE (
     ID_VISITA int not null,
     dataOra datetime not null,
     CF_Inferm varchar(50) not null,
     note varchar(200) not null,
     colore varchar(50) not null,
     constraint FKvalutataTramite_ID primary key (ID_VISITA));

create table TURNI_INFERMIERI (
     giorno varchar(50) not null,
     oraInizio int not null,
     oraFine int not null,
     CF_Inferm varchar(50) not null,
     CF_Cord varchar(50) not null,
     nome_reparto varchar(50) not null,
     constraint IDTURNO_INFERM primary key (giorno, oraInizio, CF_Inferm));

create table TURNI_MEDICI (
     CF_Med varchar(50) not null,
     giorno varchar(50) not null,
     oraInizio int not null,
     oraFine int not null,
     CF_Cord varchar(50) not null,
     nome_reparto varchar(50) not null,
     constraint IDTURNO_MED primary key (CF_Med, giorno, oraInizio));

create table TURNI_TECNICI (
     CF_Tec varchar(50) not null,
     giorno varchar(50) not null,
     oraInizio int not null,
     oraFine int not null,
     CF_Cord varchar(50) not null,
     nome_reparto varchar(50) not null,
     constraint IDTURNO_TEC primary key (CF_Tec, giorno, oraInizio));

create table UNITA_FISICHE (
     id int not null auto_increment,
     lotto int not null,
     dataScadenza date not null,
     quantitàConsumata int not null,
     tipologiaUnitaFisica ENUM('unita_singole','solido','liquido') not null,
     dataApertura date,
     aic_confezione int not null,
     ID_CONSEGNA int,
     ID_ORDINE int not null,
     constraint IDUNITA_FISICA primary key (id));

create table VIE_DI_SOMMINISTRAZIONE (
     nome varchar(50) not null,
     constraint IDVIA_DI_SOMMINISTRAZIONE primary key (nome));

create table VISITE (
     ID_VISITA int not null auto_increment,
     idCartella int not null,
     dataIngresso date not null,
     constraint ID_ID primary key (ID_VISITA),
     constraint IDVISITA unique (idCartella, dataIngresso));


-- Constraints Section
-- ___________________ 

alter table CARTELLE_CLINICHE add constraint FKregistrato_FK
     foreign key (CF)
     references PAZIENTI (CF);

alter table CONFEZIONI add constraint FKimpacchettato
     foreign key (codice_farmaco, nome_formato)
     references FORMATI (codice_farmaco, nome);

alter table CONFEZIONI_IN_ORDINE add constraint FKaic_FK
     foreign key (aic_confezione)
     references CONFEZIONI (aic);

alter table CONFEZIONI_IN_ORDINE add constraint FKidordine_FK
     foreign key (ID_ORDINE)
     references ORDINI (ID_ORDINE);

alter table CONFEZIONI_IN_REPARTO add constraint FKdep_CON
     foreign key (aic_confezione)
     references CONFEZIONI (aic);

alter table CONFEZIONI_IN_REPARTO add constraint FKdep_REP
     foreign key (nome_reparto)
     references REPARTI (nome);

-- Not implemented
-- alter table CONSEGNE_REPARTO add constraint ID_CHK
--     check(exists(select * from UNITA_FISICHE
--                  where UNITA_FISICHE.ID_CONSEGNA = ID_CONSEGNA)); 

alter table CONSEGNE_REPARTO add constraint FKrecapitata_a_FK
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table CONSEGNE_REPARTO add constraint FKeffettua_consegna_FK
     foreign key (CF_Magazz)
     references MAGAZZINIERI (CF);

alter table CONSEGNE_REPARTO add constraint FKsoddisfatta_con_consegne_FK
     foreign key (ID_RICHIESTA)
     references RICHIESTE_ESPLICITE_FARMACI (ID_RICHIESTA);

-- Not implemented
-- alter table COORDINATRICI_INFERMIERISTICHE add constraint FKregistrCord_CHK
--     check(exists(select * from TURNI_TECNICI
--                  where TURNI_TECNICI.CF_Cord = CF)); 

-- Not implemented
-- alter table COORDINATRICI_INFERMIERISTICHE add constraint FKregistrCord_CHK
--     check(exists(select * from TURNI_INFERMIERI
--                  where TURNI_INFERMIERI.CF_Cord = CF)); 

-- Not implemented
-- alter table COORDINATRICI_INFERMIERISTICHE add constraint FKregistrCord_CHK
--     check(exists(select * from TURNI_MEDICI
--                  where TURNI_MEDICI.CF_Cord = CF)); 

alter table DIAGNOSI add constraint FKDIA_VIS_FK
     foreign key (ID_VISITA)
     references VISITE (ID_VISITA);

alter table DIAGNOSI add constraint FKDIA_MED
     foreign key (CF_Med)
     references MEDICI (CF);

alter table DIMISSIONI add constraint FKDIM_VIS_FK
     foreign key (ID_VISITA)
     references VISITE (ID_VISITA);

alter table DIMISSIONI add constraint FKDIM_MED
     foreign key (CF_Med)
     references MEDICI (CF);

alter table ESAMI add constraint FKcomprendere_esame_FK
     foreign key (ID_VIS)
     references VISITE (ID_VISITA);

alter table ESAMI add constraint FKprescrivere_esame_FK
     foreign key (CF_Med)
     references MEDICI (CF);

alter table ESAMI add constraint FKreparto_FK
     foreign key (in_reparto)
     references REPARTI (nome);

alter table ESECUZIONI add constraint FKESE_TEC
     foreign key (CF_Tec)
     references TECNICI_SANITARI (CF);

alter table ESECUZIONI add constraint FKESE_ESA_FK
     foreign key (ID_ESAME)
     references ESAMI (ID_ESAME);

-- Not implemented
-- alter table FARMACI add constraint IDFARMACO_1_CHK
--     check(exists(select * from FARMACI_CON_PRINCIPIO
--                  where FARMACI_CON_PRINCIPIO.codice_farmaco = codice_farmaco)); 

alter table FARMACI add constraint FKproduce
     foreign key (nome_produttore)
     references PRODUTTORI (nome);

alter table FARMACI_CON_PRINCIPIO add constraint FKcon_FAR
     foreign key (codice_farmaco)
     references FARMACI (codice_farmaco);

alter table FARMACI_CON_PRINCIPIO add constraint FKcon_PRI
     foreign key (atc_principio)
     references PRINCIPI_ATTIVI (atc);

alter table FORMATI add constraint FKfarmaco_FK
     foreign key (codice_farmaco)
     references FARMACI (codice_farmaco);

alter table FORMATI add constraint FKforma_FK
     foreign key (nome_forma_farmaceutica)
     references FORME_FARMACEUTICHE (nome);

alter table FORME_FARMACEUTICHE add constraint FKsomministrazione_FK
     foreign key (somministrazione)
     references VIE_DI_SOMMINISTRAZIONE (nome);

-- Not implemented
-- alter table MEDICI add constraint FKregistrMed_CHK
--     check(exists(select * from SPECIALIZZATI_MEDICI
--                  where SPECIALIZZATI_MEDICI.CF_Med = CF)); 

-- Not implemented
-- alter table MEDICI add constraint FKregistrMed_CHK
--     check(exists(select * from TURNI_MEDICI
--                  where TURNI_MEDICI.CF_Med = CF)); 

-- Not implemented
-- alter table ORDINI add constraint ID_CHK
--     check(exists(select * from CONFEZIONI_IN_ORDINE
--                  where CONFEZIONI_IN_ORDINE.ID_ORDINE = ID_ORDINE)); 

alter table ORDINI add constraint FKordine_FK
     foreign key (CF_Magazz)
     references MAGAZZINIERI (CF);

-- Not implemented
-- alter table PAZIENTI add constraint FKR_CHK
--     check(exists(select * from CARTELLE_CLINICHE
--                  where CARTELLE_CLINICHE.CF = CF)); 

alter table PROCEDURE_TERAPEUTICHE add constraint FKprocedura_FK
     foreign key (ID_VISITA)
     references VISITE (ID_VISITA);

alter table PROCEDURE_TERAPEUTICHE add constraint FKprescrivere_procedura_FK
     foreign key (CF_Med)
     references MEDICI (CF);

alter table QUANTITA_CONFEZIONI_RICHIESTE add constraint FKconfezione_FK
     foreign key (aic_confezione)
     references CONFEZIONI (aic);

alter table QUANTITA_CONFEZIONI_RICHIESTE add constraint FKrichiesta_FK
     foreign key (ID_RICHIESTA)
     references RICHIESTE_ESPLICITE_FARMACI (ID_RICHIESTA);

-- Not implemented
-- alter table REPARTI add constraint IDREPARTO_CHK
--     check(exists(select * from SPECIALIZZAZIONI_ACCETTATE
--                  where SPECIALIZZAZIONI_ACCETTATE.nome_reparto = nome)); 

-- Not implemented
-- alter table REPARTI add constraint IDREPARTO_CHK
--     check(exists(select * from TURNI_MEDICI
--                  where TURNI_MEDICI.nome_reparto = nome)); 

-- Not implemented
-- alter table REPARTI add constraint IDREPARTO_CHK
--     check(exists(select * from TURNI_TECNICI
--                  where TURNI_TECNICI.nome_reparto = nome)); 

-- Not implemented
-- alter table REPARTI add constraint IDREPARTO_CHK
--     check(exists(select * from TURNI_INFERMIERI
--                  where TURNI_INFERMIERI.nome_reparto = nome)); 

alter table RICHIESTE_ESPLICITE_FARMACI add constraint FKreparto
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table RICHIESTE_ESPLICITE_FARMACI add constraint FKmedico_richiesta
     foreign key (CF_Med)
     references MEDICI (CF);

alter table SOMMINISTRARE add constraint FKSOM_INF
     foreign key (CF_Inferm)
     references INFERMIERI (CF);

alter table SOMMINISTRARE add constraint FKSOM_PRO_FK
     foreign key (ID_PROCEDURA)
     references PROCEDURE_TERAPEUTICHE (ID_PROCEDURA);

alter table SOMMINISTRAZIONI add constraint FKprocedura
     foreign key (ID_PROCEDURA)
     references PROCEDURE_TERAPEUTICHE (ID_PROCEDURA);

alter table SOMMINISTRAZIONI add constraint FKusa
     foreign key (id_unita)
     references UNITA_FISICHE (id);

alter table SPECIALIZZATI_MEDICI add constraint FKspe_MED
     foreign key (CF_Med)
     references MEDICI (CF);

alter table SPECIALIZZATI_MEDICI add constraint FKspe_SPEMED
     foreign key (nome_specializz)
     references SPECIALIZZAZIONI (nome);

alter table SPECIALIZZATI_TECNICI add constraint FKspe_TEC
     foreign key (CF_Tec)
     references TECNICI_SANITARI (CF);

alter table SPECIALIZZATI_TECNICI add constraint FKspe_SPETEC
     foreign key (nome_specializz)
     references SPECIALIZZAZIONI (nome);

-- Not implemented
-- alter table SPECIALIZZAZIONI add constraint IDSPECIALIZZAZIONI_CHK
--     check(exists(select * from SPECIALIZZAZIONI_ACCETTATE
--                  where SPECIALIZZAZIONI_ACCETTATE.nome_specializz = nome)); 

alter table SPECIALIZZAZIONI_ACCETTATE add constraint FKspe_REP
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table SPECIALIZZAZIONI_ACCETTATE add constraint FKspe_SPE
     foreign key (nome_specializz)
     references SPECIALIZZAZIONI (nome);

-- Not implemented
-- alter table TECNICI_SANITARI add constraint FKregistrTec_CHK
--     check(exists(select * from SPECIALIZZATI_TECNICI
--                  where SPECIALIZZATI_TECNICI.CF_Tec = CF)); 

alter table TRIAGE add constraint FKeffettuare
     foreign key (CF_Inferm)
     references INFERMIERI (CF);

alter table TRIAGE add constraint FKGRAVITA
     foreign key (colore)
     references COLORI (nome);

alter table TRIAGE add constraint FKvalutataTramite_FK
     foreign key (ID_VISITA)
     references VISITE (ID_VISITA);

alter table TURNI_INFERMIERI add constraint FKinfermiere
     foreign key (CF_Inferm)
     references INFERMIERI (CF);

alter table TURNI_INFERMIERI add constraint FKassegnazioneT
     foreign key (CF_Cord)
     references COORDINATRICI_INFERMIERISTICHE (CF);

alter table TURNI_INFERMIERI add constraint FKassegnRepartoInferm
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table TURNI_MEDICI add constraint FKassegnTurnoMed
     foreign key (CF_Med)
     references MEDICI (CF);

alter table TURNI_MEDICI add constraint FKassegnazioneM
     foreign key (CF_Cord)
     references COORDINATRICI_INFERMIERISTICHE (CF);

alter table TURNI_MEDICI add constraint FKassegnRepartoMed
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table TURNI_TECNICI add constraint FKtecnico
     foreign key (CF_Tec)
     references TECNICI_SANITARI (CF);

alter table TURNI_TECNICI add constraint FKR_1
     foreign key (CF_Cord)
     references COORDINATRICI_INFERMIERISTICHE (CF);

alter table TURNI_TECNICI add constraint FKassegnRepartoTec
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table UNITA_FISICHE add constraint FKdiTipologiaConfezione
     foreign key (aic_confezione)
     references CONFEZIONI (aic);

alter table UNITA_FISICHE add constraint FKconsegna
     foreign key (ID_CONSEGNA)
     references CONSEGNE_REPARTO (ID_CONSEGNA);

alter table UNITA_FISICHE add constraint FKordine
     foreign key (ID_ORDINE)
     references ORDINI (ID_ORDINE);

-- Not implemented
-- alter table VISITE add constraint ID_CHK
--     check(exists(select * from TRIAGE
--                  where TRIAGE.ID_VISITA = ID_VISITA)); 

alter table VISITE add constraint FKCONTENERE
     foreign key (idCartella)
     references CARTELLE_CLINICHE (idCartella);


-- Index Section
-- _____________ 

