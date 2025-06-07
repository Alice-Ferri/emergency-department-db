-- *********************************************
-- * SQL MySQL generation                      
-- *--------------------------------------------
-- * DB-MAIN version: 11.0.2              
-- * Generator date: Sep 14 2021              
-- * Generation date: Sat Jun  7 18:33:44 2025 
-- * LUN file: C:\Users\alicf\Desktop\uni appunti\basi slide\elaborato-basi-di-dati\ER\SchemaER.lun 
-- * Schema: FULL SCHEMA LOGICAL v 2/1-1-1 
-- ********************************************* 


-- Database Section
-- ________________ 

create database FULL SCHEMA LOGICAL v 2;
use FULL SCHEMA LOGICAL v 2;


-- Tables Section
-- _____________ 

create table CARTELLE_CLINICHE (
     idCartella char(1) not null,
     CF char(1) not null,
     constraint IDCARTELLA_CLINICA primary key (idCartella),
     constraint FKregistrato_ID unique (CF));

create table COLORI (
     nome char(1) not null,
     nPazienti char(1) not null,
     constraint IDCOLORE primary key (nome));

create table CONFEZIONI (
     aic -- Compound attribute -- not null,
     nome char(1) not null,
     scatoleMagazzino char(1) not null,
     tipologiaConfezione -- User-defined attribute not implemented -- not null,
     giorniValiditàDaApertura int,
     pesoMaxGr int,
     capacitàMaxMl int,
     utilizziTot int,
     codice_farmaco char(1) not null,
     nome_formato char(1) not null,
     constraint IDCONFEZIONE primary key (aic -- Compound attribute --));

create table CONFEZIONI_IN_ORDINE (
     ID_ORDINE int not null,
     aic_confezione -- Compound attribute -- not null,
     quantità_ordinata char(1) not null,
     constraint IDQUANTITA CONFEZIONI IN ORDINE primary key (aic_confezione -- Compound attribute --, ID_ORDINE));

create table CONFEZIONI_IN_REPARTO (
     nome_reparto char(1) not null,
     aic_confezione -- Compound attribute -- not null,
     quantità_utilizzata char(1) not null,
     constraint IDCONFEZIONI IN REPARTO primary key (nome_reparto, aic_confezione -- Compound attribute --));

create table CONSEGNE_REPARTO (
     ID_CONSEGNA int not null auto_increment,
     CF_Magazz char(1) not null,
     dataOra char(1) not null,
     nome_reparto char(1) not null,
     ID_RICHIESTA int,
     constraint ID_ID primary key (ID_CONSEGNA),
     constraint IDCONSEGNA_REPARTO unique (CF_Magazz, dataOra));

create table FARMACI_CON_PRINCIPIO (
     atc_principio char(1) not null,
     codice_farmaco char(1) not null,
     constraint IDCONTIENE primary key (codice_farmaco, atc_principio));

create table COORDINATRICI_INFERMIERISTICHE (
     username char(1) not null,
     password char(1) not null,
     CF char(1) not null,
     nome char(1) not null,
     cognome char(1) not null,
     constraint FKregistrCord_ID primary key (CF),
     constraint IDCOORDINATRICE_INFERMIERISTICA unique (username));

create table DIAGNOSI (
     ID_VISITA int not null,
     data char(1) not null,
     descrizione char(1) not null,
     CF_Med char(1) not null,
     constraint FKDIA_VIS_ID primary key (ID_VISITA));

create table DIMISSIONI (
     ID_VISITA int not null,
     data char(1) not null,
     note char(1) not null,
     CF_Med char(1) not null,
     constraint FKDIM_VIS_ID primary key (ID_VISITA));

create table ESAMI (
     ID_ESAME int not null auto_increment,
     dataOraCreazione date not null,
     ID_VIS int not null,
     nome varchar(1) not null,
     dataOraProgrammataEsecuzione date not null,
     CF_Med char(1) not null,
     in_reparto char(1) not null,
     constraint ID primary key (ID_ESAME),
     constraint IDESAME unique (ID_VIS, dataOraCreazione));

create table ESECUZIONI (
     ID_ESAME int not null,
     dataOraEsecuzione char(1) not null,
     referto char(1),
     CF_Tec char(1) not null,
     constraint FKESE_ESA_ID primary key (ID_ESAME));

create table FARMACI (
     codice_farmaco char(1) not null,
     nome -- Compound attribute -- not null,
     nome_produttore char(1) not null,
     constraint IDFARMACO_1_ID primary key (codice_farmaco),
     constraint IDFARMACO unique (nome_produttore, nome -- Compound attribute --));

