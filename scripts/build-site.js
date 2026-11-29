// Monta a pasta "_site" que o GitHub Pages publica e confirma que não há chaves secretas no config.js.
const fs = require("fs");
const OUT = "_site";
fs.rmSync(OUT, { recursive: true, force: true });
fs.mkdirSync(OUT);
for (const f of ["index.html", "manifest.webmanifest", "sw.js", "config.js", "privacidade.html"]) fs.copyFileSync(f, OUT + "/" + f);
fs.cpSync("icons", OUT + "/icons", { recursive: true });

// segurança: o config.js é PÚBLICO. Só pode ter a chave pública (anon / publishable), nunca a service_role / secret.
const cfg = fs.readFileSync("config.js", "utf8");
if (/sb_secret_/i.test(cfg)) throw new Error("config.js tem uma chave secreta do Supabase (sb_secret_). Use só a chave pública (publishable/anon).");
for (const t of cfg.match(/eyJ[\w-]+\.[\w-]+\.[\w-]+/g) || []) {
  let role = "";
  try { role = JSON.parse(Buffer.from(t.split(".")[1], "base64url").toString()).role; } catch (e) {}
  if (role === "service_role") throw new Error("config.js tem a chave service_role do Supabase. Apague-a já e use só a chave pública (anon).");
}
const on = /url:\s*"https?:\/\/[^"]+"/.test(cfg) && /key:\s*"[^"]{20,}"/.test(cfg);
console.log(on ? "config.js preenchido: conta na nuvem ATIVA." : "config.js vazio: a app publica-se só em modo local (sem conta na nuvem).");
console.log("Pasta " + OUT + " pronta:", fs.readdirSync(OUT).join(", "));
