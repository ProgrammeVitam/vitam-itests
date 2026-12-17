# language: fr

@Dip
Fonctionnalité: Export DIP

  Contexte: Avant de lancer cette suite de tests, je présuppose qu'un contrat d'accès est chargé.
    Etant donné les tests effectués sur le tenant 0

  @Light
  Scénario: Test export dip unit with default Seda version then OK
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/NEW_3_UNITS_2_GOTS.zip
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    { "$eq": { "#opi": "Operation-Id" } }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Quand j'exporte le dip
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le dip contient 3 unités archivistiques
    Alors le dip contient 2 groupes d'objets
    Alors le dip contient 2 objets dont 2 sont binaires
    Alors le dip utilise la version SEDA "2.4"

  Scénario: Test export dip unit with specific Seda version then OK
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/NEW_3_UNITS_2_GOTS.zip
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    { "$eq": { "#opi": "Operation-Id" } }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Quand j'exporte le dip avec la version SEDA "2.1"
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le dip contient 3 unités archivistiques
    Alors le dip contient 2 groupes d'objets
    Alors le dip contient 2 objets dont 2 sont binaires
    Alors le dip utilise la version SEDA "2.1"

  Scénario: Test export dip en SEDA 2.4 d'unités archivistiques versées en SEDA 2.4 then OK
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    { "$eq": { "#opi": "Operation-Id" } }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Quand j'exporte le dip avec la version SEDA "2.4"
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le dip utilise la version SEDA "2.4"

  @Light
  Scénario: Test export dip with no unit then KO
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/NEW_3_UNITS_2_GOTS.zip
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    { "$eq": { "#opi": "anything" } }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Quand j'exporte le dip
    Alors le statut final du journal des opérations est KO


  Scénario: Test export dip avec un seuil de requête < taille du sip
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_Mercier.zip
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport" : {
    "DataObjectVersions" : [ "BinaryMaster" ]
  },
  "exportType" : "MinimalArchiveDeliveryRequestReply",
  "exportWithLogBookLFC" : true,
  "dslRequest" : {
    "$roots" : [ ],
    "$query" : [ {
      "$in" : {
        "#operations" : [ "Operation-Id" ]
      }
    } ],
    "$filter" : { },
    "$projection" : { },
    "$facets" : [ ]
  },
  "maxSizeThreshold": 1000
}
"""
    Quand j'exporte le DIP
    Alors le statut final du journal des opérations est KO

  Scénario: Test export dip SEDA 2.3 OK
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.3.zip
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport" : {
    "DataObjectVersions" : [ "BinaryMaster" ]
  },
  "exportType" : "MinimalArchiveDeliveryRequestReply",
  "exportWithLogBookLFC" : false,
  "dslRequest" : {
    "$roots" : [ ],
    "$query" : [ {
      "$in" : {
        "#operations" : [ "Operation-Id" ]
      }
    } ],
    "$filter" : { },
    "$projection" : { },
    "$facets" : [ ]
  }
}
"""
    Quand j'exporte le DIP
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le SIP et le DIP sont semblables

  Scénario: Test export dip SEDA 2.4 OK avec les nouvelles métadonnées SEDA 2.4
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport" : {
    "DataObjectVersions" : [ "BinaryMaster" ]
  },
  "exportType" : "MinimalArchiveDeliveryRequestReply",
  "exportWithLogBookLFC" : false,
  "dslRequest" : {
    "$roots" : [ ],
    "$query" : [ {
      "$in" : {
        "#operations" : [ "Operation-Id" ]
      }
    } ],
    "$filter" : { },
    "$projection" : { },
    "$facets" : [ ]
  },
  "sedaVersion": "2.4"
}
"""
    Quand j'exporte le DIP
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le dip utilise la version SEDA "2.4"
    Alors le SIP et le DIP sont semblables

  Scénario: Test export dip SEDA 2.3 OK avec les nouvelles métadonnées SEDA 2.4 (rétrocompatibilité)
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport" : {
    "DataObjectVersions" : [ "BinaryMaster" ]
  },
  "exportType" : "MinimalArchiveDeliveryRequestReply",
  "exportWithLogBookLFC" : false,
  "dslRequest" : {
    "$roots" : [ ],
    "$query" : [ {
      "$in" : {
        "#operations" : [ "Operation-Id" ]
      }
    } ],
    "$filter" : { },
    "$projection" : { },
    "$facets" : [ ]
  },
  "sedaVersion": "2.3"
}
"""
    Quand j'exporte le DIP
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le dip utilise la version SEDA "2.3"


  Scénario: Test export dip SEDA 2.2 KO
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.2.zip
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport" : {
    "DataObjectVersions" : [ "BinaryMaster" ]
  },
  "exportType" : "MinimalArchiveDeliveryRequestReply",
  "exportWithLogBookLFC" : false,
  "dslRequest" : {
    "$roots" : [ ],
    "$query" : [ {
      "$in" : {
        "#operations" : [ "Operation-Id" ]
      }
    } ],
    "$filter" : { },
    "$projection" : { },
    "$facets" : [ ]
  },
  "sedaVersion": "2.1"
}
"""
    Quand j'exporte le DIP
    Alors le statut final du journal des opérations est KO



  Scénario: Test export dip avec des métadonnées étendues
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/1_UNIT_1_GOT_WITH_RULES.zip
    Quand j'utilise la requête suivante
"""
{
  "dataObjectVersionToExport" : {
    "DataObjectVersions" : [ "BinaryMaster" ]
  },
  "exportType" : "MinimalArchiveDeliveryRequestReply",
  "exportWithLogBookLFC" : false,
  "dslRequest" : {
    "$roots" : [ ],
    "$query" : [ {
      "$in" : {
        "#operations" : [ "Operation-Id" ]
      }
    } ],
    "$filter" : { },
    "$projection" : { },
    "$facets" : [ ]
  }
}
"""
    Quand j'exporte le DIP
    Alors le statut final du journal des opérations est OK
    Quand je télécharge le dip
    Alors le SIP et le DIP sont semblables

