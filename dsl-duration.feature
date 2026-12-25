# language: fr

@Dsl
@DslDuration
Fonctionnalité: DSL test des champs de type DURATION
  Les durées (xsd:duration) des métadonnées techniques audio et vidéo sont comparées selon leur valeur, et non
  selon leur texte : PT90M et PT1H30M sont équivalents.

  Contexte: Avant de lancer cette suite de test, je présuppose que les règles de gestions et de formats sont chargés et je charge un contrat d'accès
    Etant donné les tests effectués sur le tenant 0
    Et un contract nommé data/contracts/contract_acces_TNR.json
    Et j'importe ce contrat sans échec de type ACCESS_CONTRACTS
    Et un contract nommé data/contracts/referential_contracts_ok.json
    Et j'importe ce contrat sans échec de type INGEST_CONTRACTS

  Scénario: Recherche par égalité sur une durée (durée vidéo du SIP : PT1H30M)
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT1H30M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    # Écritures équivalentes
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT5400S"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $eq
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT1H31M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $ne
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $ne
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT45M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $in
    Et j'utilise dans la requête le paramètre VALUE avec la valeur [ "PT10M", "PT90M" ]
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $nin
    Et j'utilise dans la requête le paramètre VALUE avec la valeur [ "PT10M", "PT90M" ]
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0

  Scénario: Recherche par comparaison sur une durée (durée vidéo du SIP : PT1H30M)
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    # Une comparaison de textes donnerait le résultat inverse
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gt
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT9M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gt
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $gte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $lt
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "P1D"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $lt
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $lte
    Et j'utilise dans la requête le paramètre VALUE avec la valeur "PT90M"
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $range
    Et j'utilise dans la requête le paramètre VALUE avec la valeur { "$gte": "PT80M", "$lt": "PT2H" }
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    Quand j'utilise le fichier de requête suivant data/queries/select_object_group_by_video_duration.json
    Et j'utilise dans la requête le paramètre OPERATOR avec la valeur $range
    Et j'utilise dans la requête le paramètre VALUE avec la valeur { "$gte": "PT2H", "$lt": "P1D" }
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0

  Scénario: Facettes sur des durées
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FULL_SEDA2.4.zip
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    {
      "$in": {
        "#operations": [
          "Operation-Id"
        ]
      }
    }
  ],
  "$filter": {},
  "$projection": {},
  "$facets": [
    {
      "$name": "facet_audio",
      "$terms": {
        "$field": "#qualifiers.versions.Metadata.Audio.AudioMetadata.ContainerInfo.Duration",
        "$subobject": "#qualifiers.versions",
        "$size": 10,
        "$order": "ASC"
      }
    },
    {
      "$name": "facet_video",
      "$terms": {
        "$field": "#qualifiers.versions.Metadata.Video.VideoMetadata.ContainerInfo.Duration",
        "$subobject": "#qualifiers.versions",
        "$size": 10,
        "$order": "ASC"
      }
    },
    {
      "$name": "facet_ranges",
      "$filters": {
        "$query_filters": [
          {
            "$name": "less_than_1_hour",
            "$query": {
              "$subobject": {
                "#qualifiers.versions": {
                  "$lt": {
                    "#qualifiers.versions.Metadata.Video.VideoMetadata.ContainerInfo.Duration": "PT60M"
                  }
                }
              }
            }
          },
          {
            "$name": "1_hour_or_more",
            "$query": {
              "$subobject": {
                "#qualifiers.versions": {
                  "$gte": {
                    "#qualifiers.versions.Metadata.Video.VideoMetadata.ContainerInfo.Duration": "PT60M"
                  }
                }
              }
            }
          }
        ]
      }
    }
  ]
}
"""
    Et je recherche les groupes d'objets
    Alors le résultat pour la facet facet_audio contient 1 valeurs PT45M
    Et le résultat pour la facet facet_video contient 1 valeurs PT1H30M
    Et le résultat pour la facet facet_ranges contient 0 valeurs less_than_1_hour
    Et le résultat pour la facet facet_ranges contient 1 valeurs 1_hour_or_more

  Scénario: Versement SEDA 2.3 avec une durée en texte libre, transfert puis réingestion
    Etant donné les données du jeu de test du SIP nommé data/SIP_OK/ZIP/OK_SIP_FREE_DURATION_SEDA2.3.zip
    # Une durée en texte libre (10 minutes) est conservée et trouvée par $exists
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    {
      "$and": [
        {
          "$in": {
            "#operations": [
              "Operation-Id"
            ]
          }
        },
        {
          "$subobject": {
            "#qualifiers.versions": {
              "$exists": "#qualifiers.versions.Metadata.Audio.AudioMetadata.ContainerInfo.Duration"
            }
          }
        }
      ]
    }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    # mais elle est ignorée par les comparaisons
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    {
      "$and": [
        {
          "$in": {
            "#operations": [
              "Operation-Id"
            ]
          }
        },
        {
          "$subobject": {
            "#qualifiers.versions": {
              "$gte": {
                "#qualifiers.versions.Metadata.Audio.AudioMetadata.ContainerInfo.Duration": "PT0S"
              }
            }
          }
        }
      ]
    }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0
    # Une durée valide (PT10M) du même objet reste comparable
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    {
      "$and": [
        {
          "$in": {
            "#operations": [
              "Operation-Id"
            ]
          }
        },
        {
          "$subobject": {
            "#qualifiers.versions": {
              "$eq": {
                "#qualifiers.versions.Metadata.Audio.AudioMetadata.AudioStream.Duration": "PT600S"
              }
            }
          }
        }
      ]
    }
  ],
  "$filter": {},
  "$projection": {}
}
"""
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
    "comment": "Transfert SEDA 2.3 avec une durée en texte libre"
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
    # Une durée en texte libre (10 minutes) est conservée et trouvée par $exists
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    {
      "$and": [
        {
          "$in": {
            "#operations": [
              "Operation-Id"
            ]
          }
        },
        {
          "$subobject": {
            "#qualifiers.versions": {
              "$exists": "#qualifiers.versions.Metadata.Audio.AudioMetadata.ContainerInfo.Duration"
            }
          }
        }
      ]
    }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
    # mais elle est ignorée par les comparaisons
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    {
      "$and": [
        {
          "$in": {
            "#operations": [
              "Operation-Id"
            ]
          }
        },
        {
          "$subobject": {
            "#qualifiers.versions": {
              "$gte": {
                "#qualifiers.versions.Metadata.Audio.AudioMetadata.ContainerInfo.Duration": "PT0S"
              }
            }
          }
        }
      ]
    }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 0
    # Une durée valide (PT10M) du même objet reste comparable
    Quand j'utilise la requête suivante
"""
{
  "$roots": [],
  "$query": [
    {
      "$and": [
        {
          "$in": {
            "#operations": [
              "Operation-Id"
            ]
          }
        },
        {
          "$subobject": {
            "#qualifiers.versions": {
              "$eq": {
                "#qualifiers.versions.Metadata.Audio.AudioMetadata.AudioStream.Duration": "PT600S"
              }
            }
          }
        }
      ]
    }
  ],
  "$filter": {},
  "$projection": {}
}
"""
    Et je recherche les groupes d'objets
    Alors le nombre de résultat est 1
