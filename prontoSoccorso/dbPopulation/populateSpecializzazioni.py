import sys
import os
import django

from app.models import Specializzazione

def run():
    specializzazioni_lista = [
        "Cardiologia",
        "Neurologia",
        "Pediatria",
        "Ortopedia",
        "Dermatologia"
    ]

    for nome in specializzazioni_lista:
        Specializzazione.objects.get_or_create(nome=nome)

if __name__ == "__main__":

    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
