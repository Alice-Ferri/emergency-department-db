"""
    Popola la tabella di medici, assicurati di eseguire populateSpecializzazioni
    prima di questa.
"""

import sys
import os
import django

from app.models import Medico, Specializzazione

def run():
    # Carica tutte le specializzazioni dal DB in un dizionario per accesso rapido
    specializzazioni_obj = {spec.nome: spec for spec in Specializzazione.objects.all()}

    medici = [
        {"nome": "Giovanni", "cognome": "Verdi", "codice_fiscale": "VRDGVN70A01B123C", "specializzazioni": ["Cardiologia", "Neurologia"]},
        {"nome": "Francesca", "cognome": "Neri", "codice_fiscale": "NRIFNC75B02C456D", "specializzazioni": ["Pediatria"]},
        {"nome": "Luca", "cognome": "Rossi", "codice_fiscale": "RSSLCU80C03D789E", "specializzazioni": ["Ortopedia"]},
        {"nome": "Elena", "cognome": "Bianchi", "codice_fiscale": "BNCELN85D04E012F", "specializzazioni": ["Dermatologia"]},
    ]

    for m in medici:
        medico_obj, created = Medico.objects.get_or_create(codice_fiscale=m['codice_fiscale'], defaults={
            'nome': m['nome'],
            'cognome': m['cognome'],
        })

        for spec_nome in m['specializzazioni']:
            spec_obj = specializzazioni_obj.get(spec_nome)
            if spec_obj:
                medico_obj.specializzazioni.add(spec_obj)

        medico_obj.save()

if __name__ == "__main__":
    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
