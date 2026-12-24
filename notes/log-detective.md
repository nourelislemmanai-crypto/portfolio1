# Log Detective – Analyse des logs

## 1. Nombre total de requêtes

```bash
wc -l < samples/access.log
```
Résultat : **240 requêtes**

## 2. Nombre d'erreurs 404

```bash
grep -c ' 404 ' samples/access.log
```
Résultat : **68 erreurs 404**

## 3. Les 3 pages les plus visitées

```bash
awk '{print $7}' samples/access.log | sort | uniq -c | sort -rn | head -3
```

Résultat :
- `/` : 74 requêtes
- `/style.css` : 37 requêtes
- `/projects` : 20 requêtes

Remarque : `/health.json` a aussi 20 requêtes.

## 4. L'adresse IP la plus active

```bash
awk '{print $1}' samples/access.log | sort | uniq -c | sort -rn | head -1
```

Résultat : **185.220.101.9** avec 72 requêtes.

## 5. Détection des requêtes suspectes

```bash
grep -E '/\.env|/wp-login|/admin' samples/access.log | awk '{print $1}' | sort -u
```

Résultat : **185.220.101.9**

Interprétation : cette adresse IP a essayé d'accéder à des chemins sensibles comme `/.env`, `/wp-login.php` et `/admin`. Cela peut indiquer une tentative automatisée de recherche de fichiers sensibles ou de pages d'administration.
