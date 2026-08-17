import {mkdir,cp,rm,writeFile} from 'node:fs/promises';
await rm('dist',{recursive:true,force:true}); await mkdir('dist/assets',{recursive:true}); await mkdir('dist/src',{recursive:true});
await cp('assets','dist/assets',{recursive:true}); await cp('src/main.js','dist/src/main.js'); await cp('src/style.css','dist/src/style.css');
await writeFile('dist/index.html','<!doctype html><html><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>DEEPCORE</title><link rel="stylesheet" href="./src/style.css"></head><body><main id="app"><canvas id="game" width="1280" height="720"></canvas></main><script type="module" src="./src/main.js"></script></body></html>');
