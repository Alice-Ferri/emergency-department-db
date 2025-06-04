import sys
import os
import django
import random
from datetime import timedelta, datetime
from django.utils import timezone

from app.models import CartellaClinica, Visita, Triage, Infermiere

def run():
    # Gravità disponibili
    GRAVITA = ['bianco', 'verde', 'giallo', 'rosso']
    NOTE_ESEMPI = [
        "Dolore al petto riferito da 2 ore.",
        "Febbre e tosse persistente.",
        "Sospetta frattura alla caviglia.",
        "Mal di testa improvviso e intenso.",
        "Lividi e dolore dopo una caduta.",
        "Dolore addominale acuto.",
        "Capogiri e nausea al risveglio.",
        "Svenimento al lavoro.",
    ]

    # Recupera infermieri
    infermieri = list(Infermiere.objects.all())
    if not infermieri:
        print("⚠️ Nessun infermiere trovato nel database. Popola prima gli infermieri.")
        sys.exit()

    # Recupera tutte le cartelle cliniche
    cartelle = CartellaClinica.objects.all()
    total_visite = 0

    for cartella in cartelle:
        num_visite = random.randint(1, 3)
        data_visita = timezone.make_aware(datetime.now())
        visita = Visita.objects.create(
            cartella_clinica=cartella,
            data_ingresso=data_visita
        )
        Triage.objects.create(
            visita=visita,
            infermiere=random.choice(infermieri),
            note=random.choice(NOTE_ESEMPI),
            gravita=random.choice(GRAVITA),
            data=data_visita
        )
        total_visite += 1
        for _ in range(num_visite - 1):
            # Data casuale nelle ultime 30 giorni
            giorni_fa = random.randint(0, 30)
            ora_casuale = timedelta(
                hours=random.randint(0, 23),
                minutes=random.randint(0, 59)
            )
            data_visita = timezone.make_aware(datetime.now() + timedelta(days=giorni_fa) + ora_casuale)

            # Crea visita con data manuale
            visita = Visita.objects.create(
                cartella_clinica=cartella,
                data_ingresso=data_visita
            )

            # Crea triage
            Triage.objects.create(
                visita=visita,
                infermiere=random.choice(infermieri),
                note=random.choice(NOTE_ESEMPI),
                gravita=random.choice(GRAVITA),
                data=data_visita  # allineiamo la data anche nel triage
            )
            total_visite += 1

    print(f"✅ {total_visite} visite con date casuali create per {cartelle.count()} pazienti.")

if __name__ == "__main__":

    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
