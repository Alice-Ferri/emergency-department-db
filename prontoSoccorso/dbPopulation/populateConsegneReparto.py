import sys
import os
import django
import random
from datetime import datetime, timedelta

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import (
    ConsegnaReparto, Magazziniere, Reparto, UnitaFisica, RichiestaEsplicitaFarmaci
)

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

        # Se la consegna è per una richiesta esplicita, limita le unità a quelle delle confezioni richieste
        if richiesta:
            confezioni_richieste = richiesta.di_confezioni.values_list('confezione_id', flat=True)
            unita_filtrate = [u for u in unita_disponibili_base if u.confezione_id in confezioni_richieste]
        else:
            unita_filtrate = unita_disponibili_base[:]

        if not unita_filtrate:
            print("⛔ Nessuna unità adatta disponibile per questa consegna.")
            continue

        unita_per_consegna = random.sample(unita_filtrate, min(3, len(unita_filtrate)))

        consegna = ConsegnaReparto.objects.create(
            magazziniere=magazziniere,
            reparto=reparto,
            richiesta_esplicita=richiesta
        )

        for unita in unita_per_consegna:
            unita.consegna_reparto = consegna
            unita.save()
            unita_disponibili_base.remove(unita)

        print(f"✅ Creata consegna di {len(unita_per_consegna)} unità a {reparto.nome} da {magazziniere.nome} {magazziniere.cognome}"
              + (f" (richiesta {richiesta.id})" if richiesta else ""))

if __name__ == "__main__":
    run()
