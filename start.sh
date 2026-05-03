#!/bin/bash

echo "🚀 Démarrage du GeoSystem..."
echo ""

# Vérifier Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 non trouvé. Installez Python 3.11+"
    exit 1
fi

# Installer les dépendances
echo "📦 Installation des dépendances..."
cd backend
pip install -r requirements.txt > /dev/null 2>&1

# Lancer l'app
echo "✅ Application démarrée!"
echo ""
echo "🌐 Accès local    : http://localhost:8000"
echo "🌍 Pour mondial   : Voir DEPLOYMENT.md"
echo ""
python main.py
