@echo off
REM Script de démarrage pour Windows

echo.
echo 🚀 Démarrage du GeoSystem...
echo.

REM Vérifier Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python non trouvé. Installez Python 3.11+
    exit /b 1
)

REM Installer les dépendances
echo 📦 Installation des dépendances...
cd backend
pip install -r requirements.txt >nul 2>&1

REM Lancer l'app
echo ✅ Application démarrée!
echo.
echo 🌐 Accès local    : http://localhost:8000
echo 🌍 Pour mondial   : Voir DEPLOYMENT.md
echo.
python main.py
