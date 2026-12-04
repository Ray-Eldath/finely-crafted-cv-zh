-- Pandoc Lua filter to strip inline formatting and expand HTTP(S) links
-- as "text (url)", preserving only headings and list structure.

function Strong(el) return el.content end
function Emph(el) return el.content end
function Underline(el) return el.content end
function Strikeout(el) return el.content end
function SmallCaps(el) return el.content end
function Code(el) return pandoc.RawInline("gfm", el.text) end

function Str(el)
  if el.text:find("[#*`_~\\<>]") then
    return pandoc.RawInline("gfm", el.text)
  end
end

function Link(el)
  if el.target:match("^https?://") then
    local out = el.content:clone()
    out:insert(pandoc.Space())
    out:insert(pandoc.RawInline("gfm", "(" .. el.target .. ")"))
    return out
  end
  return el.content
end
