-- PLUGIN QUE DEIXAR AS ABAS EM ORDEM numerica 
--vim.o.tabline = "%!v:lua.tabline()"
--function _G.tabline()
--  local s = ""
--  for i = 1, vim.fn.tabpagenr("$") do
--    local hl = (i == vim.fn.tabpagenr()) and "%#TabLineSel#" or "%#TabLine#"
--    s = s .. hl .. " " .. i .. " "  
--  end
--  s = s .. "%#TabLineFill#"
--  return s
--end
--
-- PLUGIN QUE DEIXAR AS ABAS EM ORDEM ALFABETICA
vim.o.tabline = "%!v:lua.tabline()"
function _G.tabline()
  local s = ""
  for i = 1, vim.fn.tabpagenr("$") do
    local hl = (i == vim.fn.tabpagenr()) and "%#TabLineSel#" or "%#TabLine#"
    local letter = string.char(64 + i) -- 65 = 'A'
    s = s .. hl .. " " .. letter .. " "
  end
  s = s .. "%#TabLineFill#"
  return s
end
