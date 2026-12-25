# language: fr

@Ingest
@DurationEndToEnd
Fonctionnalité: Type d'ontologie DURATION de bout en bout
  Cycle de vie complet des durées, sur les unités archivistiques (vocabulaire externe MyDuration) et sur les groupes
  d'objets (métadonnées techniques audio et vidéo du SEDA 2.4) : ontologie, versement, recherche, tri, facettes,
  export DIP, transfert et réingestion, mise à jour de masse, profil d'unité archivistique, collecte.

  Durées des unités du SIP :
  monSIP PT1H30M, dossier1 PT90M, dossier2 P1Y2M (non comparable), les deux fichiers .odt PT9M et PT10M.

  Contexte:
    Etant donné les tests effectués sur le tenant 0

  # A exécuter en premier : les autres scénarios utilisent le vocabulaire MyDuration
  Scénario: Import du vocabulaire externe de type DURATION
    Etant donné les tests effectués sur le tenant 1
    Et un fichier ontologie nommé data/ontology/vitam_ontology.json
    Quand j'importe l'ontologie
    Alors le statut final du journal des opérations est OK
    Etant donné un fichier ontologie nommé data/ontology/ok_ontology_voc_ext_all_types.json
    Quand j'importe l'ontologie
    Alors le statut final du journal des opérations est OK
    Quand je recherche le vocabulaire intitulé MyDuration
    Alors le type du vocabulaire est DURATION
    Et le type détaillé du vocabulaire est DURATION
    Quand je recherche le vocabulaire intitulé Duration
    Alors le type du vocabulaire est DURATION
    Et le type détaillé du vocabulaire est DURATION

  Scénario: Import de contrat de type contract Entree
    Etant donné un contract nommé data/contracts/referential_contracts_ok.json
    Alors j'importe ce contrat sans échec de type INGEST_CONTRACTS

  Scénario: Versement SEDA 2.4 avec des durées sur les unités archivistiques et les groupes d'objets
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Quand je télécharge son fichier ATR
    Alors l'état final du fichier ATR est OK
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_with_duration.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 5
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_object_group_durations.json
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1

  Scénario: Versement SEDA 2.4 avec une durée d'objet invalide - KO
    Etant donné un fichier SIP nommé data/SIP_KO/ZIP/KO_SIP_DURATION_INVALIDE_SEDA2.4.zip
    Quand je télécharge le SIP
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est KO
    Et le statut de l'événement CHECK_SEDA est KO
    Et l'outcome détail de l'événement CHECK_SEDA est CHECK_SEDA.NOT_XSD_VALID.KO

  Scénario: Recherche d'unités archivistiques par durée
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Et je nomme l'identifiant de l'opération IngestOperationId
    # PT1H30M et PT90M sont équivalents
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT5400S"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 2
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $in
    Et j'utilise dans la requête le paramètre VALUE avec la valeur [ "PT540S", "PT600S" ]
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 2
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gt
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT9M"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 3
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $lte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT10M"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 2
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $range
    Et j'utilise dans la requête le paramètre VALUE avec la valeur { "$gte": "PT5M", "$lt": "PT10M" }
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    # P1Y2M n'est pas comparable : ignorée par les comparaisons
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT0S"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 4

  Scénario: Tri des unités archivistiques par durée
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_order_by_duration.json
    Et j'utilise dans la requête le paramètre ORDER avec la valeur 1
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 5
    Et les metadonnées pour le résultat 0
      | Title | BAD0431E2C5E80E5BD42D547A3ED596444446.odt |
    Et les metadonnées pour le résultat 1
      | Title | BAD0431E2C5E80E5BD42D547zzzzzA3ED5966.odt |
    # Les durées non comparables sont classées en dernier, quel que soit l'ordre
    Et les metadonnées pour le résultat 4
      | Title | dossier2 |
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_order_by_duration.json
    Et j'utilise dans la requête le paramètre ORDER avec la valeur -1
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 5
    Et les metadonnées pour le résultat 2
      | Title | BAD0431E2C5E80E5BD42D547zzzzzA3ED5966.odt |
    Et les metadonnées pour le résultat 3
      | Title | BAD0431E2C5E80E5BD42D547A3ED596444446.odt |
    Et les metadonnées pour le résultat 4
      | Title | dossier2 |

  Scénario: Facettes sur les durées des unités archivistiques
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_facets_duration.json
    Et je recherche les unités archivistiques
    Alors le résultat pour la facet facet_duration contient 2 valeurs PT1H30M
    Et le résultat pour la facet facet_duration contient 1 valeurs PT9M
    Et le résultat pour la facet facet_duration contient 1 valeurs PT10M
    Et le résultat pour la facet facet_duration ne contient pas la valeur PT90M
    Et le résultat pour la facet facet_duration ne contient pas la valeur P1Y2M
    Et le résultat pour la facet facet_ranges contient 2 valeurs less_than_1_hour
    Et le résultat pour la facet facet_ranges contient 2 valeurs 1_hour_or_more

  Scénario: Requêtes non supportées sur une durée - KO
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $match
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Alors le statut de select résultat est Bad Request
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $regex
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT.*"
    Alors le statut de select résultat est Bad Request
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $wildcard
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT*"
    Alors le statut de select résultat est Bad Request
    # Valeurs non comparables
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gt
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "90 minutes"
    Alors le statut de select résultat est Bad Request
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "P1M"
    Alors le statut de select résultat est Bad Request
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_date_range_duration_ko.json
    Alors le statut de select résultat est Bad Request

  Scénario: Export DIP SEDA 2.4 avec conservation des durées d'origine
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport": {
    "DataObjectVersions": [
      "BinaryMaster"
    ]
  },
  "exportType": "MinimalArchiveDeliveryRequestReply",
  "exportWithLogBookLFC": false,
  "dslRequest": {
    "$roots": [],
    "$query": [
      {
        "$in": {
          "#operations": [
            "Named-Operation-Id<IngestOperationId>"
          ]
        }
      }
    ],
    "$filter": {},
    "$projection": {}
  },
  "sedaVersion": "2.4"
}
"""
    Quand j'exporte le DIP
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le dip utilise la version SEDA "2.4"
    Alors le SIP et le DIP sont semblables

  Scénario: Transfert SEDA 2.4, réingestion puis acquittement
    Etant donné un fichier SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Quand je télécharge le SIP
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport": {
    "dataObjectVersions": [
      "BinaryMaster",
      "Dissemination",
      "Thumbnail",
      "PhysicalMaster"
    ]
  },
  "transferWithLogBookLFC": false,
  "transferRequestParameters": {
    "archivalAgreement": "ArchivalAgreement0",
    "originatingAgencyIdentifier": "FRAN_NP_009913",
    "archivalAgencyIdentifier": "Identifier4",
    "transferringAgency": "Identifier5",
    "comment": "Transfert SEDA 2.4 avec des durées"
  },
  "dslRequest": {
    "$roots": [],
    "$query": [
      {
        "$in": {
          "#operations": [
            "Named-Operation-Id<IngestOperationId>"
          ]
        }
      }
    ],
    "$filter": {},
    "$projection": {}
  },
  "sedaVersion": "2.4"
}
"""
    Quand je lance un transfert
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le sip du transfert
    Et j'upload le sip du transfert
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand je télécharge son fichier ATR
    Alors l'état final du fichier ATR est OK
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_with_duration.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 5
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 2
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT0S"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 4
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_object_group_durations.json
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand je receptionne l'ATR du versement d'un transfert
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK

  Scénario: Mise à jour de masse d'une durée
    Etant donné un fichier SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Quand je télécharge le SIP
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT2H"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 0
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/update_duration.json
    Et je lance la mise à jour de masse des units
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT2H"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    # Une durée en texte libre est acceptée, mais n'est plus comparable
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/update_duration_free_text.json
    Et je lance la mise à jour de masse des units
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT0S"
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 3
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_with_duration.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 5
    # Suppression de la durée
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/unset_duration.json
    Et je lance la mise à jour de masse des units
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_with_duration.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 4

  # Le format duration-vitam est porté par ReadingDuration, champ interne : un profil utilisant MyDuration empêcherait
  # les autres tests de supprimer ce vocabulaire de l'ontologie
  Scénario: Contrôle d'une durée par un profil d'unité archivistique (format duration-vitam)
    Etant donné un document type nommé data/archiveUnitProfiles/aup_ok_duration.json
    # Le document type peut déjà exister si la suite a déjà été exécutée
    Et je fais un import du document type
    Etant donné un fichier SIP nommé data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Quand je télécharge le SIP
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/update_reading_duration_ok.json
    Et je lance la mise à jour de masse des units
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/add_aup_duration.json
    Et je lance la mise à jour de masse des règles de gestion
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_reading_duration.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    # Durée non comparable refusée par le profil : l'unité n'est pas modifiée
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/update_reading_duration_ko.json
    Et je lance la mise à jour de masse des units
    Alors le statut final du journal des opérations est WARNING
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_units_reading_duration.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1

  @Collect
  Scénario: Import dans collect, recherche par durée, génération du SIP puis versement
    Etant donné Le module de collect est deployé
    Et que j'utilise le fichier json suivant data/queries/collect/create_project.json
    Et j'initialise le project
    Et que le projet est créé en succès
    Quand j'initialise une transaction
    Et que j'importe le sip suivant data/SIP_OK/ZIP/OK_SIP_DURATION_SEDA2.4.zip
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_transaction_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT5400S"
    Et je recherche les unités archivistiques de la transaction
    Alors le nombre de résultat est 2
    Quand j'utilise le fichier de requête suivant data/queries/duration/select_transaction_units_by_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT0S"
    Et je recherche les unités archivistiques de la transaction
    Alors le nombre de résultat est 4
    Quand je valide la transaction sans erreur
    Alors je constate que la transaction passe au statut VALIDATED
    Quand je télécharge le SIP de la transaction
    Alors le manifest généré de la transaction contient les valeurs <Duration>PT90M</Duration>, <Duration>PT1H30M</Duration>, <Duration>PT45M</Duration>
    Et le manifest généré de la transaction contient les valeurs MyDuration>PT1H30M<, MyDuration>PT90M<, MyDuration>PT9M<, MyDuration>PT10M<, MyDuration>P1Y2M<
    Quand j'envoie le SIP et je constate son statut SENT
    Alors je constate que la transaction passe au statut ACK_OK
