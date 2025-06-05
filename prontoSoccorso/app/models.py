from django.db import models
import os
from datetime import datetime
from django.utils.text import slugify

class Paziente(models.Model):
    nome = models.CharField(max_length=50)
    cognome = models.CharField(max_length=50)
    codice_fiscale = models.CharField(max_length=16, unique=True)

    def __str__(self):
        return f"{self.nome} {self.cognome} - {self.codice_fiscale}"

class CartellaClinica(models.Model):
    paziente = models.OneToOneField(Paziente, on_delete=models.CASCADE, primary_key=True)
    data_apertura = models.DateField(auto_now_add=True)
    note = models.TextField(blank=True, null=True)

    def __str__(self):
        return f"Cartella Clinica di {self.paziente.nome} {self.paziente.cognome}"

class Specializzazione(models.Model):
    nome = models.CharField(max_length=100, unique=True)

    def __str__(self):
        return self.nome

class Reparto(models.Model):
    nome = models.CharField(max_length=100, unique=True)

    def __str__(self):
        return self.nome

class Medico(models.Model):
    nome = models.CharField(max_length=50)
    cognome = models.CharField(max_length=50)
    codice_fiscale = models.CharField(max_length=16, unique=True)
    specializzazioni = models.ManyToManyField(Specializzazione)

    def __str__(self):
        return f"{self.nome} {self.cognome} - {self.codice_fiscale}"

class Infermiere(models.Model):
    nome = models.CharField(max_length=50)
    cognome = models.CharField(max_length=50)
    codice_fiscale = models.CharField(max_length=16, unique=True)
    
    def __str__(self):
        return f"{self.nome} {self.cognome} - {self.codice_fiscale}"

class Visita(models.Model):
    cartella_clinica = models.ForeignKey(CartellaClinica, on_delete=models.CASCADE, related_name='visite')
    data_ingresso = models.DateTimeField()

    def __str__(self):
        return f"Visita del {self.data_ingresso.strftime('%Y-%m-%d %H:%M')}"

class Triage(models.Model):
    GRAVITA_CHOICES = [
        ('bianco', 'Bianco (non urgente)'),
        ('verde', 'Verde (poco urgente)'),
        ('giallo', 'Arancione (urgente)'),
        ('rosso', 'Rosso (emergenza)'),
    ]

    visita = models.OneToOneField(Visita, on_delete=models.CASCADE, related_name='triage')
    infermiere = models.ForeignKey(Infermiere, on_delete=models.CASCADE, related_name='triage_effettuati')
    data = models.DateTimeField()
    note = models.TextField(blank=True, null=True)
    gravita = models.CharField(max_length=10, choices=GRAVITA_CHOICES)

    def __str__(self):
        return f"Triage del {self.data.strftime('%Y-%m-%d')} - Gravità: {self.gravita}"

class Tecnico(models.Model):
    nome = models.CharField(max_length=50)
    cognome = models.CharField(max_length=50)
    codice_fiscale = models.CharField(max_length=16, unique=True)
    specializzazioni = models.ManyToManyField(Specializzazione)

    def __str__(self):
        return f"{self.nome} {self.cognome} - {self.codice_fiscale}"

def referto_upload_to(instance, filename):
    # Prendi la data di prescrizione, o oggi se non disponibile
    data = instance.data_prescrizione or datetime.now()
    
    # Formatta anno e mese per la cartella
    anno = data.strftime('%Y')
    mese = data.strftime('%m')
    
    # Pulisci il nome del file originale per evitare caratteri strani
    base_filename, file_extension = os.path.splitext(filename)
    base_filename = slugify(base_filename)
    
    # Costruisci il nuovo path: referti/anno/mese/nomefile-estensione
    new_filename = f"{base_filename}{file_extension}"
    return os.path.join('referti', anno, mese, new_filename)

class PrescrizioneEsame(models.Model):
    visita = models.ForeignKey(Visita, on_delete=models.CASCADE, related_name='prescrizioni')
    medico = models.ForeignKey(Medico, on_delete=models.CASCADE, related_name='prescrizioni')
    nome_esame = models.CharField(max_length=100)
    data_prescrizione = models.DateTimeField()
    data_esecuzione = models.DateTimeField(null=True, blank=True)
    referto = models.FileField(upload_to=referto_upload_to, null=True, blank=True)

    def __str__(self):
        return f"{self.nome_esame} - {self.visita} - {self.medico}"

