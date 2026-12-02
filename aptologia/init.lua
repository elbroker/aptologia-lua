--- Cliente Lua para los datos abiertos de vivienda en Colombia de Aptología.
-- Catálogo de 54 datasets (CC BY 4.0) con la URL exacta de cada uno en
-- https://www.aptologia.com y de cada CSV. Sin dependencias.
-- Datos: CC BY 4.0, «Fuente: Aptología» con enlace a la página del dataset.
local M = {}
local catalog = require("aptologia.catalog")

--- Lista de datasets: { slug, title_es, title_en, url, spatial, temporal, files }.
function M.datasets() return catalog end

--- Dataset por slug (p. ej. "indice-arriendo") o nil.
function M.get(slug)
  for _, d in ipairs(catalog) do if d.slug == slug then return d end end
end

--- Datasets cuyo slug o título contienen q (sin distinguir mayúsculas).
function M.search(q)
  q = q:lower()
  local out = {}
  for _, d in ipairs(catalog) do
    if (d.slug .. " " .. d.title_es .. " " .. d.title_en):lower():find(q, 1, true) then out[#out + 1] = d end
  end
  return out
end

--- URL exacta del CSV de un archivo del dataset en aptologia.com.
function M.csv_url(slug, name)
  local d = M.get(slug)
  if not d then return nil end
  for _, f in ipairs(d.files) do if f.name == name then return f.source end end
end

--- Cita sugerida (CC BY 4.0).
function M.cite(slug)
  local d = M.get(slug)
  return d and ("Aptología (2026). " .. d.title_es .. " [dataset]. " .. d.url .. ". CC BY 4.0.")
end

--- Parsea texto CSV (RFC 4180) a una lista de filas (listas de campos).
function M.parse_csv(text)
  local rows, row, field, i, n, inq = {}, {}, {}, 1, #text, false
  while i <= n do
    local c = text:sub(i, i)
    if inq then
      if c == '"' then
        if text:sub(i + 1, i + 1) == '"' then field[#field + 1] = '"'; i = i + 1 else inq = false end
      else field[#field + 1] = c end
    elseif c == '"' then inq = true
    elseif c == "," then row[#row + 1] = table.concat(field); field = {}
    elseif c == "\n" or c == "\r" then
      if c == "\r" and text:sub(i + 1, i + 1) == "\n" then i = i + 1 end
      row[#row + 1] = table.concat(field); field = {}
      rows[#rows + 1] = row; row = {}
    else field[#field + 1] = c end
    i = i + 1
  end
  if #field > 0 or #row > 0 then row[#row + 1] = table.concat(field); rows[#rows + 1] = row end
  return rows
end

return M
