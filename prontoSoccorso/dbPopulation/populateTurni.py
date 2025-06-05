import sys
import os
import django
from datetime import time
import random

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import Medico, Infermiere, Tecnico, Turno, Reparto

def run():
    giorni = ['Lun', 'Mar', 'Mer', 'Gio', 'Ven', 'Sab', 'Dom']
    fasce_orarie = [
        (time(8, 0), time(14, 0)),
        (time(14, 0), time(20, 0)),
        (time(20, 0), time(8, 0)),  # Turno notturno
    ]

    reparti = list(Reparto.objects.all())
    if not reparti:
        print("⚠️  Nessun reparto trovato. Esegui prima populateReparti.")
        return

    def assegna_turni(personale, ruolo):
        for persona in personale:
            skip = random.randint(0, 6)
            for i in range(7):
                # 6 turni a settimana
                if i == skip:
                    continue
                giorno = giorni[i]
                ora_inizio, ora_fine = random.choice(fasce_orarie)
                reparto = random.choice(reparti)

                kwargs = {
                    'giorno': giorno,
                    'ora_inizio': ora_inizio,
                    'ora_fine': ora_fine,
                    'reparto': reparto
                }

                if ruolo == 'medico':
                    kwargs['medico'] = persona
                elif ruolo == 'infermiere':
                    kwargs['infermiere'] = persona
                elif ruolo == 'tecnico':
                    kwargs['tecnico'] = persona

                Turno.objects.create(**kwargs)
            print(f"✅ Turni creati per {ruolo}: {persona}")

    assegna_turni(Medico.objects.all(), 'medico')
    assegna_turni(Infermiere.objects.all(), 'infermiere')
    assegna_turni(Tecnico.objects.all(), 'tecnico')

if __name__ == "__main__":
    run()
