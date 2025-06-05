import os
import django
import sys
import shutil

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

def elimina_file_referti():
    print("🗑️ Eliminazione file referti...")
    for esame in PrescrizioneEsame.objects.all():
        if esame.referto and esame.referto.name and esame.referto.storage.exists(esame.referto.name):
            try:
                esame.referto.delete(save=False)
            except Exception as e:
                print(f"Errore nell'eliminazione di {esame.referto.name}: {e}")
    
    # Rimuove la directory 'media/referti/' se esiste
    referti_dir = os.path.join("media", "referti")
    if os.path.exists(referti_dir):
        shutil.rmtree(referti_dir, ignore_errors=True)

def run():
    print("❗ Eliminazione dati in corso...")

    elimina_file_referti()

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

    print("✅ Tutti i dati e i file referti sono stati eliminati.")

if __name__ == '__main__':
    run()
