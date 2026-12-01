// Monta a pasta "_site" que o GitHub Pages publica e confirma que não há chaves secretas no config.js.
const fs = require("fs");
const { copySite, checkConfig } = require("./site-common.js");
const OUT = "_site";
copySite(OUT);
const on = checkConfig(fs.readFileSync("config.js", "utf8"));
console.log(on ? "config.js preenchido: conta na nuvem ATIVA." : "config.js vazio: a app publica-se só em modo local (sem conta na nuvem).");
console.log("Pasta " + OUT + " pronta:", fs.readdirSync(OUT).join(", "));
