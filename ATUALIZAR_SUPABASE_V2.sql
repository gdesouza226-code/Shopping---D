-- ATUALIZAÇÃO CONTROLE DE CHAVES V2
-- Adiciona SENHA separada e recarrega os dados dos arquivos atualizados.
-- Execute UMA VEZ no SQL Editor.

alter table public.controle_chaves
add column if not exists senha text;

-- Recarrega os registros para separar corretamente acesso e senha.
delete from public.controle_chaves;

insert into public.controle_chaves(categoria,piso,loja,acesso,senha,localizacao,observacoes,status)
values
('Tapumes / senhas','Térreo','Depósito','Senha','617','Depósito dos Bombeiros (Doca C)','Próximo o abrigo da General Walter',''),
('Tapumes / senhas','Térreo','Portão','Senha','7474','Doca B','acesso de veiculos',''),
('Tapumes / senhas','Térreo','Portão','Senha','6126','Saida 1','Saida de veiculos proximo a doca A',''),
('Tapumes / senhas','Térreo','Portão','Senha','5136','Saida 2.2','Portaria 3 saida de veiculos da rampa cruzeiro',''),
('Tapumes / senhas','Térreo','Portão','Senha','3496','Pedestre Portaria 3','Saida de pedestre',''),
('Tapumes / senhas','Térreo','Portão','Senha','4127','Saida 3 veiculos','Saida de veiculos',''),
('Tapumes / senhas','Térreo','Portão','Senha','6480','Saida 4 veiculos','Saida de veiculos',''),
('Tapumes / senhas','Térreo','Portão','Senha','6340','Portão de pedestres (P2)','Entre docas A e B',''),
('Tapumes / senhas','intermediário','Vestiário','','','Bloco K, entre piso 1 e 2','Vestiário masculino',''),
('Tapumes / senhas','Primeiro Piso','1008/9','Senha','975','Bloco A (Próximo a Caedu)','Depósito do Marketing. (Chave na central)',''),
('Tapumes / senhas','Primeiro Piso','1021/25','Senha','970','Em frente o cruzeiros bar','Antigo restaurante Mocotó ( Chave na central)',''),
('Tapumes / senhas','Primeiro Piso','1044','Senha','83','Ao lado da B.Burger','Vaga',''),
('Tapumes / senhas','Primeiro Piso','1054','Senha','240','Antiga Ice mellow','Vaga',''),
('Tapumes / senhas','Primeiro Piso','1054 - A','Senha','306','Cantinho do bem','Doações',''),
('Tapumes / senhas','Primeiro Piso','1300-A','Senha','793','Espaço descanso/carregar celular','Cadeado da porta dos fundos',''),
('Tapumes / senhas','Primeiro Piso','1209','Senha','424','Deposito da cacau show','chave esta com lojista',''),
('Tapumes / senhas','Primeiro Piso','1224','Senha','787','Ao lado da Le Postiche','Vaga/tapume Mei Mei, Controle da porta de aço na central',''),
('Tapumes / senhas','Segundo piso','2000','Senha','102','FUTURA ACADEMIA','Chave do tapume e loja na central',''),
('Tapumes / senhas','Segundo piso','2011','Senha','102','Em frente a bilheteria do Cinemark','Vaga (tapume Mc Donald''s)',''),
('Tapumes / senhas','Segundo piso','2012','Senha','629','Em frente a bilheteria do Cinemark','Depósito do Marketing',''),
('Tapumes / senhas','Segundo piso','2042 / 2043','Senha','29','Ao lado da Roasted Potato','Evento Dinossauro BK (Cadeado Porta dos fundos)',''),
('Tapumes / senhas','Segundo piso','2047','Senha','378','Ao lado da Spoleto','Vaga',''),
('Tapumes / senhas','Segundo piso','2050/51','Senha','377','Ao lado da Mania de Churrasco','Em obra',''),
('Tapumes / senhas','Segundo piso','2059','Senha','315','Ao lado da Loja Pappu''s','Espaço Coworking Porta dos fundos, senha 315',''),
('Tapumes / senhas','Segundo piso','2312-A','Senha','297','AO LADO DO BURGUER KING','ANTIGA SUBWAY - Espaço descanso',''),
('Tapumes / senhas','Segundo piso','2315','Senha','0','Ao lado da World Tênis','Porta de aço por dentro do tapume (Em uso da loja Atlett)',''),
('Tapumes / senhas','Segundo piso','2030','Senha','377','FUTURA FACULDADE','Tapume ao lado do poupa tempo',''),
('Tapumes / senhas','Segundo piso','2064','Senha','959','Ao lado da loja Atlett','Vaga - Area de descanso',''),
('Tapumes / senhas','G1','LOCALIZA','Senha','2779','PORTÃO BLOCO D','Acesso de veículos',''),
('Tapumes / senhas','G2','Bloco C','Senha','1822','Atrás da porta corta fogo','Depósito vago',''),
('Tapumes / senhas','Praça 1','Piso 1','Senha','781','','Loja vaga',''),
('Lojas fechadas / obras','Piso térreo','310','Tapume','578','Antiga Patel do Regina','Ao lado da Manu baby',''),
('Lojas fechadas / obras','Piso térreo','313','Chave','','Ao lado da Chiquinho sorvetes','Antiga Piticas (Chave na central).',''),
('Lojas fechadas / obras','Piso térreo','402','Senha','858','Ao lado fmw','Chave na central',''),
('Lojas fechadas / obras','Primeiro Piso','1008/9','Chave','975','Bloco A (Próximo a Caedu)','Depósito do Marketing. (Chave na central)','VAGA/EM NOSSO USO'),
('Lojas fechadas / obras','Primeiro Piso','1010','Chave','','Bloco A (Próximo a Caedu)','Depósito do Marketing. C. Aliança (Chave na central)','ALUGADA/DEPÓSITO LOJISTA'),
('Lojas fechadas / obras','Primeiro Piso','1011','Lona aberta','','Bloco B (próximo a Play no drink)','Vaga (sem chave)','Alugada / Em obra'),
('Lojas fechadas / obras','Primeiro Piso','1012','Chave','','Em frente a escada rolante única','Vaga (porta de vidro e chave na central)',''),
('Lojas fechadas / obras','Primeiro Piso','1015','?','','?','?',''),
('Lojas fechadas / obras','Primeiro Piso','1017/20','Senha','410','Em frente o Cruzeiro bar','Depósito do Marketing. (Chave na central)',''),
('Lojas fechadas / obras','Primeiro Piso','1021/25','Chave','970','Em frente o Cruzeiro bar','Antigo restaurante MOCOTÓ (Chave na central)',''),
('Lojas fechadas / obras','Primeiro Piso','1039/40','Controle','','Em frente a escada fixa','Vaga(Antigo Taka-Taka)Controle com manutenção Alamo',''),
('Lojas fechadas / obras','Primeiro Piso','1044','Senha','083','Ao lado do B.Burger','Vaga',''),
('Lojas fechadas / obras','Primeiro Piso','1045','Chave','','Antiga B.burguer','Chave na central',''),
('Lojas fechadas / obras','Primeiro Piso','1109','Chave','','Ao lado da loja Renata','Sala do Bombeiros',''),
('Lojas fechadas / obras','Primeiro Piso','1051','Tapume','192','Ao lado da Maremana','Chave porta das fundos na central',''),
('Lojas fechadas / obras','Primeiro Piso','1054','Chave','240','Antiga Ice Mellow','Vaga (Chave do tapume na central)',''),
('Lojas fechadas / obras','Primeiro Piso','1054 -A','Controle','306','Antiga Smart case','Controle e chave na central - cantinho do bem',''),
('Lojas fechadas / obras','Primeiro Piso','1104 / 06','ANTIGA CAIXA','','','Chave e Controle na central',''),
('Lojas fechadas / obras','Primeiro Piso','1108','Tapume e Controle','','Antiga Zen Zen','Chave e Controle na central',''),
('Lojas fechadas / obras','Primeiro Piso','1113/14','?','','?','?',''),
('Lojas fechadas / obras','Primeiro Piso','1117','Controle','','Antiga Hering','Labirinto dos desafios (Copia do controle na central)',''),
('Lojas fechadas / obras','Primeiro Piso','1121','Tapume','','Antiga Mansão das Noivas','Chave na central',''),
('Lojas fechadas / obras','Primeiro Piso','1209','Cadeado','','Em frente a Pontal','Deposito verzani limpeza',''),
('Lojas fechadas / obras','Primeiro Piso','1217','Chave Porta de vidro','','Antiga Dhanda Plus size','vaga chave na central',''),
('Lojas fechadas / obras','Primeiro Piso','1218','Chave Porta de vidro','','Ao lado da Dhanda plus size','ANTIGO Deposito Cacau show',''),
('Lojas fechadas / obras','Primeiro Piso','1219/20','Chave','','Antiga Mk Danças','Alugada, termo entregue para Jaime Arocha',''),
('Lojas fechadas / obras','Primeiro Piso','1223','Chave e Tapume','947','Antiga Shop Black','Cadeado com senha (vitrine sem tapume)',''),
('Lojas fechadas / obras','Primeiro Piso','1221','Chave e Tapume','947','Antiga Shop Black','Cadeado com senha (vitrine sem tapume)',''),
('Lojas fechadas / obras','Primeiro Piso','1224','Chave e controle','787','Ao lado da Le Postiche','Vaga (chave na central)',''),
('Lojas fechadas / obras','Primeiro Piso','1225/1226','Chave e controle','559','Antiga Le Postiche','Vaga (chave na central) - Cadeado na interna (559)',''),
('Lojas fechadas / obras','Primeiro Piso','1300A','Tapume, chave','793','Ao lado da Star câmbio','Chave na central',''),
('Lojas fechadas / obras','Primeiro Piso','1318/19','Controle','','Em frente o qsq Touti','Controle com Vest Pjamas',''),
('Lojas fechadas / obras','Segundo piso','2000','Chave','','Ao lado do bloco A','Chave na central senha do tapume 102',''),
('Lojas fechadas / obras','Segundo piso','2011','Cadeado','102','Em frente a bilheteria','Depósito do Marketing.',''),
('Lojas fechadas / obras','','2013/14','Cadeado','216','Antiga das Negas','Depósito do Marketing proximo a Renner.',''),
('Lojas fechadas / obras','Segundo piso','2012','Cadeado','629','Em frente a bilheteria','Depósito do Marketing.',''),
('Lojas fechadas / obras','Segundo piso','2015','Controle','','Ao lado do salão Negra Hair','Chave com Sr. David Vicent (Projeto Lemon)',''),
('Lojas fechadas / obras','Segundo piso','2033/35','Chave','','Antigo SAC','Vaga chave na central',''),
('Lojas fechadas / obras','Segundo piso','2036','Chave','','Antiga Studio Premier','Chave na central "Só abre com a ponta da chave"',''),
('Lojas fechadas / obras','Segundo piso','2039','Chave','','Em frente a ADM','Fraldario provisorio (copia da chave na central)',''),
('Lojas fechadas / obras','Segundo piso','2040','Chave','','Em frente a Código Girls','Base verzani limpeza (copia da chave na central)',''),
('Lojas fechadas / obras','Segundo piso','2041','Chave','','Sala da Verzani segurança','copia da chave na central (claviculario A N°16)',''),
('Lojas fechadas / obras','Segundo piso','2042','Controle','029','Ao Lado da Base Verzani','Espaço BK (Dinassauro)',''),
('Lojas fechadas / obras','Segundo piso','2043','Tapume','','Ao lado da Roasted Potato','Chave na central e Lona na interna aberta',''),
('Lojas fechadas / obras','Segundo piso','2044','Tapume','','Ao lado da Vivenda do Camarão','Chave na central e Lona na interna aberta',''),
('Lojas fechadas / obras','Segundo piso','2047','Cadeado','378','entre mania de churrasco/spoleto','loja vaga',''),
('Lojas fechadas / obras','Segundo piso','2050','Chave','','Ao lado mei-mei','Salão do mania de churrasco(Copia da chave na central)',''),
('Lojas fechadas / obras','Segundo piso','2056','Chave','','Ao lado aroma café','Cadeado (chave na central)',''),
('Lojas fechadas / obras','Segundo piso','2057','Controle','','Antiga casa das alianças, ao lado do bloco K','Controle na central',''),
('Lojas fechadas / obras','Segundo piso','2057','Tapume','','Ao lado da casa das alianças','Depósito O Boticário (chave com lojista)',''),
('Lojas fechadas / obras','Segundo piso','2059','Tapume e Controle','','Ao lado da Loja Pappu''s','Chave na central e Porta dos fundos, senha 315',''),
('Lojas fechadas / obras','Segundo piso','2063','Tapume e Controle','562','Antiga loja Attlet','Chave e Controle - Porta dos fundo senha:562',''),
('Lojas fechadas / obras','Segundo piso','2064','Controle e Chave','959','Antigo evento invasão alien','Senha do cadeado da interna e controle na central',''),
('Lojas fechadas / obras','Segundo piso','2010/11','?','','?','?',''),
('Lojas fechadas / obras','Segundo piso','2120','Tapume e Controle','','Antiga loja Browbar','Controle na central',''),
('Lojas fechadas / obras','Segundo piso','2121','Tapume','','Ao lado da H Case','Chave na central',''),
('Lojas fechadas / obras','Segundo piso','2221','Porta de vidro','','Ao lado da morana','Vitrine da Le postiche',''),
('Lojas fechadas / obras','Segundo piso','2223','Porta de vidro','','SAC','SAC provisorio (chave com funcionarios do local)',''),
('Lojas fechadas / obras','Segundo piso','2224','Porta de vidro','','Antiga Vestipijamas','Chave na central',''),
('Lojas fechadas / obras','Segundo piso','2300','Porta de aço','','Antiga Remo Fenut','Vitrine FMW - controle com lojista',''),
('Lojas fechadas / obras','Segundo piso','2301','Tapume e Porta de aço','614','Antiga Johara Gold','Cadeado com senha e controle não veio para central',''),
('Lojas fechadas / obras','Segundo piso','2302','Controle','','Ao lado da ADM','Depósito MiniSo',''),
('Lojas fechadas / obras','Segundo piso','2303/2304/2305','?','','?','?',''),
('Lojas fechadas / obras','Segundo piso','2312','Lona','','Ao lado do Burger King','Lona aberta (não possui chaves).',''),
('Lojas fechadas / obras','Segundo piso','2313','Chave Porta de vidro','','Antiga CVC','Vaga - Chave na central',''),
('Lojas fechadas / obras','Segundo piso','2314','Tapume, chave e controle','','Antiga Home art','Vaga - Chave e controle na central',''),
('Lojas fechadas / obras','Segundo piso','2318','Controle','','Antiga casa das sapatilhas','Vaga- Controle na central',''),
('Lojas fechadas / obras','Segundo piso','2320','Chave Porta de vidro','','Antiga The Barber','Chave na central',''),
('Lojas fechadas / obras','intermediario','P1 e P2','Vestiario S1','','Bloco A (Entre Caedu e Inova)','Senha do cadeado 835',''),
('Lojas fechadas / obras','Terro','315','Cadeado','557','Ao loda da americanas','Cadeado',''),
('Lojas fechadas / obras','Primeiro piso','1060','Chave com proprietario','','Ao loda da madrinhas e convidadas','Chave para ser entregue',''),
('Lojas fechadas / obras','Segundo piso','2306/09','loja ativa com material embalado','','Ao loda da Burger King','Ativo',''),
('Lojas fechadas / obras','','403/04','FMW','','Antiga FMW','Chave na central','');

