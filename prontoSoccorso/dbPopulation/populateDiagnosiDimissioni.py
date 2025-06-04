import sys
import os
import django
import random
from datetime import timedelta
from django.utils import timezone


from app.models import Visita, Medico, Diagnosi, Dimissione

def run():
    # Note di esempio per diagnosi e dimissioni
    NOTE_DIAGNOSI = [
        "Paziente presenta sintomi di infezione respiratoria.",
        "Sospetta frattura alla mano sinistra.",
        "Diagnosi di ipertensione arteriosa.",
        "Segni di dermatite allergica.",
        "Diagnosi di influenza stagionale."
    ]

    NOTE_DIMISSIONE = [
        "Dimissione con terapia a domicilio.",
        "Paziente in buone condizioni, consigliata visita di controllo.",
        "Dimissione con prescrizione farmaci e riposo.",
        "Consigliata dieta leggera e monitoraggio pressione.",
        "Dimissione con indicazioni per fisioterapia."
    ]

    # Recupera tutti i medici e visite dal database
    medici = list(Medico.objects.all())
    visite = list(Visita.objects.all())

    if not medici or not visite:
        print("⚠️ Assicurati che nel database ci siano medici e visite.")
        sys.exit()

    diagnosi_create_count = 0
    dimissioni_create_count = 0

    for visita in visite:
        # Controlla che non esista già una diagnosi o dimissione per la visita
        if not hasattr(visita, 'diagnosi'):
            medico_diag = random.choice(medici)
            data_diag = visita.data_ingresso + timedelta(hours=random.randint(0, 6))
            Diagnosi.objects.create(
                visita=visita,
                medico=medico_diag,
                data=data_diag,
                note=random.choice(NOTE_DIAGNOSI)
            )
            diagnosi_create_count += 1

        # Per la dimissione, facciamo che il 70% delle visite hanno dimissione
        if not hasattr(visita, 'dimissione') and random.random() < 0.7:
            medico_dim = random.choice(medici)
            data_dim = visita.data_ingresso + timedelta(days=random.randint(1, 7))
            print(data_dim)
            print(visita.data_ingresso)
            Dimissione.objects.create(
                visita=visita,
                medico=medico_dim,
                data=data_dim,
                note=random.choice(NOTE_DIMISSIONE)
            )
            dimissioni_create_count += 1

    print(f"✅ {diagnosi_create_count} diagnosi create.")
    print(f"✅ {dimissioni_create_count} dimissioni create.")

if __name__ == "__main__":
    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
