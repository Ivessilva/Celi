// Copia os arquivos do jogo para www/, a pasta que o Capacitor empacota nos apps.
import { cpSync, rmSync, mkdirSync } from 'node:fs';
const arquivos = ['index.html', 'config.js', 'celi.webp', 'manifest.webmanifest', 'privacidade.html', 'termos.html', 'icons', 'vendor'];
rmSync('www', { recursive: true, force: true });
mkdirSync('www');
for (const a of arquivos) cpSync(a, `www/${a}`, { recursive: true });
console.log('www/ pronto com', arquivos.length, 'itens');