class Diagnosi(models.Model):
    visita = models.OneToOneField(Visita, on_delete=models.CASCADE, related_name='diagnosi')
    medico = models.ForeignKey(Medico, on_delete=models.CASCADE, related_name='diagnosi_effettuate')
    data = models.DateTimeField()
    note = models.TextField()

    def __str__(self):
        return f"Diagnosi visita {self.visita.id} - medico {self.medico.nome} {self.medico.cognome}"

class Dimissione(models.Model):
    visita = models.OneToOneField(Visita, on_delete=models.CASCADE, related_name='dimissione')
    medico = models.ForeignKey(Medico, on_delete=models.CASCADE, related_name='dimissioni_effettuate')
    data = models.DateTimeField()
    note = models.TextField(blank=True, null=True)

    def __str__(self):
        return f"Dimissione visita {self.visita.id} - medico {self.medico.nome} {self.medico.cognome}"


class Farmaco(models.Model):
    nome = models.CharField(max_length=100)
    codice = models.CharField(max_length=50, unique=True)
    produttore = models.CharField(max_length=100)
    principio_attivo = models.CharField(max_length=100)

    def __str__(self):
        return f"{self.nome} ({self.principio_attivo})"


class Formato(models.Model):
    farmaco = models.ForeignKey(Farmaco, on_delete=models.CASCADE, related_name='formati')
    nome = models.CharField(max_length=100)  # es. "Compresse 500mg", "Sciroppo 100ml"

    def __str__(self):
        return f"{self.nome} - {self.farmaco.nome}"


class Confezione(models.Model):
    codice_aic = models.CharField(max_length=50, unique=True)
    formato = models.ForeignKey(Formato, on_delete=models.CASCADE, related_name='confezioni')
    numero_utilizzi = models.PositiveIntegerField()

    def __str__(self):
        return f"{self.codice_aic} - {self.formato.nome}"


class Magazziniere(models.Model):
    codice_fiscale = models.CharField(max_length=16, primary_key=True)
    nome = models.CharField(max_length=50)
    cognome = models.CharField(max_length=50)

    def __str__(self):
        return f"{self.nome} {self.cognome} - {self.codice_fiscale}"


class Ordine(models.Model):
    STATO_CHOICES = [
        ('aperto', 'Aperto'),
        ('chiuso', 'Chiuso'),
    ]

    data_ora_invio = models.DateTimeField()
    stato = models.CharField(max_length=10, choices=STATO_CHOICES, default='aperto')
    magazziniere = models.ForeignKey(Magazziniere, on_delete=models.CASCADE, related_name='ordini')

    def __str__(self):
        return f"Ordine {self.id} - {self.data_ora_invio.strftime('%Y-%m-%d %H:%M')} - {self.stato}"


class OrdineConfezione(models.Model):
    ordine = models.ForeignKey(Ordine, on_delete=models.CASCADE, related_name='confezioni_ordinate')
    confezione = models.ForeignKey('Confezione', on_delete=models.CASCADE, related_name='ordini')
    quantita = models.PositiveIntegerField()

    def __str__(self):
        return f"{self.quantita}x {self.confezione} per {self.ordine}"

class UnitaFisica(models.Model):
    confezione = models.ForeignKey('Confezione', on_delete=models.CASCADE, related_name='unita_fisiche')
    id_unita = models.CharField(max_length=20, unique=True)
    lotto = models.CharField(max_length=30)
    scadenza = models.DateField()
    quantita_utilizzata = models.PositiveIntegerField(default=0)
    esaurita = models.BooleanField(default=False)
    ordine = models.ForeignKey(Ordine, on_delete=models.CASCADE, related_name='unita_fisiche')
    consegna_reparto = models.ForeignKey(
        'ConsegnaReparto',
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='unita_fisiche_consegnate'
    )


    def __str__(self):
        return f"Unità {self.id_unita} - Lotto {self.lotto} - Scad. {self.scadenza}"


