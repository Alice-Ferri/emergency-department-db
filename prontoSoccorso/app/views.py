from django.shortcuts import render, get_object_or_404
from .models import *
from django.db.models import Count, Prefetch, Case, When, Value, IntegerField, Sum
from django.shortcuts import render
from collections import defaultdict

def home(request):
    return render(request, 'home.html')

def lista_pazienti(request):
    pazienti = Paziente.objects.all()
    return render(request, 'paziente/lista.html', {'pazienti': pazienti})

def dettaglio_cartella(request, paziente_id):
    paziente = get_object_or_404(Paziente, pk=paziente_id)
    try:
        cartella = paziente.cartellaclinica

        procedure_qs = ProceduraTerapeutica.objects.prefetch_related('somministrazioni')
        visite = (
            Visita.objects
            .filter(cartella_clinica=cartella)
            .select_related('triage__infermiere')
            .prefetch_related(Prefetch('procedure_terapeutiche', queryset=procedure_qs))
            .order_by('-data_ingresso')
        )
    except CartellaClinica.DoesNotExist:
        cartella = None
        visite = []

    return render(request, 'paziente/dettaglio_cartella.html', {
        'paziente': paziente,
        'cartella': cartella,
        'visite': visite,
    })


def lista_medici(request):
    # Recupera tutti i medici, prefetch delle specializzazioni per ottimizzare le query
    medici = Medico.objects.prefetch_related('specializzazioni').all()
    return render(request, 'medico/lista.html', {'medici': medici})

def lista_infermieri(request):
    # Recupera tutti i medici, prefetch delle specializzazioni per ottimizzare le query
    infermieri = Infermiere.objects.all()
    return render(request, 'infermiere/lista.html', {'infermieri': infermieri})

def lista_tecnici(request):
    # Recupera tutti i medici, prefetch delle specializzazioni per ottimizzare le query
    medici = Tecnico.objects.prefetch_related('specializzazioni').all()
    return render(request, 'tecnico/lista.html', {'tecnici': medici})

GIORNI_ORDINE = {
    'Lun': 1,
    'Mar': 2,
    'Mer': 3,
    'Gio': 4,
    'Ven': 5,
    'Sab': 6,
    'Dom': 7,
}
ordine_giorni = Case(
    *[When(giorno=key, then=Value(val)) for key, val in GIORNI_ORDINE.items()],
    output_field=IntegerField()
)

def turni_medico(request, medico_id):
    medico = get_object_or_404(Medico, pk=medico_id)
    turni = medico.turni.select_related('reparto').annotate(ordine_giorno=ordine_giorni).order_by('ordine_giorno', 'ora_inizio')
    return render(request, 'medico/turni.html', {'medico': medico, 'turni': turni})

def turni_infermiere(request, infermiere_id):
    infermiere = get_object_or_404(Infermiere, pk=infermiere_id)
    turni = infermiere.turni.select_related('reparto').annotate(ordine_giorno=ordine_giorni).order_by('ordine_giorno', 'ora_inizio')
    return render(request, 'infermiere/turni.html', {'infermiere': infermiere, 'turni': turni})

def turni_tecnico(request, tecnico_id):
    tecnico = get_object_or_404(Tecnico, pk=tecnico_id)
    turni = tecnico.turni.select_related('reparto').annotate(ordine_giorno=ordine_giorni).order_by('ordine_giorno', 'ora_inizio')
    return render(request, 'tecnico/turni.html', {'tecnico': tecnico, 'turni': turni})

def pazienti_per_gravita(request):
    # Filtra visite senza dimissioni
    visite_senza_diagnosi = Visita.objects.filter(dimissione__isnull=True)

    # Conta per codice gravità
    gravita_counts = visite_senza_diagnosi.values('triage__gravita').annotate(totale=Count('id'))

    # Converti in dizionario: {'rosso': 5, 'verde': 3, ...}
    dati = {item['triage__gravita']: item['totale'] for item in gravita_counts}

    tutti_codici = ['bianco', 'verde', 'giallo', 'rosso']
    contatori = {codice: dati.get(codice, 0) for codice in tutti_codici}

    return render(request, 'paziente/pazienti_per_gravita.html', {'contatori': contatori})

def struttura_farmaci(request):
    confezioni_con_unita = Prefetch(
        'confezioni',
        queryset=Confezione.objects.prefetch_related('unita_fisiche')
    )

    formati_con_confezioni = Prefetch(
        'formati',
        queryset=Formato.objects.prefetch_related(confezioni_con_unita)
    )

    farmaci = Farmaco.objects.prefetch_related(formati_con_confezioni)

    # Calcolo unità
    for farmaco in farmaci:
        for formato in farmaco.formati.all():
            for confezione in formato.confezioni.all():
                unita = confezione.unita_fisiche.all()
                confezione.numero_unita = len(unita)
                confezione.numero_esaurite = sum(u.esaurita for u in unita)
                confezione.unita_magazzino = UnitaFisica.objects.filter(
                    confezione=confezione,
                    esaurita=False,
                    consegna_reparto__isnull=True
                ).count()

    return render(request, 'farmaco/struttura_farmaci.html', {'farmaci': farmaci})


