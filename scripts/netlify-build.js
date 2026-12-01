// Monta a pasta "dist" que o Netlify publica.
// Se definir no Netlify as variáveis SUPABASE_URL e SUPABASE_KEY (Site configuration > Environment variables),
// o config.js é gerado a partir delas; senão é usado o config.js da pasta tal como está.
const fs = require("fs");
const { copySite, checkConfig } = require("./site-common.js");
const OUT = "dist";
copySite(OUT);
const E = process.env;
const url = (E.SUPABASE_URL || "").trim(), key = (E.SUPABASE_KEY || E.SUPABASE_ANON_KEY || "").trim();
if (url || key) {
  if (!url || !key) throw new Error("Defina as duas variáveis: SUPABASE_URL e SUPABASE_KEY (chave pública anon/publishable).");
  if (!/^https:\/\/[A-Za-z0-9.-]+(:\d+)?\/?$/.test(url)) throw new Error("SUPABASE_URL tem de ser o Project URL https do Supabase, por exemplo https://abcdefgh.supabase.co");
  // endereço do site: SITE_URL, ou o endereço principal que o Netlify dá (URL)
  let site = (E.SITE_URL || E.URL || "").trim();
  if (site && !/^https:\/\//.test(site)) site = "";
  if (site && !site.endsWith("/")) site += "/";
  const cfg = {
    url: url.replace(/\/+$/, ""), key, site,
    legal: { name: E.LEGAL_NAME || "", email: E.LEGAL_EMAIL || "", address: E.LEGAL_ADDRESS || "" }
  };
  const js = "/* Gerado pelo Netlify a partir das variáveis de ambiente (scripts/netlify-build.js). */\nwindow.APIARIO_CLOUD = " + JSON.stringify(cfg, null, 2) + ";\n";
  fs.writeFileSync(OUT + "/config.js", js);
  console.log("config.js gerado a partir das variáveis do Netlify (site: " + (site || "sem endereço") + ").");
}
const on = checkConfig(fs.readFileSync(OUT + "/config.js", "utf8"));
console.log(on ? "Conta na nuvem ATIVA." : "config.js vazio: a app publica-se só em modo local (sem conta na nuvem) e o painel /admin/ não funciona.");
// cabeçalhos e redirecionamentos (funcionam tanto com Git como ao arrastar a pasta para o Netlify)
fs.copyFileSync("netlify/_headers", OUT + "/_headers");
fs.copyFileSync("netlify/_redirects", OUT + "/_redirects");
console.log("Pasta " + OUT + " pronta:", fs.readdirSync(OUT).join(", "));