class ProceduraTerapeutica(models.Model):
    visita = models.ForeignKey(Visita, on_delete=models.CASCADE, related_name='procedure_terapeutiche')
    medico = models.ForeignKey(Medico, on_delete=models.CASCADE, related_name='medico_procedura')
    nome = models.CharField(max_length=200)
    data_ora_creazione = models.DateTimeField()

    def __str__(self):
        return f"{self.nome} - {self.visita}"


class Somministrazione(models.Model):
    procedura = models.ForeignKey(ProceduraTerapeutica, on_delete=models.CASCADE, related_name='somministrazioni')
    unita_fisica = models.ForeignKey(UnitaFisica, on_delete=models.CASCADE, related_name='somministrazioni')
    infermiere = models.ForeignKey(Infermiere, on_delete=models.SET_NULL, null=True, blank=True)
    data_ora = models.DateTimeField()

    def save(self, *args, **kwargs):
        if self.unita_fisica.esaurita:
            raise ValueError("Questa unità fisica è esaurita e non può essere utilizzata.")
        self.unita_fisica.quantita_utilizzata += 1

        # Marca come esaurita se è stato raggiunto il limite
        if self.unita_fisica.quantita_utilizzata >= self.unita_fisica.confezione.numero_utilizzi:
            self.unita_fisica.esaurita = True

        self.unita_fisica.save()
        super().save(*args, **kwargs)


    def __str__(self):
        return f"Somministrazione {self.unita_fisica.id_unita} - {self.procedura.nome}"


class RichiestaEsplicitaFarmaci(models.Model):
    medico = models.ForeignKey(Medico, on_delete=models.CASCADE, related_name='richieste_farmaci')
    reparto = models.ForeignKey(Reparto, null=True, on_delete=models.CASCADE, related_name='richieste_farmaci')
    data_ora = models.DateTimeField()


class DiConfezioni(models.Model):
    richiesta = models.ForeignKey(RichiestaEsplicitaFarmaci, on_delete=models.CASCADE, related_name='di_confezioni')
    confezione = models.ForeignKey(Confezione, on_delete=models.CASCADE, related_name='di_confezioni')
    quantita = models.PositiveIntegerField()

class Turno(models.Model):
    GIORNI_SETTIMANA = [
        ('Lun', 'Lunedì'),
        ('Mar', 'Martedì'),
        ('Mer', 'Mercoledì'),
        ('Gio', 'Giovedì'),
        ('Ven', 'Venerdì'),
        ('Sab', 'Sabato'),
        ('Dom', 'Domenica'),
    ]
    giorno = models.CharField(max_length=3, choices=GIORNI_SETTIMANA)
    ora_inizio = models.TimeField()
    ora_fine = models.TimeField()

    reparto = models.ForeignKey('Reparto', on_delete=models.CASCADE, related_name='turni')

    # Si puo' controllare solo lato applicativo che effettivamente solo uno del personale sia assegnato.
    medico = models.ForeignKey('Medico', on_delete=models.CASCADE, related_name='turni', null=True, blank=True)
    infermiere = models.ForeignKey('Infermiere', on_delete=models.CASCADE, related_name='turni', null=True, blank=True)
    tecnico = models.ForeignKey('Tecnico', on_delete=models.CASCADE, related_name='turni', null=True, blank=True)

    def __str__(self):
        assegnato_a = self.medico or self.infermiere or self.tecnico
        return f"{self.giorno} {self.ora_inizio} - {self.ora_fine} - {assegnato_a} - {self.reparto}"

class ConsegnaReparto(models.Model):
    magazziniere = models.ForeignKey(Magazziniere, on_delete=models.CASCADE, related_name='consegne')
    reparto = models.ForeignKey(Reparto, on_delete=models.CASCADE, related_name='consegne')
    data_ora = models.DateTimeField(auto_now_add=True)
    richiesta_esplicita = models.ForeignKey(
        RichiestaEsplicitaFarmaci,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='consegne'
    )

    def __str__(self):
        info_richiesta = f" (richiesta {self.richiesta_esplicita.id})" if self.richiesta_esplicita else ""
        return f"Consegna a {self.reparto} da {self.magazziniere}{info_richiesta} - {self.data_ora}"
