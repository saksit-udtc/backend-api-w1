@echo off
cd /d "%~dp0"
echo Create an EMPTY repository on github.com first (do not add README).
set /p URL=Paste repository URL then press Enter: 
if not exist .git git init
git branch -M main
git add .gitignore package.json src
git commit -m "feat: add repair request model, router and controller (CRUD)"
git add docs
git commit -m "test: add Postman collection and UML diagrams"
git add .
git commit -m "docs: update README with endpoint table and run guide"
git remote remove origin 2>nul
git remote add origin %URL%
git push -u origin main
git log --oneline
pause
