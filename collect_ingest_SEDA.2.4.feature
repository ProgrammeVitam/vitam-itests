# language: fr

@Collect
@CollectIngest
Fonctionnalité: Opérations de collecte de données pour construire un SIP consommable par VITAM

  Contexte: Projet existant dans collect
    Étant donné Le module de collect est deployé
    Et les tests effectués sur le tenant 0
    Et un contract nommé data/contracts/referential_contracts_ok.json
    Et que j'importe ce contrat sans échec de type INGEST_CONTRACTS
    Et que j'utilise le fichier json suivant data/queries/collect/create_project.json
    Et j'initialise le project
    Et que le projet est créé en succès

  Scénario: Import dans collect d'un SIP en SEDA 2.4
    Quand j'initialise une transaction
    Et que j'importe le sip suivant data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_fields_any_operation.json
    Et je recherche les unités archivistiques de la transaction
    Alors le nombre de résultat est 1
    Alors tous les résultats contiennent la propriété "#sedaVersion" dont la valeur est "2.4"
    Quand j'utilise le fichier de requête suivant data/queries/select_logbook_operation_by_id.json
    Et je recherche les journaux d'opération
    Alors les metadonnées sont
      | evDetData        |     "{\n  \"EvDetailReq\" : \"SIP SEDA 2.4\",\n  \"EvDateTimeReq\" : \"2026-11-05T14:52:27\",\n  \"ArchivalAgreement\" : \"ArchivalAgreement0\",\n  \"ServiceLevel\" : null,\n  \"AcquisitionInformation\" : \"AcquisitionInformation0\",\n  \"LegalStatus\" : \"Private Archive\"\n}" |

  Scénario: Import dans collect d'un SIP en SEDA 2.4, génération du SIP SEDA 2.4 puis versement
    Quand j'initialise une transaction
    Et que j'importe le sip suivant data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Quand je valide la transaction sans erreur
    Alors je constate que la transaction passe au statut VALIDATED
    Quand je télécharge le SIP de la transaction
    Alors le manifest généré de la transaction contient la valeur fr:gouv:culture:archivesdefrance:seda:v2.4
    Et le manifest généré de la transaction contient les valeurs <CreditLine>© Programme Vitam 2026</CreditLine>, <ReadingDuration>1 heure 30 minutes</ReadingDuration>, <SegmentsTitle>Chapitrage FR</SegmentsTitle>, <SegmentsTitle>Chapters EN</SegmentsTitle>, <StartTime>00:02:30.500</StartTime>, <ReadingDuration>2 minutes 30</ReadingDuration>, <VideoMetadata>, <Duration>PT1H30M</Duration>, <Duration>PT45M</Duration>
    Quand j'envoie le SIP et je constate son statut SENT
    Alors je constate que la transaction passe au statut ACK_OK
