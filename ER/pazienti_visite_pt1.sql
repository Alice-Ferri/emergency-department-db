-- PAZIENTI
INSERT INTO PAZIENTI (username, passwordPaz, CF, cognome, nome, dataNascita)
VALUES 
('mrossi', 'pass123', 'RSSMRA80A01H501U', 'Rossi', 'Mario', '1980-01-01'),
('lbianchi', 'pass456', 'BNCLRA85B12F205Z', 'Bianchi', 'Luca', '1985-02-12');

-- CARTELLE_CLINICHE
INSERT INTO CARTELLE_CLINICHE (CF)
VALUES 
('RSSMRA80A01H501U'),
('BNCLRA85B12F205Z');

-- MEDICI
INSERT INTO MEDICI (username, passwordMed, CF, nome, cognome)
VALUES 
('dverdi', 'medpass1', 'VRDDNL70C15F205R', 'Daniele', 'Verdi');

-- REPARTI
INSERT INTO REPARTI (nome)
VALUES 
('Cardiologia'), 
('Ortopedia');

-- COLORI (used in TRIAGE)
INSERT INTO COLORI (nome, nPazienti)
VALUES 
('Rosso', 0), 
('Giallo', 0), 
('Verde', 0), 
('Bianco', 0);

-- VISITE
INSERT INTO VISITE (idCartella, dataIngresso)
VALUES 
(1, '2025-06-01'),
(2, '2025-06-02');

-- DIAGNOSI
INSERT INTO DIAGNOSI (ID_VISITA, dataDiagnosi, descrizione, CF_Med)
VALUES 
(1, '2025-06-01', 'Infarto acuto del miocardio', 'VRDDNL70C15F205R'),
(2, '2025-06-02', 'Frattura del femore', 'VRDDNL70C15F205R');

-- INFERMIERI (needed for TRIAGE foreign key)
INSERT INTO INFERMIERI (username, passwordInf, CF, nome, cognome)
VALUES 
('nurse1', 'infpass', 'INFMRL90A01H501Y', 'Marina', 'Rossi');

-- TRIAGE
INSERT INTO TRIAGE (ID_VISITA, dataOra, CF_Inferm, note, colore)
VALUES 
(1, '2025-06-01', 'INFMRL90A01H501Y', 'Paziente in condizioni critiche', 'Rosso'),
(2, '2025-06-02', 'INFMRL90A01H501Y', 'Dolore localizzato, condizioni stabili', 'Giallo');


INSERT INTO TECNICI_SANITARI (username, passwordTec, CF, nome, cognome)
VALUES
('tech1', 'tecpass', 'TCHNCL85C15H501W', 'Giulia', 'Neri');

INSERT INTO DIMISSIONI (ID_VISITA, dataDimissione, note, CF_Med)
VALUES
(1, '2025-06-05', 'Paziente stabilizzato, dimesso con terapia domiciliare.', 'VRDDNL70C15F205R'),
(2, '2025-06-06', 'Paziente dimesso con indicazione a fisioterapia.', 'VRDDNL70C15F205R');

INSERT INTO ESAMI (dataOraCreazione, ID_VIS, nome, dataOraProgrammataEsecuzione, CF_Med, in_reparto)
VALUES
('2025-06-01', 1, 'Elettrocardiogramma', '2025-06-02', 'VRDDNL70C15F205R', 'Cardiologia'),
('2025-06-02', 2, 'Radiografia femore', '2025-06-03', 'VRDDNL70C15F205R', 'Ortopedia');

INSERT INTO ESECUZIONI (ID_ESAME, dataOraEsecuzione, referto, CF_Tec)
VALUES
(1, '2025-06-02', 'Anomalie rilevate', 'TCHNCL85C15H501W'),
(2, '2025-06-03', 'Frattura visibile', 'TCHNCL85C15H501W');

INSERT INTO COORDINATRICI_INFERMIERISTICHE (username, passwordCoordInf, CF, nome, cognome)
VALUES
('coord1', 'coordpass', 'CRDINF75D20H501K', 'Elena', 'Bianchi');

INSERT INTO TURNI_MEDICI (CF_Med, giorno, oraInizio, oraFine, CF_Cord, nome_reparto)
VALUES
('VRDDNL70C15F205R', 'Lunedì', 8, 16, 'CRDINF75D20H501K', 'Cardiologia'),
('VRDDNL70C15F205R', 'Martedì', 8, 16, 'CRDINF75D20H501K', 'Ortopedia');

