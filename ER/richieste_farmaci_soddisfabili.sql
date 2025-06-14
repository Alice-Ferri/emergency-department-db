-- numero di confezioni rimaste da consegnare per soddisfare la richiesta, per ogni tipologia di confezione, per ogni richiesta ancora incompleta
WITH confezioni_rimaste_consegnare AS (
/* se una richiesta non ha asosciata nessuna consegna_reparto la quantità
di unità fisiche per confezione da recapitare è la quantità richiesta, 
specificata in quantita_confezioni_richieste
*/
SELECT REQ.ID_RICHIESTA, QCR.aic_confezione, QCR.quantità as u_fisiche_consegnare
	FROM (
		SELECT *
		FROM Richieste_esplicite_farmaci
		WHERE completata = FALSE
	) as REQ
	JOIN QUANTITA_CONFEZIONI_RICHIESTE QCR ON (REQ.ID_RICHIESTA=QCR.ID_RICHIESTA) 
	LEFT JOIN CONSEGNE_REPARTO CONSEGN
	ON (REQ.ID_RICHIESTA=CONSEGN.ID_RICHIESTA)
	WHERE CONSEGN.ID_RICHIESTA IS NULL
UNION
/*calcolo la quantità rimasta da soddifare al netto della quantità già consegnata
*/
SELECT REQ.ID_RICHIESTA, QCR.aic_confezione, QCR.quantità - CONSEGNATE.qConsegnata as u_fisiche_consegnare
	FROM (
		SELECT *
		FROM Richieste_esplicite_farmaci
		WHERE completata = FALSE
	) as REQ
	JOIN QUANTITA_CONFEZIONI_RICHIESTE QCR ON (REQ.ID_RICHIESTA=QCR.ID_RICHIESTA) 
	JOIN (
    /*
    unità fisiche già consegnate per ogni richiesta, per ogni confezione
    */
		SELECT REQ.ID_RICHIESTA, U.AIC_CONFEZIONE, COUNT(*) as qConsegnata
		FROM (
			SELECT *
			FROM Richieste_esplicite_farmaci
			WHERE completata = FALSE
		) as REQ
		JOIN CONSEGNE_REPARTO CR ON (REQ.ID_RICHIESTA=CR.ID_RICHIESTA)
		JOIN UNITA_FISICHE U ON (CR.ID_CONSEGNA=U.ID_CONSEGNA)
		GROUP BY REQ.ID_RICHIESTA, U.AIC_CONFEZIONE
	) AS CONSEGNATE
	ON (REQ.ID_RICHIESTA=CONSEGNATE.ID_RICHIESTA AND QCR.aic_confezione=CONSEGNATE.aic_confezione)
)

/*
selezionare le richieste in cui tutte le confezioni sono disponibili
equivale a un'operazione di divisione
*/
SELECT CR.ID_RICHIESTA
FROM (
		SELECT *
		FROM Richieste_esplicite_farmaci
		WHERE completata = FALSE
) as REQ 
JOIN confezioni_rimaste_consegnare CR ON (REQ.ID_RICHIESTA=CR.ID_RICHIESTA)
GROUP BY CR.ID_RICHIESTA
/*per ogni richiesta conto il numero di confezioni anccora rimaste da soddisfare*/
HAVING COUNT(DISTINCT CR.AIC_CONFEZIONE) = (
	/*numero di confezioni per cui si hanno abbasta unità fisiche 
    in magazzino, per una data richiesta */
	SELECT COUNT(C.aic) as confezioniSoddisfabili
	FROM confezioni_rimaste_consegnare as R
	JOIN CONFEZIONI C ON (R.AIC_CONFEZIONE=C.aic)
	WHERE R.ID_RICHIESTA = CR.ID_RICHIESTA 
    AND R.u_fisiche_consegnare <= C.scatoleMagazzino
)
