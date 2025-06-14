"""prontoSoccorso URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/3.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path
from app import views
from django.conf.urls.static import static
from django.conf import settings

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', views.home, name='home'),
    path('pazienti/', views.lista_pazienti, name='lista_pazienti'),
    path('pazienti/<int:paziente_id>/', views.dettaglio_cartella, name='dettaglio_cartella'),
    path('medici/', views.lista_medici, name='lista_medici'),
    path('tecnici/', views.lista_tecnici, name='lista_tecnici'),
    path('infermieri/', views.lista_infermieri, name='lista_infermieri'),
    path('medici/<int:medico_id>/turni/', views.turni_medico, name='turni_medico'),
    path('infermieri/<int:infermiere_id>/turni/', views.turni_infermiere, name='turni_infermiere'),
    path('tecnici/<int:tecnico_id>/turni/', views.turni_tecnico, name='turni_tecnico'),
    path('pazienti-in-pronto-soccorso/', views.pazienti_per_gravita, name='pazienti_per_gravita'),
    path('farmaci/struttura/', views.struttura_farmaci, name='struttura_farmaci'),
    path('richieste-esplicite/', views.lista_richieste_esplicite, name='lista_richieste_esplicite'),
    path('richiesta-esplicita/<int:pk>/', views.dettaglio_richiesta_esplicita, name='dettaglio_richiesta_esplicita'),
    path('richieste/non_soddisfatte/', views.richieste_non_soddisfatte, name='richieste_non_soddisfatte'),
    path('richieste/soddisfabili/', views.richieste_soddisfabili, name='richieste_soddisfabili'),
    path('reparti/', views.farmaci_per_reparto, name='lista_reparti'),
]

# Questo non si dovrebbe fare e puo risultare lento, ci vorrebbe un web server dedicato
urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)