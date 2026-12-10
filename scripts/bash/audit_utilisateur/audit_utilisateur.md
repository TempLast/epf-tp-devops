## Script BASH - Audit Utilisateur
> **audit_utilisateur.sh** permet de d'afficher une liste des connexions actives, alertes sur connexions root hors plage horaire.

### Exemple d'exécution

**1. En ligne de commande (Bash) :**

```bash
chmod +x audit_utilisateur.sh
sudo ./audit_utilisateur.sh
```

**2. Avec une plage horaire personnalisée (exemple: de 9h à 18h) :**

```bash
sudo ./audit_utilisateur.sh 9 18
```

## Exemple de sortie attendue

```text
-- Audit du 2026-12-10_21-15-00 --
utilisateur1 pts/0        2026-12-10 14:20 (192.168.1.15)
root         pts/1        2026-12-10 21:14 (192.168.1.20)
[ALERTE] Connexion root hors plage horaire (21h)
```

## Vérification des logs

```bash
cat /var/log/audit_utilisateur.log
```