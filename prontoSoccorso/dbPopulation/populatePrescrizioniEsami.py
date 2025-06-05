import sys
import os
import random
import django
from datetime import timedelta
from django.core.files.base import ContentFile
from django.utils.text import slugify  # visto che usi slugify nel path
from django.utils import timezone

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()
from app.models import Visita, Medico, PrescrizioneEsame

def run():
    # Esempi di esami diagnostici
    esami = [
        "Radiografia torace",
        "TAC cranica",
        "Risonanza magnetica addome",
        "Ecografia addominale",
        "Elettrocardiogramma",
        "Emocromo completo",
        "Analisi urine",
    ]

    # Recupero medici e visite dal DB
    medici = list(Medico.objects.all())
    visite = list(Visita.objects.all())

    if not medici or not visite:
        print("Assicurati che esistano medici e visite nel database.")
        sys.exit()

    for visita in visite:
        # Ogni visita riceve 1-2 prescrizioni da medici casuali
        for _ in range(random.randint(1, 2)):
            medico = random.choice(medici)
            nome_esame = random.choice(esami)
            
            # Evita duplicati per stessa visita-medico-esame
            if PrescrizioneEsame.objects.filter(visita=visita, medico=medico, nome_esame=nome_esame).exists():
                continue

            data_prescrizione = visita.data_ingresso + timedelta(hours=random.randint(0, 6))

            # Determina se aggiungere referto: sempre se c'è dimissione, altrimenti 70%
            ha_dimissione = hasattr(visita, 'dimissione')
            aggiungi_referto = ha_dimissione or random.random() < 0.7

            prescrizione = PrescrizioneEsame(
                visita=visita,
                medico=medico,
                nome_esame=nome_esame,
                data_prescrizione=data_prescrizione,
            )
            if aggiungi_referto:
                data_esecuzione = data_prescrizione + timedelta(hours=random.randint(1, 12))
                contenuto = f"Referto per {nome_esame} effettuato il {data_esecuzione.strftime('%Y-%m-%d %H:%M')}"
                filename = f"referto_{visita.id}_{medico.id}_{slugify(nome_esame)}.txt"
                prescrizione.referto.save(filename, ContentFile(contenuto))
                prescrizione.data_esecuzione = data_esecuzione
            prescrizione.save()

    print("✅ Prescrizioni esami popolati con successo.")

if __name__ == "__main__":
    run()
