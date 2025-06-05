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
    unita_disponibili = list(UnitaFisica.objects.filter(consegna_reparto__isnull=True, esaurita=False))

    if not magazzinieri or not reparti or not unita_disponibili:
        print("⚠️  Dati insufficienti per generare le consegne.")
        return

    for _ in range(5):  # Genera 5 consegne
        magazziniere = random.choice(magazzinieri)
        reparto = random.choice(reparti)
        richiesta = random.choice(richieste) if random.random() < 0.5 else None

        consegna = ConsegnaReparto.objects.create(
            magazziniere=magazziniere,
            reparto=reparto,
            richiesta_esplicita=richiesta
        )

        # Assegna da 1 a 3 unità fisiche non ancora consegnate
        unita_per_consegna = random.sample(unita_disponibili, min(3, len(unita_disponibili)))
        for unita in unita_per_consegna:
            unita.consegna_reparto = consegna
            unita.save()
            unita_disponibili.remove(unita)

        print(f"✅ Creata consegna di {len(unita_per_consegna)} unità a {reparto.nome} da {magazziniere.nome} {magazziniere.cognome}")

if __name__ == "__main__":
    run()
