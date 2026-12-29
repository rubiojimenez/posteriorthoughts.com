-- Author: Jesús Rubio
-- Email: jesus@rubiojimenez.com
-- Created: 2026-12

-- Pandoc filter that lays out blog images in LaTeX as on the web:
-- images without a width get the default 350px, galleries come in rows
-- of two or three captioned images, and images sharing a caption sit
-- side by side.

local DEFAULT_WIDTH = "350px"

local function raw(text)
  return pandoc.RawInline("latex", text)
end

-- Raw LaTeX bypasses Pandoc's resource path, so resolve images here.
local function locate(src)
  for _, dir in ipairs(PANDOC_STATE.resource_path) do
    local path = pandoc.path.join({ pandoc.system.get_working_directory(), dir, src })
    local file = io.open(path)
    if file then file:close(); return pandoc.path.normalize(path) end
  end
  return src
end

local function include(image, width)
  return raw("\\includegraphics[width=" .. width .. ",keepaspectratio]{" .. locate(image.src) .. "}")
end

local function caption(inlines)
  return { raw("\\captionof{figure}{"), table.unpack(inlines) }
end

local function gallery(div)
  local figures = {}
  for _, block in ipairs(div.content) do
    if block.t == "Figure" then table.insert(figures, block) end
  end
  local columns = #figures == 2 and 2 or 3
  local width = string.format("%.2f\\textwidth", 0.96 / columns)
  local out = { raw("\\begin{center}") }
  for i, figure in ipairs(figures) do
    local image = figure.content[1].content[1]
    out[#out + 1] = raw("\\begin{minipage}[t]{" .. width .. "}\\centering ")
    out[#out + 1] = include(image, "\\linewidth")
    for _, inline in ipairs(caption(pandoc.utils.blocks_to_inlines(figure.caption.long))) do
      out[#out + 1] = inline
    end
    out[#out + 1] = raw("}\\end{minipage}")
    out[#out + 1] = raw(i % columns == 0 and "\\par\\medskip " or "\\hfill ")
  end
  out[#out + 1] = raw("\\end{center}")
  return pandoc.Plain(out)
end

local function shared(div)
  local images, text = {}, {}
  for _, block in ipairs(div.content) do
    local found = false
    block:walk({ Image = function(image) table.insert(images, image); found = true end })
    if not found then text = pandoc.utils.blocks_to_inlines({ block }) end
  end
  local out = { raw("\\begin{center}") }
  for i, image in ipairs(images) do
    local px = tonumber((image.attributes.width or DEFAULT_WIDTH):match("%d+"))
    out[#out + 1] = include(image, string.format("%.2fin", px / 96))
    if i < #images then out[#out + 1] = raw("\\hspace{0.1in}") end
  end
  for _, inline in ipairs(caption(text)) do out[#out + 1] = inline end
  out[#out + 1] = raw("}\\end{center}")
  return pandoc.Plain(out)
end

function Image(image)
  if FORMAT:match("latex") and not image.attributes.width and not image.classes:includes("wide") then
    image.attributes.width = DEFAULT_WIDTH
    return image
  end
end

function Meta(meta)
  if not FORMAT:match("latex") then return nil end
  local includes = meta["header-includes"] or pandoc.List()
  if pandoc.utils.type(includes) ~= "List" then includes = pandoc.List({ includes }) end
  includes:insert(pandoc.MetaBlocks({ pandoc.RawBlock("latex",
    "\\usepackage{graphicx}\n\\usepackage[justification=centering]{caption}") }))
  meta["header-includes"] = includes
  return meta
end

function Div(div)
  if not FORMAT:match("latex") then return nil end
  if div.classes:includes("gallery") then return gallery(div) end
  if div.classes:includes("figure") then return shared(div) end
end