create table FORME_FARMACEUTICHE (
     nome char(1) not null,
     somministrazione char(1) not null,
     constraint IDFORMA FARMACEUTICA primary key (nome));

create table FORMATI (
     codice_farmaco char(1) not null,
     nome char(1) not null,
     tipologiaFormato -- User-defined attribute not implemented -- not null,
     nome_forma_farmaceutica char(1) not null,
     constraint IDFORMATO primary key (codice_farmaco, nome));

create table INFERMIERI (
     username char(1) not null,
     password char(1) not null,
     CF char(1) not null,
     nome char(1) not null,
     cognome -- Compound attribute -- not null,
     constraint FKR_1 primary key (CF),
     constraint IDINFERMIERE unique (username));

create table MAGAZZINIERI (
     username char(1) not null,
     password char(1) not null,
     CF char(1) not null,
     nome char(1) not null,
     cognome char(1) not null,
     constraint FKregistrMag primary key (CF),
     constraint IDMAGAZZINIERE unique (username));

create table MEDICI (
     username char(1) not null,
     password char(1) not null,
     CF char(1) not null,
     nome char(1) not null,
     cognome char(1) not null,
     constraint FKregistrMed_ID primary key (CF),
     constraint IDMEDICO unique (username));

create table ORDINI (
     ID_ORDINE int not null auto_increment,
     CF_Magazz char(1) not null,
     dataOraInvio char(1) not null,
     tipologiaOrdine -- User-defined attribute not implemented -- not null,
     dataOraConsegna date,
     constraint ID_ID primary key (ID_ORDINE),
     constraint IDORDINE unique (CF_Magazz, dataOraInvio));

create table PAZIENTI (
     username char(1) not null,
     password -- Compound attribute -- not null,
     CF char(1) not null,
     cognome char(1) not null,
     nome char(1) not null,
     dataNascita char(1) not null,
     constraint FKR_ID primary key (CF),
     constraint IDPAZIENTE unique (username));

create table PRINCIPI ATTIVI (
     atc char(1) not null,
     nome char(1) not null,
     constraint IDPRINCIPIO ATTIVO primary key (atc),
     constraint IDPRINCIPIO ATTIVO_1 unique (nome));

create table PROCEDURE_TERAPEUTICHE (
     ID_PROCEDURA int not null auto_increment,
     dataOraCreazione date not null,
     ID_VISITA int not null,
     nome varchar(1) not null,
     note -- Compound attribute -- not null,
     CF_Med char(1) not null,
     constraint ID primary key (ID_PROCEDURA),
     constraint IDPROCEDURA_TERAPEUTICA unique (ID_VISITA, dataOraCreazione));

create table PRODUTTORI (
     nome char(1) not null,
     constraint IDPRODUTTORE primary key (nome));

create table QUANTITA'_CONFEZIONI_RICHIESTE (
     ID_RICHIESTA int not null,
     aic_confezione -- Compound attribute -- not null,
     quantità char(1) not null,
     constraint IDQUANTITA CONFEZIONI primary key (aic_confezione -- Compound attribute --, ID_RICHIESTA));

create table REPARTI (
     nome char(1) not null,
     constraint IDREPARTO_ID primary key (nome));

create table RICHIESTE_ESPLICITE_FARMACI (
     ID_RICHIESTA int not null auto_increment,
     CF_Med char(1) not null,
     dataOra char(1) not null,
     nome_reparto char(1) not null,
     completata char(1) not null,
     constraint ID primary key (ID_RICHIESTA),
     constraint IDRICHIESTA ESPLICITA FARMACI unique (CF_Med, dataOra));

create table SOMMINISTRARE (
     ID_PROCEDURA int not null,
     dataOraEsecuzione char(1) not null,
     CF_Inferm char(1) not null,
     constraint FKSOM_PRO_ID primary key (ID_PROCEDURA));

create table SOMMINISTRAZIONI (
     ID_PROCEDURA int not null,
     dataOra char(1) not null,
     tipologiaSomministrazione -- User-defined attribute not implemented -- not null,
     doseGr int,
     doseMl int,
     velocità(Ml/h) float(1),
     quantità int,
     id_unità char(1) not null,
     constraint IDSOMMINISTRAZIONE primary key (ID_PROCEDURA, dataOra));

create table SPECIALIZZAZIONI_ACCETTATE (
     nome_specializz char(1) not null,
     nome_reparto char(1) not null,
     constraint IDspecializzAccettate primary key (nome_specializz, nome_reparto));

create table SPECIALIZZATI_MEDICI (
     nome_specializz char(1) not null,
     CF_Med char(1) not null,
     constraint IDspecializzatoMed primary key (nome_specializz, CF_Med));

