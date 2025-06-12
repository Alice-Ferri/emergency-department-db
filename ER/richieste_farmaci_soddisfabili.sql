-- numero di confezioni rimaste da consegnare per soddisfare la richiesta, per ogni tipologia di confezione, per ogni richiesta ancora incompleta
WITH rimanenze AS (
SELECT REQ.ID_RICHIESTA, QCR.aic_confezione, QCR.quantità as q_rimanente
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
SELECT REQ.ID_RICHIESTA, QCR.aic_confezione, QCR.quantità - CONSEGN.q_consegnata as q_rimanente
	FROM (
		SELECT *
		FROM Richieste_esplicite_farmaci
		WHERE completata = FALSE
	) as REQ
	JOIN QUANTITA_CONFEZIONI_RICHIESTE QCR ON (REQ.ID_RICHIESTA=QCR.ID_RICHIESTA) 
	JOIN (
		SELECT REQ.ID_RICHIESTA, U.AIC_CONFEZIONE, COUNT(*) as q_consegnata
		FROM (
			SELECT *
			FROM Richieste_esplicite_farmaci
			WHERE completata = FALSE
		) as REQ
		JOIN CONSEGNE_REPARTO CR ON (REQ.ID_RICHIESTA=CR.ID_RICHIESTA)
		JOIN UNITA_FISICHE U ON (CR.ID_CONSEGNA=U.ID_CONSEGNA)
		GROUP BY REQ.ID_RICHIESTA, U.AIC_CONFEZIONE
	) AS CONSEGN
	ON (REQ.ID_RICHIESTA=CONSEGN.ID_RICHIESTA AND QCR.aic_confezione=CONSEGN.aic_confezione)
)

/*
selezionare le richieste in cui tutte le confezioni sono disponibili
equivale a un'operazione di divisione
*/
SELECT QCR.ID_RICHIESTA
FROM (
		SELECT *
		FROM Richieste_esplicite_farmaci
		WHERE completata = FALSE
) as REQ 
JOIN QUANTITA_CONFEZIONI_RICHIESTE QCR ON (REQ.ID_RICHIESTA=QCR.ID_RICHIESTA)
GROUP BY QCR.ID_RICHIESTA
HAVING COUNT(DISTINCT QCR.AIC_CONFEZIONE) = (
	-- confezioni per cui si ha la disponibilità, per una data richiesta 
	SELECT COUNT(C.aic) as confezioniSoddisfabili
	FROM rimanenze as R
	JOIN CONFEZIONI C ON (R.AIC_CONFEZIONE=C.aic)
	WHERE R.ID_RICHIESTA = QCR.ID_RICHIESTA 
    AND R.q_rimanente <= C.scatoleMagazzino
)
