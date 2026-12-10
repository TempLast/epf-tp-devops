## Script BASH - Gestion Log
> **log_rotate.sh** permet de trier les logs d'un dossier donné, supprime les logs vieux de plus de X jours ou au-delà d'une certaine taille.
# Script log_rotate.sh

## Description

Le script `log_rotate.sh` permet d'automatiser la gestion des fichiers journaux (logs) sur un serveur Linux.

Il réalise deux opérations :
- Rotation des fichiers logs dépassant une taille maximale, en les renommant avec un horodatage.
- Suppression des fichiers logs datant de plus d'un nombre de jours défini.

Les opérations sont enregistrées dans un fichier de suivi.

## Utilisation

```bash
./scripts/log_rotate.sh -d DOSSIER [-j JOURS] [-s TAILLE] [-l FICHIER_LOG]
```

## Paramètres

| Paramètre | Description | Valeur par défaut |
|---|---|---|
| `-d` | Dossier contenant les logs | Obligatoire |
| `-j` | Nombre de jours avant suppression | 7 jours |
| `-s` | Taille maximale d'un fichier | 10M |
| `-l` | Fichier de suivi des opérations | ./log_rotate.log |
| `-h` | Affiche l'aide | - |

Les tailles acceptées sont exprimées en octets, K, M ou G.

## Exemples d'utilisation

Rotation des logs avec les paramètres par défaut :

```bash
./scripts/log_rotate.sh -d ./logs
```

Suppression des logs de plus de 3 jours :

```bash
./scripts/log_rotate.sh -d ./logs -j 3
```

Rotation avec une taille maximale de 50 Mo :

```bash
./scripts/log_rotate.sh -d ./logs -s 50M
```

Utilisation complète :

```bash
./scripts/log_rotate.sh -d ./logs -j 7 -s 10M -l ./rotation.log
```

## Scénarios de test

1. Créer un dossier contenant plusieurs fichiers `.log`.
2. Créer un fichier dépassant la taille maximale définie.
3. Vérifier que le fichier est renommé avec un horodatage.
4. Créer un fichier dont la date de modification dépasse la durée autorisée.
5. Vérifier que le fichier ancien est supprimé.
6. Consulter le fichier de suivi pour vérifier les opérations effectuées.

## Gestion des erreurs

Le script vérifie :
- L'existence du dossier à traiter.
- La validité des paramètres.
- Le format de la taille maximale.
- Les permissions d'écriture du fichier de suivi.
- Les erreurs lors de la rotation et de la suppression des fichiers.
