-- Generates index.html from index-raw-data.txt. Works for both phones and computers.

-- If more animations are added to animations/index.html, do not add manually. Instead,
-- add to index-raw-data.txt. Then, run this Lua script, and its output index.html can
-- be animations/index.html.

-- How to run this script? Execute command: /usr/bin/lua generate-index.html-from-raw-data-text.lua
-- Note: File index-raw-data.txt must be in the folder of this script file.


-- no need to change the following code segment
file = io.open("index.html", "w")
if not file then error('Fail to create file index.html') end

tableq, firstrowq, txt, id = false, true, '', 0
for s in io.lines("./index-raw-data.txt") do
  if string.match(s, '^item:%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*$') then
    title, html, img, width = string.match(s, '^item:%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*$')
    title = string.gsub(title, "'", "\\'")
    html = string.gsub(html, "'", "\\'")
    if not tableq then
      file:write('<table id=table' .. id .. '></table>\r<script>\rfunction create_table' .. id .. '() {\rreturn create_table([\r')
      id = id + 1
      tableq = true
    end
    txt = txt .. title .. '<br><br><a href="' .. html .. '" target=_blank><img src=img/' .. img .. ' width=' .. width .. '></a>'
    file:write("'" .. txt .. "',\r"); txt = ''
  elseif string.match(s, '^%s*item%s*:') then
    error(s .. ': is not formatted like item: title || html-file || image-file || image-width')
  else
    if tableq then
      file:write(']);\r};\r</script>\r')
      tableq, firstrowq = false, true
    end
    if not string.match(s, '^////') then -- remove comments in index-raw-data.txt
      file:write(s .. '\r')
    end
  end
end

file:close()
os.exit()
