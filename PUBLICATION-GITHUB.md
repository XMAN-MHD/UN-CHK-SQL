# Publier ce dossier sur un dépôt GitHub privé

Le projet est préparé et versionné localement. La **création du dépôt distant** doit être faite sur GitHub si l'intégration connectée ne permet pas cette action.

1. Ouvrir https://github.com/new (connecté au compte souhaité).
2. Choisir le nom **unchk-tutorat-sql** (ou un autre nom disponible).
3. Sélectionner **Private** (les supports de cours ne doivent pas être diffusés publiquement sans autorisation).
4. **Ne pas** initialiser le dépôt avec un README, une licence ni un `.gitignore` (ils sont déjà présents).
5. Créer le dépôt, puis ouvrir Git Bash depuis le dossier décompressé `UNCHK-Tutorat-SQL` et exécuter :

```bash
git init -b main
git add .
git commit -m "docs: archive initiale tutorat SQL sequence 1"
git remote add origin https://github.com/TON-COMPTE/unchk-tutorat-sql.git
git push -u origin main
```

Remplacer `TON-COMPTE` par ton identifiant GitHub (`XMAN-MHD`) et adapter le nom si nécessaire. **Ne jamais déposer de mot de passe ou de jeton d'accès dans ce dépôt.**

Si tu souhaites conserver l'historique Git déjà préparé, utilise plutôt le fichier `.bundle` fourni séparément (voir message de livraison) et suis la documentation `git clone`/`git remote` correspondante.

## Vérification
Une fois `git push` terminé, vérifier que les PDF, les guides et les captures sont présents sur GitHub, et que le dépôt affiche `Private`.
