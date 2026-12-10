![Bash](https://img.shields.io/badge/Bash-5.x-4EAA25?logo=gnubash&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.10-3776AB?logo=python&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-Monitoring%20%26%20Logs-FCC624?logo=linux&logoColor=black)
![DevOps](https://img.shields.io/badge/TP-DevOps%20Automation-0A66C2?logo=githubactions&logoColor=white)

# TP - Bilan DevOps

Mise en place de script d'automatisation pour la sauvegarde, monitoring et la rotation des logs avec différents languages.

<p align="center">
  <img width="600" height="320" alt="devops_logo" src="https://github.com/user-attachments/assets/debe2506-2dbe-4dc4-b8c1-7c5ae7b938cf" />
</p>

## Contexte & Objectifs

Dans le cadre de l'optimisation d'un parc de serveurs Linux en production, ce projet vise à automatiser les tâches d'administration courantes :

* **Automatisation :** Réalisation de sauvegardes, surveillance système et nettoyage des journaux.

* **Choix technologiques :** Utilisation de **Bash** pour les tâches système immédiates et de **Python** pour les traitements plus complexes.

* **Bonnes pratiques DevOps :** Scripts sécurisés, commentés, avec gestion d'erreurs, journalisation et versionnement sous **Git**.

## Scripts développés

| Script | Langage | Description |
| :--- | :--- | :--- |
| `monitoring_disque.sh` | Bash | Surveille l'espace disque, alerte au-delà d'un seuil critique (ex: 80%) et journalise les alertes. |

| `backup.py` | Python | Sauvegarde un dossier cible avec horodatage, gestion d'erreurs et notification par email (simulée). |

| `log_rotate.sh` | Bash | Effectue la rotation des logs et purge les fichiers selon l'ancienneté (X jours) ou la taille max. |
| *(Option)* `audit_utilisateur.sh`| Bash | Audit des connexions actives (alertes `root` hors horaires) |


## Structure du dépôt

```text
.
├── scripts/
│   ├── bash/
│   │   ├── monitoring_disque/
│   │   │   ├── monitoring_disque.md
│   │   │   └── monitoring_disque.sh
│   │   ├── audit_utilisateur/
│   │   │   ├── audit_utilisateur.md
│   │   │   └── audit_utilisateur.sh
│   │   └── log_rotate/
│   │       ├── log_rotate.md
│   │       └── log_rotate.sh
│   └── python/
│       └── backup/
│           ├── backup.md
│           └── backup.py
└── README.md
