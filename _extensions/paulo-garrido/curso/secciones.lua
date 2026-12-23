-- ==========================================================
-- secciones.lua
-- En diapositivas, cada encabezado de nivel 1 (# Título)
-- se convierte en diapositiva de sección con fondo azul
-- institucional, salvo que ya tenga un fondo propio.
-- La portada también recibe el fondo azul.
-- ==========================================================

local NAVY = "#0b2e4f"

function Header(el)
  if not quarto.doc.is_format("revealjs") then return nil end
  if el.level ~= 1 then return nil end
  local a = el.attributes
  if a["background-color"] == nil and a["background-image"] == nil
     and a["background-video"] == nil and a["background-iframe"] == nil then
    a["background-color"] = NAVY
  end
  if not el.classes:includes("seccion") then
    el.classes:insert("seccion")
  end
  return el
end

function Meta(meta)
  if not quarto.doc.is_format("revealjs") then return nil end
  local tsa = meta["title-slide-attributes"] or {}
  if tsa["data-background-color"] == nil and tsa["data-background-image"] == nil then
    tsa["data-background-color"] = NAVY
  end
  meta["title-slide-attributes"] = tsa
  return meta
end
