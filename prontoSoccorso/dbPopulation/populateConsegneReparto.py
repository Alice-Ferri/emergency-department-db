import sys
import os
import django
import random
from collections import defaultdict

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import (
    ConsegnaReparto, Magazziniere, Reparto, UnitaFisica, RichiestaEsplicitaFarmaci, DiConfezioni
)

def get_unita_da_consegnare(richiesta):
    """
    Restituisce un dizionario {confezione_id: quantità da consegnare}
    per la richiesta esplicita specificata, tenendo conto delle consegne già fatte.
    """
    da_consegnare = {}
    for item in richiesta.di_confezioni.all():
        richiesti = item.quantita
        consegnati = UnitaFisica.objects.filter(
            consegna_reparto__richiesta_esplicita=richiesta,
            confezione=item.confezione
        ).count()
        rimanenti = max(0, richiesti - consegnati)
        if rimanenti > 0:
            da_consegnare[item.confezione_id] = rimanenti
    return da_consegnare

def run():
    magazzinieri = list(Magazziniere.objects.all())
    reparti = list(Reparto.objects.all())
    richieste = list(RichiestaEsplicitaFarmaci.objects.all())
    unita_disponibili_base = list(UnitaFisica.objects.filter(consegna_reparto__isnull=True, esaurita=False))

    if not magazzinieri or not reparti or not unita_disponibili_base:
        print("⚠️  Dati insufficienti per generare le consegne.")
        return

    for _ in range(10):
        magazziniere = random.choice(magazzinieri)
        reparto = random.choice(reparti)
        richiesta = random.choice(richieste) if random.random() < 0.5 else None

        unita_da_consegnare = []

        if richiesta:
            da_consegnare = get_unita_da_consegnare(richiesta)
            if not da_consegnare:
                print(f"⛔ Nessuna unità necessaria per la richiesta {richiesta.id}")
                continue

            for confezione_id, n_mancanti in da_consegnare.items():
                disponibili = [
                    u for u in unita_disponibili_base if u.confezione_id == confezione_id
                ]
                scelti = disponibili[:n_mancanti]
                unita_da_consegnare.extend(scelti)

        else:
            # consegna generica: prendi fino a 3 unità qualunque
            unita_da_consegnare = random.sample(unita_disponibili_base, min(3, len(unita_disponibili_base)))

        if not unita_da_consegnare:
            print("⛔ Nessuna unità adatta disponibile per questa consegna.")
            continue

        consegna = ConsegnaReparto.objects.create(
            magazziniere=magazziniere,
            reparto=reparto,
            richiesta_esplicita=richiesta
        )

        for unita in unita_da_consegnare:
            unita.consegna_reparto = consegna
            unita.save()
            if unita in unita_disponibili_base:
                unita_disponibili_base.remove(unita)

        print(f"✅ Consegna di {len(unita_da_consegnare)} unità a {reparto.nome} da {magazziniere.nome} {magazziniere.cognome}"
              + (f" (richiesta {richiesta.id})" if richiesta else ""))

if __name__ == "__main__":
    run()
