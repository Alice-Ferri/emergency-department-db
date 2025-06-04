import os
import django
import random
import sys
from datetime import datetime, timedelta

from app.models import Visita, Dimissione, ProceduraTerapeutica, Somministrazione, UnitaFisica, Medico, Infermiere

def run():
    visite = list(Visita.objects.all())
    unita_disponibili = list(UnitaFisica.objects.filter(esaurita=False))
    infermieri = list(Infermiere.objects.all())

    num_procedure = 0
    num_somministrazioni = 0

    for visita in visite:
        if (not hasattr(visita, 'dimissione') and random.random() < .7) or hasattr(visita, 'dimissione'):
            medico = random.choice(Medico.objects.all())
            triage_data = visita.data_ingresso
            dimissione_data = visita.dimissione.data if hasattr(visita, 'dimissione') else None
            # Genera una data randomica tra triage e dimissione (o adesso se dimissione non presente)
            if dimissione_data and triage_data and triage_data < dimissione_data:
                delta = dimissione_data - triage_data
                print(dimissione_data)
                print(triage_data)
                seconds_offset = random.randint(60, int(delta.total_seconds()))  # almeno 1 minuto dopo il triage, 1 prima della dimissione
                data_ora = triage_data + timedelta(seconds=seconds_offset)
            else:
                # fallback: dopo triage, entro 2 ore
                data_ora = triage_data + timedelta(minutes=random.randint(10, 120))
            procedura = ProceduraTerapeutica.objects.create(
                visita=visita,
                medico=medico,
                nome=f"Terapia automatica {datetime.now().strftime('%H:%M:%S')}",
                data_ora_creazione=data_ora
            )
            num_procedure += 1

            # Trova unità valida
            unita = None
            while unita_disponibili:
                candidata = random.choice(unita_disponibili)
                if candidata.quantita_utilizzata < candidata.confezione.numero_utilizzi and not candidata.esaurita:
                    unita = candidata
                    break
                else:
                    unita_disponibili.remove(candidata)

            if unita:
                infermiere = random.choice(infermieri)
                try:
                    # Genera una data randomica tra triage e dimissione (o adesso se dimissione non presente)
                    if dimissione_data and data_ora and data_ora < dimissione_data:
                        delta = dimissione_data - data_ora
                        print(dimissione_data)
                        print(data_ora)
                        seconds_offset = random.randint(60, int(delta.total_seconds()))  # almeno 1 minuto dopo il triage, 1 prima della dimissione
                        data_ora = data_ora + timedelta(seconds=seconds_offset)
                    else:
                        # fallback: dopo triage, entro 2 ore
                        data_ora = data_ora + timedelta(minutes=random.randint(10, 120))

                    Somministrazione.objects.create(
                        procedura=procedura,
                        unita_fisica=unita,
                        infermiere=infermiere,
                        data_ora=data_ora
                    )
                    num_somministrazioni += 1
                except Exception as e:
                    print(f"Errore nella somministrazione: {e}")
            else:
                print("⚠️ Nessuna unità fisica disponibile valida.")

    print(f"✅ {num_procedure} procedure terapeutiche create.")
    print(f"💉 {num_somministrazioni} somministrazioni associate a visite con dimissione.")

if __name__ == "__main__":

    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
