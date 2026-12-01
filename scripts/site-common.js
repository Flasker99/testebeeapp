// Partes comuns às publicações web (GitHub Pages e Netlify).
const fs = require("fs");
// Ficheiros que vão para o site público. NÃO inclui supabase.sql, NUVEM.md, package.json, etc.
const FILES = ["index.html", "manifest.webmanifest", "sw.js", "config.js", "privacidade.html"];
const DIRS = ["icons", "admin"];
function copySite(out) {
  fs.rmSync(out, { recursive: true, force: true });
  fs.mkdirSync(out);
  for (const f of FILES) fs.copyFileSync(f, out + "/" + f);
  for (const d of DIRS) if (fs.existsSync(d)) fs.cpSync(d, out + "/" + d, { recursive: true });
}
// O config.js é PÚBLICO: só pode ter a chave pública (anon / publishable), nunca a service_role / secret.
function checkConfig(cfg) {
  if (/sb_secret_/i.test(cfg)) throw new Error("config.js tem uma chave secreta do Supabase (sb_secret_). Use só a chave pública (publishable/anon).");
  for (const t of cfg.match(/eyJ[\w-]+\.[\w-]+\.[\w-]+/g) || []) {
    let role = "";
    try { role = JSON.parse(Buffer.from(t.split(".")[1], "base64url").toString()).role; } catch (e) {}
    if (role === "service_role") throw new Error("config.js tem a chave service_role do Supabase. Apague-a já e use só a chave pública (anon).");
  }
  return /url:\s*"https?:\/\/[^"]+"/.test(cfg) && /key:\s*"[^"]{20,}"/.test(cfg);
}
module.exports = { FILES, DIRS, copySite, checkConfig };
