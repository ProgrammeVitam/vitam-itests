# language: fr

@Ingest
@Seda24EndToEnd
Fonctionnalité: SEDA 2.4 de bout en bout
  Cycle de vie complet des nouvelles métadonnées SEDA 2.4 (CreditLine, ReadingDuration, Segments,
  métadonnées techniques audio / vidéo, OtherMetadata des objets physiques) :
  versement, recherche, transfert de toutes les versions d'objets puis réingestion, rétrocompatibilité
  SEDA 2.3, mise à jour de masse.
  Chaque scénario part d'un versement dédié pour ne pas modifier le jeu de test partagé.

  Contexte:
    Etant donné les tests effectués sur le tenant 0

  Scénario: Import de contrat de type contract Entree
    Etant donné un contract nommé data/contracts/referential_contracts_ok.json
    Alors j'importe ce contrat sans échec de type INGEST_CONTRACTS

  Scénario: Versement SEDA 2.4, transfert SEDA 2.4 de toutes les versions d'objets, réingestion puis acquittement
    Etant donné un fichier SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand je télécharge le SIP
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_fields.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_object_group_fields.json
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport": {
    "dataObjectVersions": [ "BinaryMaster", "Dissemination", "Thumbnail", "PhysicalMaster" ]
  },
  "transferWithLogBookLFC": false,
  "transferRequestParameters": {
    "archivalAgreement": "ArchivalAgreement0",
    "originatingAgencyIdentifier": "FRAN_NP_009913",
    "archivalAgencyIdentifier": "Identifier4",
    "transferringAgency": "Identifier5",
    "comment": "Transfert SEDA 2.4 de bout en bout"
  },
  "dslRequest": {
    "$roots": [],
    "$query": [
      { "$in": { "#operations": [ "Operation-Id" ] } }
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
    Quand je télécharge son fichier ATR
    Alors l'état final du fichier ATR est OK
    Et le fichier ATR contient la valeur fr:gouv:culture:archivesdefrance:seda:v2.4
    # Toutes les métadonnées SEDA 2.4 survivent au transfert : unités et groupes d'objets
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_fields.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    Alors tous les résultats contiennent la propriété "#sedaVersion" dont la valeur est "2.4"
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_object_group_fields.json
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand je receptionne l'ATR du versement d'un transfert
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK

  Scénario: Versement SEDA 2.4, transfert en SEDA 2.3 (rétrocompatibilité) puis réingestion
    Etant donné un fichier SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand je télécharge le SIP
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport": {
    "dataObjectVersions": [ "BinaryMaster", "Dissemination", "Thumbnail", "PhysicalMaster" ]
  },
  "transferWithLogBookLFC": false,
  "transferRequestParameters": {
    "archivalAgreement": "ArchivalAgreement0",
    "originatingAgencyIdentifier": "FRAN_NP_009913",
    "archivalAgencyIdentifier": "Identifier4",
    "transferringAgency": "Identifier5",
    "comment": "Transfert SEDA 2.3 de métadonnées SEDA 2.4"
  },
  "dslRequest": {
    "$roots": [],
    "$query": [
      { "$in": { "#operations": [ "Operation-Id" ] } }
    ],
    "$filter": {},
    "$projection": {}
  },
  "sedaVersion": "2.3"
}
"""
    Quand je lance un transfert
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le sip du transfert
    Et j'upload le sip du transfert
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Quand je télécharge son fichier ATR
    Alors l'état final du fichier ATR est OK
    Et le fichier ATR contient la valeur fr:gouv:culture:archivesdefrance:seda:v2.3
    # Les balises SEDA 2.4, exportées en extension du SEDA 2.3, sont réindexées à la réingestion
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_new_fields.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_object_group_fields.json
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1

  Scénario: Versement SEDA 2.4 puis mise à jour de masse des métadonnées SEDA 2.4
    Etant donné un fichier SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand je télécharge le SIP
    Et je recherche le journal des opérations
    Alors le statut final du journal des opérations est OK
    Et je nomme l'identifiant de l'opération IngestOperationId
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/update_seda2.4_fields.json
    Et je lance la mise à jour de masse des units
    Alors le statut final du journal des opérations est OK
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_updated_fields.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
    # Un SegmentTitle vide est refusé par le schéma (NonEmptyTokenType)
    Quand j'utilise le fichier de requête suivant data/queries/mass-update/update_seda2.4_empty_segment_title_ko.json
    Et je lance la mise à jour de masse des units
    Alors le statut final du journal des opérations est WARNING
    Quand j'utilise le fichier de requête suivant data/queries/select_seda2.4_updated_fields.json
    Et je recherche les unités archivistiques
    Alors le nombre de résultat est 1
