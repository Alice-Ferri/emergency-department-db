import sys
import os
import django
import random
from datetime import datetime, timedelta

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import Medico, Confezione, RichiestaEsplicitaFarmaci, DiConfezioni

def run():
    medici = list(Medico.objects.all())
    confezioni = list(Confezione.objects.all())

    if not medici or not confezioni:
        print("Errore: servono medici e confezioni già nel database.")
        return

    for i in range(5):  # Crea 5 richieste esplicite
        medico = random.choice(medici)
        data_ora = datetime.now() - timedelta(days=random.randint(0, 10))

        richiesta = RichiestaEsplicitaFarmaci.objects.create(
            medico=medico,
            data_ora=data_ora
        )
        print(f"Creata richiesta #{richiesta.id} da {medico}")

        # Aggiunge 1-3 confezioni a ciascuna richiesta
        for _ in range(random.randint(1, 3)):
            confezione = random.choice(confezioni)
            quantita = random.randint(1, 5)

            DiConfezioni.objects.create(
                richiesta=richiesta,
                confezione=confezione,
                quantita=quantita
            )
            print(f"  -> Confezione {confezione.id} x {quantita}")

if __name__ == "__main__":
    run()