INSERT INTO TURNI_TECNICI (CF_Tec, giorno, oraInizio, oraFine, CF_Cord, nome_reparto)
VALUES
('TCHNCL85C15H501W', 'Lunedì', 8, 14, 'CRDINF75D20H501K', 'Cardiologia'),
('TCHNCL85C15H501W', 'Martedì', 14, 20, 'CRDINF75D20H501K', 'Ortopedia');

INSERT INTO TURNI_INFERMIERI (giorno, oraInizio, oraFine, CF_Inferm, CF_Cord, nome_reparto)
VALUES
('Lunedì', 7, 15, 'INFMRL90A01H501Y', 'CRDINF75D20H501K', 'Cardiologia'),
('Martedì', 15, 23, 'INFMRL90A01H501Y', 'CRDINF75D20H501K', 'Ortopedia');

INSERT INTO SPECIALIZZAZIONI (tipo, nome)
VALUES
('Medica', 'Cardiologia'),
('Medica', 'Ortopedia'),
('Tecnica', 'Radiologia'),
('Tecnica', 'Diagnostica per Immagini');

INSERT INTO SPECIALIZZATI_MEDICI (nome_specializz, CF_Med)
VALUES
('Cardiologia', 'VRDDNL70C15F205R'),
('Ortopedia',   'VRDDNL70C15F205R');

INSERT INTO SPECIALIZZATI_TECNICI (nome_specializz, CF_Tec)
VALUES
('Radiologia', 'TCHNCL85C15H501W'),
('Diagnostica per Immagini', 'TCHNCL85C15H501W');

INSERT INTO SPECIALIZZAZIONI_ACCETTATE (nome_specializz, nome_reparto)
VALUES
('Cardiologia', 'Cardiologia'),
('Ortopedia', 'Ortopedia'),
('Radiologia', 'Cardiologia'),
('Diagnostica per Immagini', 'Ortopedia');

INSERT INTO PROCEDURE_TERAPEUTICHE (dataOraCreazione, ID_VISITA, nome, note, CF_Med)
VALUES
('2025-06-01', 1, 'Somministrazione ACE-inibitori', 'Trattamento per pressione alta', 'VRDDNL70C15F205R'),
('2025-06-02', 2, 'Antidolorifico endovenoso', 'Gestione del dolore post-operatorio', 'VRDDNL70C15F205R');

INSERT INTO SOMMINISTRARE (ID_PROCEDURA, dataOraEsecuzione, CF_Inferm)
VALUES
(1, '2025-06-01', 'INFMRL90A01H501Y'),
(2, '2025-06-02', 'INFMRL90A01H501Y');

INSERT INTO PRODUTTORI (nome)
VALUES
('PharmaCorp'),
('BioSalus');

INSERT INTO FARMACI (codice_farmaco, nome, nome_produttore)
VALUES
(1001, 'CardioPlus', 'PharmaCorp'),
(1002, 'DolorStop', 'BioSalus');

INSERT INTO PRINCIPI_ATTIVI (atc, nome)
VALUES
(1111, 'Ramipril'),
(2222, 'Paracetamolo');

INSERT INTO FARMACI_CON_PRINCIPIO (atc_principio, codice_farmaco)
VALUES
(1111, 1001), 
(2222, 1002); 

INSERT INTO VIE_DI_SOMMINISTRAZIONE (nome)
VALUES
('Orale'),
('Endovenosa');

INSERT INTO FORME_FARMACEUTICHE (nome, somministrazione)
VALUES
('Compressa', 'Orale'),
('Soluzione iniettabile', 'Endovenosa');

INSERT INTO FORMATI (codice_farmaco, nome, tipologiaFormato, nome_forma_farmaceutica)
VALUES
(1001, 'CardioPlus 20mg', 'unita_singole', 'Compressa'),
(1002, 'DolorStop 500mg/5ml', 'liquido', 'Soluzione iniettabile');

INSERT INTO CONFEZIONI (
    aic, nome, scatoleMagazzino, tipologiaConfezione,
    giorniValiditaDaApertura, pesoMaxGr, capacitàMaxMl,
    utilizziTot, codice_farmaco, nome_formato
)
VALUES
(2001, 'CardioPlus 20mg Box 30 utilizzi', 50, 'unita_singole', NULL, NULL, NULL, 30, 1001, 'CardioPlus 20mg'),
(2002, 'DolorStop 500mg/5ml Flacone', 40, 'liquido', 7, NULL, 100, 10, 1002, 'DolorStop 500mg/5ml');

