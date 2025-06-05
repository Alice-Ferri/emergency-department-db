import sys
import os
import django

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()
from app.models import Reparto

def run():
    reparti = [
        "Osservazione Breve Intensiva (OBI)",
        "Traumatologia d'urgenza",
        "Emergenze Mediche",
        "Codici Minori (Area Verde)",
        "Rianimazione / Terapia Intensiva"
    ]

    for nome in reparti:
        reparto_obj, created = Reparto.objects.get_or_create(nome=nome)
        if created:
            print(f"Creato reparto: {nome}")
        else:
            print(f"Reparto già esistente: {nome}")

if __name__ == "__main__":
    run()
