import sys
import os
import django

# Configura Django
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
django.setup()
from populateVisiteTriage import run as populateVisiteTriage
from populateDiagnosiDimissioni import run as populateDiagnosiDimissioni
from populateFarmaci import run as populateFarmaci
from populateFarmaciMagazzino import run as populateFarmaciMagazzino
from populateInfermieri import run as populateInfermieri
from populateMedici import run as populateMedici
from populatePazienti import run as populatePazienti
from populatePrescrizioniEsami import run as populatePrescrizioniEsami
from populateProcedureSomministrazioni import run as populateProcedureSomministrazioni
from populateSpecializzazioni import run as populateSpecializzazioni
from populateReparti import run as populateReparti
from populateRichiesteEsplicite import run as populateRichiesteEsplicite
from populateTurni import run as populateTurni
from populateTecnici import run as populateTecnici
from populateConsegneReparto import run as populateConsegneReparto


if __name__ == "__main__":
    populateReparti()
    populateSpecializzazioni()
    populateMedici()
    populateInfermieri()
    populateTecnici()
    populateTurni()
    populatePazienti()
    populateFarmaci()
    populateFarmaciMagazzino()
    populateVisiteTriage()
    populateDiagnosiDimissioni()
    populatePrescrizioniEsami()
    populateProcedureSomministrazioni()
    populateRichiesteEsplicite()
    populateConsegneReparto()