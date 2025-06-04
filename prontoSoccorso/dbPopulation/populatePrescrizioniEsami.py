import sys
import os
import random
import django
from datetime import timedelta
from django.utils import timezone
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

            # Simula data di esecuzione e referto nel 70% dei casi
            if random.random() < 0.7:
                data_esecuzione = data_prescrizione + timedelta(hours=random.randint(1, 12))
                
                # Estraggo anno, mese, giorno da data_esecuzione per la cartella
                anno = data_esecuzione.year
                mese = f"{data_esecuzione.month:02d}"
                giorno = f"{data_esecuzione.day:02d}"

                # Percorso cartella con anno/mese/giorno
                dir_path = f"referti/{anno}/{mese}/{giorno}"
                referto_filename = f"referto_{visita.id}_{medico.id}_{nome_esame.replace(' ', '_')}.txt"
                referto_path = f"{dir_path}/{referto_filename}"

                # Crea file finto di referto
                os.makedirs(os.path.dirname(f"media/{referto_path}"), exist_ok=True)
                with open(f"media/{referto_path}", "w") as f:
                    f.write(f"Referto per {nome_esame} effettuato il {data_esecuzione.strftime('%Y-%m-%d %H:%M')}")
            else:
                data_esecuzione = None
                referto_path = None

            PrescrizioneEsame.objects.create(
                visita=visita,
                medico=medico,
                nome_esame=nome_esame,
                data_prescrizione=data_prescrizione,
                data_esecuzione=data_esecuzione,
                referto=referto_path
            )

    print("Prescrizioni esami popolati con successo.")

if __name__ == "__main__":
    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
