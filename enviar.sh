#!/data/data/com.termux/files/usr/bin/bash
cd ~/MY-BOY || exit 1
git add -A
git commit -m "${1:-Atualiza MY BOY}" || echo "Nada novo para commitar"
git push origin main
