#!/bin/bash
# Save as new.sh and run: bash new.sh [web|react|game|sim]
case "$1" in
  web)
    mkdir -p app && cd app
    printf "<!DOCTYPE html>\n<html><head><title>App</title></head><body><h1>Hello</h1><script src='app.js'></script></body></html>" > index.html
    touch style.css app.js
    echo "Created vanilla HTML/CSS/JS site in ./app (Right-click index.html -> Open with Live Server)"
    ;;
  react)
    npm create vite@latest app -- --template react
    cd app && npm install && npm run dev
    ;;
  game)
    mkdir -p game && cd game
    npm init -y && npm install phaser vite
    echo "Phaser 3 game ready in ./game"
    ;;
  sim)
    mkdir -p sim && cd sim
    npm init -y && npm install p5 vite
    echo "p5.js creative coding/physics simulation ready in ./sim"
    ;;
  *)
    echo "Usage: bash new.sh [web | react | game | sim]"
    ;;
esac