-- Nova função para adicionar com senha separada.
create or replace function public.admin_chaves_adicionar_v2(
 p_email text,p_senha text,p_categoria text,p_piso text,p_loja text,p_acesso text,p_senha_registro text,p_localizacao text,p_observacoes text,p_status text)
returns bigint language plpgsql security definer set search_path=public,extensions as $$
declare novo bigint;
begin
 if not public.validar_admin_chaves(p_email,p_senha) then raise exception 'Acesso negado'; end if;
 insert into public.controle_chaves(categoria,piso,loja,acesso,senha,localizacao,observacoes,status)
 values(p_categoria,p_piso,p_loja,p_acesso,p_senha_registro,p_localizacao,p_observacoes,p_status)
 returning id into novo;
 return novo;
end; $$;

create or replace function public.admin_chaves_editar_v2(
 p_email text,p_senha text,p_id bigint,p_categoria text,p_piso text,p_loja text,p_acesso text,p_senha_registro text,p_localizacao text,p_observacoes text,p_status text)
returns boolean language plpgsql security definer set search_path=public,extensions as $$
begin
 if not public.validar_admin_chaves(p_email,p_senha) then raise exception 'Acesso negado'; end if;
 update public.controle_chaves
 set categoria=p_categoria,piso=p_piso,loja=p_loja,acesso=p_acesso,senha=p_senha_registro,localizacao=p_localizacao,observacoes=p_observacoes,status=p_status
 where id=p_id;
 return true;
end; $$;

grant execute on function public.admin_chaves_adicionar_v2(text,text,text,text,text,text,text,text,text,text) to anon,authenticated;
grant execute on function public.admin_chaves_editar_v2(text,text,bigint,text,text,text,text,text,text,text,text) to anon,authenticated;
