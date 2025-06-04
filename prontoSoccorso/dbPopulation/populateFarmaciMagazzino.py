import sys
import random
import os
import django
from datetime import datetime, timedelta
from django.utils import timezone

from app.models import Magazziniere, Ordine, OrdineConfezione, Confezione, UnitaFisica

def run():
    # Dati di esempio
    NOMI = ['Mario', 'Luisa', 'Giulia', 'Alessandro', 'Francesca', 'Luca', 'Chiara', 'Davide']
    COGNOMI = ['Rossi', 'Bianchi', 'Verdi', 'Russo', 'Ferrari', 'Conti', 'Gallo', 'Esposito']

    # Crea magazzinieri
    for _ in range(3):
        nome = random.choice(NOMI)
        cognome = random.choice(COGNOMI)
        codice_fiscale = f"{nome[:3].upper()}{cognome[:3].upper()}{random.randint(1000, 9999)}"

        Magazziniere.objects.get_or_create(
            codice_fiscale=codice_fiscale,
            defaults={'nome': nome, 'cognome': cognome}
        )

    magazzinieri = list(Magazziniere.objects.all())
    confezioni = list(Confezione.objects.all())

    if not confezioni:
        print("⚠️ Nessuna confezione trovata nel database.")
        sys.exit()

    # Crea ordini
    for _ in range(30):
        magazziniere = random.choice(magazzinieri)
        data_ora = timezone.make_aware(datetime.now() - timedelta(days=random.randint(1, 30)))
        stato = random.choice(['aperto', 'chiuso'])  # solo se chiuso verranno create unità fisiche

        ordine = Ordine.objects.create(
            data_ora_invio=data_ora,
            stato=stato,
            magazziniere=magazziniere
        )

        num_confezioni = random.randint(1, 5)
        for _ in range(num_confezioni):
            confezione = random.choice(confezioni)
            quantita = random.randint(1, 5)

            # Crea collegamento tra ordine e confezione
            OrdineConfezione.objects.create(
                ordine=ordine,
                confezione=confezione,
                quantita=quantita
            )

            # Se l'ordine è chiuso, crea le unità fisiche
            if stato == 'chiuso':
                for _ in range(quantita):
                    id_unita = f"UF{random.randint(10000, 99999)}"
                    lotto = f"L{random.randint(1000, 9999)}"
                    scadenza = datetime.now().date() + timedelta(days=random.randint(180, 720))

                    UnitaFisica.objects.create(
                        confezione=confezione,
                        id_unita=id_unita,
                        lotto=lotto,
                        scadenza=scadenza,
                        quantita_utilizzata=0,
                        esaurita=False,
                        ordine=ordine
                    )

    print("✅ Ordini popolati con unità fisiche solo se lo stato è 'chiuso'.")

if __name__ == "__main__":

    # Setup Django
    sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'prontoSoccorso.settings')
    django.setup()
    run()
