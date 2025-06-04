import sys
import os
import django

from app.models import Infermiere

def run():
    infermieri = [
        {"nome": "Giovanni", "cognome": "Riva", "codice_fiscale": "RVAGVN80A01H501U"},
        {"nome": "Chiara", "cognome": "Fontana", "codice_fiscale": "FNTCHR85B02F205Y"},
        {"nome": "Stefano", "cognome": "Greco", "codice_fiscale": "GRCSTF90C03D345Z"},
        {"nome": "Francesca", "cognome": "Sala", "codice_fiscale": "SLAFNC95D04E789V"},
        {"nome": "Andrea", "cognome": "Marchetti", "codice_fiscale": "MRCHND75E05F234W"},
        {"nome": "Valentina", "cognome": "De Luca", "codice_fiscale": "DLCVLT60F06G567X"},
        {"nome": "Alessandro", "cognome": "Pellegrini", "codice_fiscale": "PLGLSN55G07H890Y"},
        {"nome": "Martina", "cognome": "Coppola", "codice_fiscale": "CPPLMT65H08I123Z"},
        {"nome": "Fabio", "cognome": "Testa", "codice_fiscale": "TSTFBO70I09J456X"},
        {"nome": "Ilaria", "cognome": "Ruggieri", "codice_fiscale": "RGRLRI85J10K789W"},
    ]

    for i in infermieri:
        Infermiere.objects.get_or_create(codice_fiscale=i['codice_fiscale'], defaults=i)

if __name__ == "__main__":
    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
