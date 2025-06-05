import sys
import os
import django

# Configura Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import RichiestaEsplicitaFarmaci

def deleteTurni():
    # Conta le visite da eliminare
    richieste_da_eliminare = RichiestaEsplicitaFarmaci.objects.count()

    # Elimina tutti i turni
    RichiestaEsplicitaFarmaci.objects.all().delete()

    print(f"🗑️ {richieste_da_eliminare} richieste esplicite eliminate con successo.")


if __name__ == "__main__":
    deleteTurni()
