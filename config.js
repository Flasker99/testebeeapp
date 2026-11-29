/*
  Configuração da conta na nuvem (Supabase).
  - Deixe "url" e "key" vazios para usar a app SÓ NESTE APARELHO (contas locais e convidado).
  - Preencha-os para ativar contas com e-mail e sincronização entre web, Android e iOS.
  Este ficheiro é PÚBLICO (vai para o GitHub e para a app): só a chave pública. Veja NUVEM.md e GITHUB.md.
*/
window.APIARIO_CLOUD = {
  url: "",    // Project URL, por exemplo "https://abcdefgh.supabase.co"
  key: "",    // chave pública "anon" (ou "publishable") do projeto. NUNCA use a chave "service_role".
  site: "",   // endereço https da versão web, por exemplo "https://utilizador.github.io/repositorio/" (ligações dos e-mails). Obrigatório para as apps Android e iOS
  legal: {    // responsável pelo tratamento dos dados (aparece na Política de Privacidade)
    name: "",     // nome da pessoa ou empresa
    email: "",    // e-mail para pedidos RGPD
    address: ""   // morada (opcional)
  }
};
