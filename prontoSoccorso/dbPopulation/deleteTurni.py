import sys
import os
import django

# Configura Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import Turno

def deleteTurni():
    # Conta le visite da eliminare
    turni_da_eliminare = Turno.objects.count()

    # Elimina tutti i turni
    Turno.objects.all().delete()

    print(f"🗑️ {turni_da_eliminare} turni eliminati con successo.")


if __name__ == "__main__":
    deleteTurni()
