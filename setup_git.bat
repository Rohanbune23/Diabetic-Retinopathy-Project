@echo off
echo Starting git setup...
git --version
if %errorlevel% neq 0 (
    echo Git is not installed or not in PATH.
    exit /b %errorlevel%
)

if not exist .git (
    echo Initializing git repository...
    git init
) else (
    echo Git repository already initialized.
)

git remote -v
git remote remove origin 2>nul
git remote add origin git@github.com:Rohanbune23/Diabetic-Retinopathy-Project.git
echo Remote added.

git add .
git commit -m "Initial commit"
echo Committing changes...

echo Pushing to remote...
git push -u origin main
