# 🌍 Guide de déploiement mondial

## Option 1 : Render (Recommandé - Gratuit)

1. Créez un compte sur [render.com](https://render.com)
2. Connectez votre repo GitHub
3. Créez un nouveau **Web Service**
4. Sélectionnez votre repo
5. Configuration automatique avec `render.yaml`
6. Lancer le déploiement
7. Votre app sera accessible via : `https://votre-geo-system.onrender.com`

## Option 2 : Railway

1. Créez un compte sur [railway.app](https://railway.app)
2. Connectez GitHub
3. Créez nouveau projet
4. Sélectionnez ce repo
5. Railway détecte automatiquement le Dockerfile
6. Accès via : `https://votre-app.railway.app`

## Option 3 : Heroku (Payant maintenant)

```bash
heroku login
heroku create votre-geo-system
git push heroku main
```

## Option 4 : Docker local + Ngrok (Test rapide)

```bash
# Construire l'image
docker build -t geo-system .

# Lancer le container
docker run -p 8000:8000 geo-system

# Accès mondial (dans un autre terminal)
ngrok http 8000
```

Ngrok génère une URL publique : `https://xxxxx.ngrok.io`

## Option 5 : Déploiement sur VPS (AWS, DigitalOcean, Linode)

```bash
# SSH sur votre serveur
ssh root@votre-serveur

# Installer Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh

# Cloner et déployer
git clone votre-repo
cd votre-repo
docker build -t geo-system .
docker run -d -p 80:8000 --name geo geo-system
```

Accès via : `http://votre-domaine.com`

## ✅ Vérification de configuration

Après déploiement, testez via API :
```bash
curl https://votre-app-deployee.com/boot-status
```

Devrait retourner : `{"status":"booting"}`

## 🔑 Notes importantes

- L'application écoute sur **0.0.0.0:8000** (accessible en externe)
- CORS est activé pour toutes les origines (modifiable en production)
- Photos stockées en mémoire (perdues à chaque redémarrage) → utiliser S3/Cloud Storage en production
- Code d'accès : `121009` (à changer en production)

## Prochaines étapes pour production

1. **Authentification** : Remplacer code simple par JWT/OAuth
2. **Stockage persistant** : AWS S3 ou équivalent pour photos
3. **Base de données** : PostgreSQL pour persistance des données
4. **HTTPS** : Automatique sur Render/Railway/Heroku
5. **Environnements** : Variables d'env pour secrets
