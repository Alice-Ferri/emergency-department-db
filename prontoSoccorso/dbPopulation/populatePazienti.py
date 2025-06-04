import sys
import os
import django

from app.models import Paziente, CartellaClinica

def run():
    pazienti = [
        {"nome": "Mario", "cognome": "Rossi", "codice_fiscale": "RSSMRA80A01H501U"},
        {"nome": "Luca", "cognome": "Bianchi", "codice_fiscale": "BNCLCU85B02F205Y"},
        {"nome": "Anna", "cognome": "Verdi", "codice_fiscale": "VRDANN90C03D345Z"},
        {"nome": "Giulia", "cognome": "Neri", "codice_fiscale": "NRIGLU95D04E789V"},
        {"nome": "Marco", "cognome": "Gialli", "codice_fiscale": "GLLMRC75E05F234W"},
        {"nome": "Elena", "cognome": "Russo", "codice_fiscale": "RSSELN60F06G567X"},
        {"nome": "Paolo", "cognome": "Ferrari", "codice_fiscale": "FRRPLL55G07H890Y"},
        {"nome": "Sara", "cognome": "Costa", "codice_fiscale": "CSTSRR65H08I123Z"},
        {"nome": "Davide", "cognome": "Conti", "codice_fiscale": "CNTDVD70I09J456X"},
        {"nome": "Laura", "cognome": "Marini", "codice_fiscale": "MRNLRA85J10K789W"},
    ]

    for p in pazienti:
        paziente_obj, created = Paziente.objects.get_or_create(codice_fiscale=p['codice_fiscale'], defaults=p)
        if created:
            CartellaClinica.objects.create(paziente=paziente_obj, note="")
        else:
            # Se paziente esiste ma non ha la cartella, la creo
            if not hasattr(paziente_obj, 'cartellaclinica'):
                CartellaClinica.objects.create(paziente=paziente_obj, note="Note cartella clinica")

if __name__ == "__main__":

    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
