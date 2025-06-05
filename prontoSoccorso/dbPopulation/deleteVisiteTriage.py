import sys
import os
import django

# Configura Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import Visita

def deleteVisiteTriage():
    # Conta le visite da eliminare
    visite_da_eliminare = Visita.objects.count()

    # Elimina tutte le visite (e automaticamente anche i triage associati)
    Visita.objects.all().delete()

    print(f"🗑️ {visite_da_eliminare} visite (e relativi triage) eliminate con successo.")

if __name__ == "__main__":
    deleteVisiteTriage()