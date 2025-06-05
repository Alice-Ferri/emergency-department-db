import os
import django
import sys

# Setup Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()

from app.models import (
    Somministrazione, ProceduraTerapeutica, DiConfezioni, RichiestaEsplicitaFarmaci,
    ConsegnaReparto, UnitaFisica, OrdineConfezione, Ordine, Magazziniere,
    PrescrizioneEsame, Diagnosi, Dimissione, Triage, Visita,
    CartellaClinica, Paziente, Medico, Infermiere, Tecnico, Turno,
    Reparto, Specializzazione, Confezione, Formato, Farmaco
)

def run():
    print("❗ Eliminazione dati in corso...")

    # Ordine importante: dai figli ai genitori
    Somministrazione.objects.all().delete()
    ProceduraTerapeutica.objects.all().delete()

    DiConfezioni.objects.all().delete()
    RichiestaEsplicitaFarmaci.objects.all().delete()

    ConsegnaReparto.objects.all().delete()
    UnitaFisica.objects.all().delete()

    OrdineConfezione.objects.all().delete()
    Ordine.objects.all().delete()

    PrescrizioneEsame.objects.all().delete()
    Diagnosi.objects.all().delete()
    Dimissione.objects.all().delete()
    Triage.objects.all().delete()
    Visita.objects.all().delete()

    Turno.objects.all().delete()
    CartellaClinica.objects.all().delete()
    Paziente.objects.all().delete()

    Medico.objects.all().delete()
    Infermiere.objects.all().delete()
    Tecnico.objects.all().delete()

    Reparto.objects.all().delete()
    Specializzazione.objects.all().delete()

    Confezione.objects.all().delete()
    Formato.objects.all().delete()
    Farmaco.objects.all().delete()

    Magazziniere.objects.all().delete()

    print("✅ Tutti i dati sono stati eliminati.")

if __name__ == '__main__':
    run()
