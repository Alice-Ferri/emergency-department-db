import sys
import os
import django
import random

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import Tecnico, Specializzazione

def run():
    tecnici = [
        {"nome": "Alessandro", "cognome": "Greco", "codice_fiscale": "GRCALS80A01H501U"},
        {"nome": "Chiara", "cognome": "Bruni", "codice_fiscale": "BRNCHR85B02F205Y"},
        {"nome": "Lorenzo", "cognome": "Fontana", "codice_fiscale": "FNTLRZ90C03D345Z"},
        {"nome": "Martina", "cognome": "Conti", "codice_fiscale": "CNTMRT95D04E789V"},
        {"nome": "Simone", "cognome": "Villa", "codice_fiscale": "VLLSMN75E05F234W"},
    ]

    specializzazioni = list(Specializzazione.objects.all())
    if not specializzazioni:
        print("⚠️  Nessuna specializzazione trovata. Esegui prima populateSpecializzazioni.")
        return

    for tecnico_data in tecnici:
        tecnico_obj, created = Tecnico.objects.get_or_create(
            codice_fiscale=tecnico_data["codice_fiscale"],
            defaults={
                "nome": tecnico_data["nome"],
                "cognome": tecnico_data["cognome"]
            }
        )
        if created:
            tecnico_obj.specializzazioni.set(random.sample(specializzazioni, k=random.randint(1, min(2, len(specializzazioni)))))
            print(f"✅ Creato tecnico: {tecnico_obj}")
        else:
            print(f"ℹ️  Tecnico già esistente: {tecnico_obj}")

if __name__ == "__main__":
    run()