def lista_richieste_esplicite(request):
    richieste = RichiestaEsplicitaFarmaci.objects.select_related('medico', 'reparto').order_by('-data_ora')
    return render(request, 'richieste_esplicite/lista.html', {'richieste': richieste})

def dettaglio_richiesta_esplicita(request, pk):
    richiesta = get_object_or_404(RichiestaEsplicitaFarmaci.objects.select_related('medico', 'reparto').prefetch_related('di_confezioni__confezione__formato__farmaco', 'di_confezioni__confezione__formato'), pk=pk)
    return render(request, 'richieste_esplicite/dettaglio.html', {'richiesta': richiesta})

def richieste_non_soddisfatte(request):
    richieste_info = []

    tutte_richieste = RichiestaEsplicitaFarmaci.objects.prefetch_related('di_confezioni__confezione', 'medico', 'reparto')

    for richiesta in tutte_richieste:
        soddisfatta = True
        dettagli_confezioni = []
        for item in richiesta.di_confezioni.all():
            confezione = item.confezione
            quantita_richiesta = item.quantita

            unita_consegnate = UnitaFisica.objects.filter(
                confezione=confezione,
                consegna_reparto__richiesta_esplicita=richiesta
            ).count()

            quantita_rimanente = max(quantita_richiesta - unita_consegnate, 0)

            if quantita_rimanente > 0:
                soddisfatta = False

            dettagli_confezioni.append({
                'confezione': confezione,
                'richiesta': quantita_richiesta,
                'consegnate': unita_consegnate,
                'da_consegnare': quantita_rimanente,
            })

        if not soddisfatta:
            richieste_info.append({
                'richiesta': richiesta,
                'dettagli': dettagli_confezioni
            })

    return render(request, 'richieste_esplicite/richieste_non_soddisfatte.html', {'richieste_info': richieste_info})

def richieste_soddisfabili(request):
    richieste_info = []

    tutte_richieste = RichiestaEsplicitaFarmaci.objects.prefetch_related('di_confezioni__confezione', 'medico', 'reparto')

    for richiesta in tutte_richieste:
        soddisfabile = True
        dettagli_confezioni = []
        confezioni_soddifatte = 0
        for item in richiesta.di_confezioni.all():
            confezione = item.confezione
            quantita_richiesta = item.quantita

            unita_magazzino = UnitaFisica.objects.filter(
                confezione=confezione,
                esaurita=False,
                consegna_reparto__isnull=True
            ).count()

            unita_consegnate = UnitaFisica.objects.filter(
                confezione=confezione,
                consegna_reparto__richiesta_esplicita=richiesta
            ).count()

            quantita_rimanente = quantita_richiesta - unita_consegnate

            if quantita_rimanente == 0:
                confezioni_soddifatte += 1
            if unita_magazzino < quantita_rimanente:
                soddisfabile = False

            dettagli_confezioni.append({
                'confezione': confezione,
                'richiesta': quantita_richiesta,
                'consegnate': unita_consegnate,
                'da_consegnare': quantita_rimanente,
                'in_magazzino': unita_magazzino,
            })

        if soddisfabile and confezioni_soddifatte < len(richiesta.di_confezioni.all()):
            richieste_info.append({
                'richiesta': richiesta,
                'dettagli': dettagli_confezioni
            })

    return render(request, 'richieste_esplicite/richieste_soddisfabili.html', {'richieste_info': richieste_info})



def farmaci_per_reparto(request):
    reparti = Reparto.objects.all()
    reparti_farmaci = {}

    for reparto in reparti:
        unita = UnitaFisica.objects.filter(consegna_reparto__reparto=reparto).select_related(
            'confezione__formato__farmaco'
        )

        mappa = {}
        for u in unita:
            key = (u.confezione.formato.farmaco, u.confezione.formato, u.confezione)
            mappa.setdefault(key, []).append(u)

        farmaci_finali = {}
        for (farmaco, formato, confezione), unita_list in mappa.items():
            if farmaco not in farmaci_finali:
                farmaci_finali[farmaco] = {}

            if formato not in farmaci_finali[farmaco]:
                farmaci_finali[farmaco][formato] = []
            
            confezione.numero_esaurite = sum(u.esaurita for u in unita_list)
            confezione.numero_unita = len(unita_list) - confezione.numero_esaurite
            # confezione.unita_magazzino = 0

            farmaci_finali[farmaco][formato].append(confezione)

        elenco = []
        for farmaco, formati in farmaci_finali.items():
            elenco_formati = []
            for formato, confezioni in formati.items():
                elenco_formati.append({
                    'formato': formato,
                    'confezioni': confezioni
                })
            elenco.append({
                'farmaco': farmaco,
                'formati': elenco_formati
            })

        reparti_farmaci[reparto] = elenco

    return render(request, 'reparto/lista.html', {
        'reparti_farmaci': reparti_farmaci
    })