INSERT INTO MAGAZZINIERI (username, passwordMag, CF, nome, cognome)
VALUES
('mag1', 'magpass', 'MGZZNR70A01H501F', 'Giorgio', 'Neri');

INSERT INTO ORDINI (CF_Magazz, dataOraInvio, tipologiaOrdine, dataOraConsegna)
VALUES
('MGZZNR70A01H501F', '2025-06-01', 'chiuso', '2025-06-03'),
('MGZZNR70A01H501F', '2025-06-05', 'aperto', NULL);

INSERT INTO CONFEZIONI_IN_ORDINE (ID_ORDINE, aic_confezione, quantita_ordinata)
VALUES
(1, 2001, 50),
(1, 2002, 75),
(2, 2001, 30);

INSERT INTO UNITA_FISICHE (
    lotto, dataScadenza, quantitàConsumata, tipologiaUnitaFisica, dataApertura,
    aic_confezione, ID_CONSEGNA, ID_ORDINE
)
VALUES
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1),
(100001, '2026-01-01', 0, 'unita_singole', NULL, 2001, NULL, 1);

INSERT INTO CONSEGNE_REPARTO (CF_Magazz, dataOra, nome_reparto, ID_RICHIESTA)
VALUES
('MGZZNR70A01H501F', '2025-06-03', 'Cardiologia', NULL),
('MGZZNR70A01H501F', '2025-06-04', 'Cardiologia', NULL),
('MGZZNR70A01H501F', '2025-06-05', 'Ortopedia', NULL),
('MGZZNR70A01H501F', '2025-06-06', 'Ortopedia', NULL);

-- CONSEGNE_REPARTO
INSERT INTO UNITA_FISICHE (
    lotto, dataScadenza, quantitàConsumata, tipologiaUnitaFisica, dataApertura,
    aic_confezione, ID_CONSEGNA, ID_ORDINE
)
VALUES
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 1, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 2, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 3, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 4, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 4, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 4, 2),
(100002, '2026-01-02', 0, 'unita_singole', NULL, 2001, 4, 2);


INSERT INTO UNITA_FISICHE (
    lotto, dataScadenza, quantitàConsumata, tipologiaUnitaFisica, dataApertura,
    aic_confezione, ID_CONSEGNA, ID_ORDINE
)
VALUES
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, NULL, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 1, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 2, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 2, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 2, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 2, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 3, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 4, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 4, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 4, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 4, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 4, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 4, 1),
(200001, '2026-02-01', 0, 'liquido', NULL, 2002, 4, 1);


INSERT INTO SOMMINISTRAZIONI (ID_PROCEDURA, dataOra, tipologiaSomministrazione, doseGr, doseMl, velocita, quantita, id_unita)
VALUES
(1, '2025-06-01', 'unita_singole', NULL, NULL, NULL, 10, 1);

UPDATE UNITA_FISICHE
SET quantitàConsumata=10
WHERE id=1;

-- RICHIESTE_ESPLICITE_FARMACI
INSERT INTO RICHIESTE_ESPLICITE_FARMACI (CF_Med, dataOra, nome_reparto, completata)
VALUES
('VRDDNL70C15F205R', '2025-06-02', 'Cardiologia', TRUE),
('VRDDNL70C15F205R', '2025-06-04', 'Ortopedia', FALSE);

-- QUANTITA_CONFEZIONI_RICHIESTE
INSERT INTO QUANTITA_CONFEZIONI_RICHIESTE (ID_RICHIESTA, aic_confezione, quantità)
VALUES
(1, 2001, 15),  -- CardioPlus for Cardiologia
(1, 2002, 10),  -- DolorStop for Cardiologia
(2, 2002, 20);  -- DolorStop for Ortopedia

INSERT INTO CONSEGNE_REPARTO (CF_Magazz, dataOra, nome_reparto, ID_RICHIESTA)
VALUES
('MGZZNR70A01H501F', '2025-05-04', 'Cardiologia', 1);

INSERT INTO CONFEZIONI_IN_REPARTO (nome_reparto, aic_confezione, quantita_utilizzata)
VALUES
('Cardiologia', 2001, 12),  -- CardioPlus in Cardiologia
('Cardiologia', 2002, 5),   -- DolorStop in Cardiologia
('Ortopedia',   2002, 9);   -- DolorStop in Ortopedia
