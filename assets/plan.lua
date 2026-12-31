-- Plan automatique du texte biblique (utilisé par \stylestructure, dans style.tex).
-- Pendant la compilation, on note dans l'ordre les titres et les versets ; à la fin, on calcule
-- les versets couverts par chaque titre et on écrit le tout dans <document>.plan,
-- que \plandutexte relit à la compilation suivante.
local plan = { liste = {}, titres = {} }

function plan.titre(id, niveau, texte)
  local t = { id = id, niveau = niveau, texte = texte, num = "", sous = "", page = "?" }
  plan.titres[id] = t
  table.insert(plan.liste, t)
end
function plan.numero(id, num) plan.titres[id].num = num end
function plan.page(id, page) plan.titres[id].page = page end
function plan.commentaire(texte) -- sous-titre du dernier titre rencontré
  for i = #plan.liste, 1, -1 do
    if plan.liste[i].id then plan.liste[i].sous = texte; return end
  end
end
function plan.verset(c, v) table.insert(plan.liste, { c = c, v = v }) end

local function nettoie(s)
  s = s:gsub("%s*\\\\%s*", " ")                          -- retours à la ligne
  s = s:gsub("%s*%(%d+,%d+[%d%s,%-]*%)%s*$", "")         -- références écrites dans le titre
  s = s:gsub("^%s+", ""):gsub("%s+$", "")
  local u = unicode.utf8
  if s == u.upper(s) then s = u.sub(s, 1, 1) .. u.lower(u.sub(s, 2)) end -- TITRE -> Titre
  return s
end

local function references(i)
  local premier, dernier
  for j = i + 1, #plan.liste do
    local e = plan.liste[j]
    if e.id then
      if e.niveau <= plan.liste[i].niveau then break end
    else
      premier = premier or e
      dernier = e
    end
  end
  if not premier then return "" end
  local a = premier.c .. "," .. premier.v
  if premier == dernier then return a end
  if premier.c == dernier.c then return a .. "-" .. dernier.v end
  return a .. " - " .. dernier.c .. "," .. dernier.v
end

function plan.ecrire()
  local fichier = tex.jobname:gsub('"', '') .. ".plan"
  local lignes = { "% Fichier généré à chaque compilation : ne pas modifier." }
  for i, e in ipairs(plan.liste) do
    if e.id then
      table.insert(lignes, string.format("\\planentree{%d}{%s}{%s}{%s}{%s}{%s}",
        e.niveau, e.num, nettoie(e.texte), nettoie(e.sous), references(i), e.page))
    end
  end
  local nouveau = table.concat(lignes, "\n") .. "\n"
  local f = io.open(fichier, "rb")
  local ancien = f and f:read("*a")
  if f then f:close() end
  if ancien ~= nouveau then
    f = assert(io.open(fichier, "wb"))
    f:write(nouveau)
    f:close()
    texio.write_nl("Le plan a changé : une nouvelle compilation est nécessaire (automatique avec latexmk).\n")
  end
end

return plan
