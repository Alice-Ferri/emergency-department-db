import os
import django
import sys

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()
from app.models import Farmaco, Formato, Confezione

def run():
    # Dati di esempio
    FARMACI = [
        {
            "nome": "Paracetamolo",
            "codice": "F001",
            "produttore": "PharmaCorp",
            "principio_attivo": "Paracetamolo",
            "formati": [
                {
                    "nome": "Compressa 500mg",
                    "confezioni": [
                        {"codice_aic": "AIC001", "numero_utilizzi": 10},
                        {"codice_aic": "AIC002", "numero_utilizzi": 20}
                    ]
                },
                {
                    "nome": "Sciroppo 250mg/5ml",
                    "confezioni": [
                        {"codice_aic": "AIC003", "numero_utilizzi": 30}
                    ]
                }
            ]
        },
        {
            "nome": "Ibuprofene",
            "codice": "F002",
            "produttore": "MediFarm",
            "principio_attivo": "Ibuprofene",
            "formati": [
                {
                    "nome": "Compressa 200mg",
                    "confezioni": [
                        {"codice_aic": "AIC004", "numero_utilizzi": 15}
                    ]
                }
            ]
        },
        {
            "nome": "Amoxicillina",
            "codice": "F003",
            "produttore": "AntibioMed",
            "principio_attivo": "Amoxicillina",
            "formati": [
                {
                    "nome": "Capsula 500mg",
                    "confezioni": [
                        {"codice_aic": "AIC005", "numero_utilizzi": 12}
                    ]
                },
                {
                    "nome": "Sospensione orale 250mg/5ml",
                    "confezioni": [
                        {"codice_aic": "AIC006", "numero_utilizzi": 25}
                    ]
                }
            ]
        },
        {
            "nome": "Omeprazolo",
            "codice": "F004",
            "produttore": "GastroPharm",
            "principio_attivo": "Omeprazolo",
            "formati": [
                {
                    "nome": "Capsula 20mg",
                    "confezioni": [
                        {"codice_aic": "AIC007", "numero_utilizzi": 14}
                    ]
                }
            ]
        },
        {
            "nome": "Loratadina",
            "codice": "F005",
            "produttore": "AllerBio",
            "principio_attivo": "Loratadina",
            "formati": [
                {
                    "nome": "Compressa 10mg",
                    "confezioni": [
                        {"codice_aic": "AIC008", "numero_utilizzi": 10}
                    ]
                },
                {
                    "nome": "Sciroppo 5mg/5ml",
                    "confezioni": [
                        {"codice_aic": "AIC009", "numero_utilizzi": 20}
                    ]
                }
            ]
        }
    ]

    # Popolamento
    for f in FARMACI:
        farmaco, _ = Farmaco.objects.get_or_create(
            codice=f["codice"],
            defaults={
                "nome": f["nome"],
                "produttore": f["produttore"],
                "principio_attivo": f["principio_attivo"]
            }
        )

        for formato_data in f["formati"]:
            formato, _ = Formato.objects.get_or_create(
                nome=formato_data["nome"],
                farmaco=farmaco
            )

            for conf_data in formato_data["confezioni"]:
                Confezione.objects.get_or_create(
                    codice_aic=conf_data["codice_aic"],
                    defaults={
                        "formato": formato,
                        "numero_utilizzi": conf_data["numero_utilizzi"]
                    }
                )

    print("✅ Farmaci, formati e confezioni caricati. Le unità fisiche saranno generate solo dagli ordini chiusi.")

if __name__ == "__main__":
    run()