create table SPECIALIZZATI_TECNICI (
     nome_specializz char(1) not null,
     CF_Tec char(1) not null,
     constraint IDspecializzatoTec primary key (nome_specializz, CF_Tec));

create table SPECIALIZZAZIONI (
     tipo char(1) not null,
     nome char(1) not null,
     constraint IDSPECIALIZZAZIONI_ID primary key (nome));

create table TECNICI_SANITARI (
     username char(1) not null,
     password char(1) not null,
     CF char(1) not null,
     nome char(1) not null,
     cognome char(1) not null,
     constraint FKregistrTec_ID primary key (CF),
     constraint IDTECNICO_SANITARIO unique (username));

create table TRIAGE (
     ID_VISITA int not null,
     dataOra char(1) not null,
     CF_Inferm char(1) not null,
     note char(1) not null,
     colore char(1) not null,
     constraint FKvalutataTramite_ID primary key (ID_VISITA));

create table TURNI_INFERMIERI (
     giorno char(1) not null,
     oraInizio char(1) not null,
     oraFine char(1) not null,
     CF_Inferm char(1) not null,
     CF_Cord char(1) not null,
     nome_reparto char(1) not null,
     constraint IDTURNO_INFERM primary key (giorno, oraInizio, CF_Inferm));

create table TURNI_MEDICI (
     CF_Med char(1) not null,
     giorno char(1) not null,
     oraInizio char(1) not null,
     oraFine char(1) not null,
     CF_Cord char(1) not null,
     nome_reparto char(1) not null,
     constraint IDTURNO_MED primary key (CF_Med, giorno, oraInizio));

create table TURNI_TECNICI (
     CF_Tec char(1) not null,
     giorno char(1) not null,
     oraInizio char(1) not null,
     oraFine char(1) not null,
     CF_Cord char(1) not null,
     nome_reparto char(1) not null,
     constraint IDTURNO_TEC primary key (CF_Tec, giorno, oraInizio));

create table UNITA'_FISICHE (
     id char(1) not null,
     lotto char(1) not null,
     dataScadenza char(1) not null,
     quantitàConsumata char(1) not null,
     tipologiaUnitaFisica -- User-defined attribute not implemented -- not null,
     dataApertura date,
     aic_confezione -- Compound attribute -- not null,
     ID_CONSEGNA int,
     ID_ORDINE int not null,
     constraint IDUNITA' FISICA primary key (id));

create table VIE_DI_SOMMINISTRAZIONE (
     nome char(1) not null,
     constraint IDVIA DI SOMMINISTRAZIONE primary key (nome));

create table VISITE (
     ID_VISITA int not null auto_increment,
     idCartella char(1) not null,
     dataIngresso char(1) not null,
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

alter table CONFEZIONI_IN_ORDINE add constraint FKfa _CON
     foreign key (aic_confezione -- Compound attribute --)
     references CONFEZIONI (aic -- Compound attribute --);

alter table CONFEZIONI_IN_ORDINE add constraint FKfa _ORD
     foreign key (ID_ORDINE)
     references ORDINI (ID_ORDINE);

alter table CONFEZIONI_IN_REPARTO add constraint FKdep_CON
     foreign key (aic_confezione -- Compound attribute --)
     references CONFEZIONI (aic -- Compound attribute --);

alter table CONFEZIONI_IN_REPARTO add constraint FKdep_REP
     foreign key (nome_reparto)
     references REPARTI (nome);

-- Not implemented
-- alter table CONSEGNE_REPARTO add constraint ID_CHK
--     check(exists(select * from UNITA'_FISICHE
--                  where UNITA'_FISICHE.ID_CONSEGNA = ID_CONSEGNA)); 

alter table CONSEGNE_REPARTO add constraint FKrecapitata a
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table CONSEGNE_REPARTO add constraint FKeffettua consegna
     foreign key (CF_Magazz)
     references MAGAZZINIERI (CF);

alter table CONSEGNE_REPARTO add constraint FKsoddisfatta con consegne
     foreign key (ID_RICHIESTA)
     references RICHIESTE_ESPLICITE_FARMACI (ID_RICHIESTA);

alter table FARMACI_CON_PRINCIPIO add constraint FKcon_FAR
     foreign key (codice_farmaco)
     references FARMACI (codice_farmaco);

alter table FARMACI_CON_PRINCIPIO add constraint FKcon_PRI
     foreign key (atc_principio)
     references PRINCIPI ATTIVI (atc);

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

alter table ESAMI add constraint FKcomprendere esame
     foreign key (ID_VIS)
     references VISITE (ID_VISITA);

alter table ESAMI add constraint FKprescrivere esame
     foreign key (CF_Med)
     references MEDICI (CF);

alter table ESAMI add constraint FKda svolgere nel reparto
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

alter table FORME_FARMACEUTICHE add constraint FKsi somministra
     foreign key (somministrazione)
     references VIE_DI_SOMMINISTRAZIONE (nome);

alter table FORMATI add constraint FKrealizzato in 
     foreign key (codice_farmaco)
     references FARMACI (codice_farmaco);

alter table FORMATI add constraint FKnella forma
     foreign key (nome_forma_farmaceutica)
     references FORME_FARMACEUTICHE (nome);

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

alter table ORDINI add constraint FKeffettua ordine
     foreign key (CF_Magazz)
     references MAGAZZINIERI (CF);

-- Not implemented
-- alter table PAZIENTI add constraint FKR_CHK
--     check(exists(select * from CARTELLE_CLINICHE
--                  where CARTELLE_CLINICHE.CF = CF)); 

alter table PROCEDURE_TERAPEUTICHE add constraint FKcomprendere procedura
     foreign key (ID_VISITA)
     references VISITE (ID_VISITA);

alter table PROCEDURE_TERAPEUTICHE add constraint FKprescrivere procedura
     foreign key (CF_Med)
     references MEDICI (CF);

alter table QUANTITA'_CONFEZIONI_RICHIESTE add constraint FKdi _CON
     foreign key (aic_confezione -- Compound attribute --)
     references CONFEZIONI (aic -- Compound attribute --);

alter table QUANTITA'_CONFEZIONI_RICHIESTE add constraint FKdi _RIC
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

alter table RICHIESTE_ESPLICITE_FARMACI add constraint FKper il reparto
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table RICHIESTE_ESPLICITE_FARMACI add constraint FKfa richiesta
     foreign key (CF_Med)
     references MEDICI (CF);

alter table SOMMINISTRARE add constraint FKSOM_INF
     foreign key (CF_Inferm)
     references INFERMIERI (CF);

alter table SOMMINISTRARE add constraint FKSOM_PRO_FK
     foreign key (ID_PROCEDURA)
     references PROCEDURE_TERAPEUTICHE (ID_PROCEDURA);

alter table SOMMINISTRAZIONI add constraint FKcostituita da
     foreign key (ID_PROCEDURA)
     references PROCEDURE_TERAPEUTICHE (ID_PROCEDURA);

alter table SOMMINISTRAZIONI add constraint FKusa
     foreign key (id_unità)
     references UNITA'_FISICHE (id);

alter table SPECIALIZZAZIONI_ACCETTATE add constraint FKspe_REP
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table SPECIALIZZAZIONI_ACCETTATE add constraint FKspe_SPE
     foreign key (nome_specializz)
     references SPECIALIZZAZIONI (nome);

alter table SPECIALIZZATI_MEDICI add constraint FKspe_MED
     foreign key (CF_Med)
     references MEDICI (CF);

alter table SPECIALIZZATI_MEDICI add constraint FKspe_SPE
     foreign key (nome_specializz)
     references SPECIALIZZAZIONI (nome);

alter table SPECIALIZZATI_TECNICI add constraint FKspe_TEC
     foreign key (CF_Tec)
     references TECNICI_SANITARI (CF);

alter table SPECIALIZZATI_TECNICI add constraint FKspe_SPE
     foreign key (nome_specializz)
     references SPECIALIZZAZIONI (nome);

-- Not implemented
-- alter table SPECIALIZZAZIONI add constraint IDSPECIALIZZAZIONI_CHK
--     check(exists(select * from SPECIALIZZAZIONI_ACCETTATE
--                  where SPECIALIZZAZIONI_ACCETTATE.nome_specializz = nome)); 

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

alter table TURNI_INFERMIERI add constraint FKR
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

alter table TURNI_TECNICI add constraint FKR
     foreign key (CF_Tec)
     references TECNICI_SANITARI (CF);

alter table TURNI_TECNICI add constraint FKR_1
     foreign key (CF_Cord)
     references COORDINATRICI_INFERMIERISTICHE (CF);

alter table TURNI_TECNICI add constraint FKassegnRepartoTec
     foreign key (nome_reparto)
     references REPARTI (nome);

alter table UNITA'_FISICHE add constraint FKdiTipologiaConfezione
     foreign key (aic_confezione -- Compound attribute --)
     references CONFEZIONI (aic -- Compound attribute --);

alter table UNITA'_FISICHE add constraint FKconsegnate a
     foreign key (ID_CONSEGNA)
     references CONSEGNE_REPARTO (ID_CONSEGNA);

alter table UNITA'_FISICHE add constraint FKrecapitate confezioni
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

