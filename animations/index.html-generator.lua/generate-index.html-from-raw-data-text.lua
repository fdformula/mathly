-- Generates index.html from index-raw-data.txt. Works for both phones and computers.

-- If more animations are added to animations/index.html, do not add manually. Instead,
-- add to index-raw-data.txt. Then, run this Lua script, and its output can be
-- animations/index.html.

-- How to run this script? Execute command: /usr/bin/lua generate-index.html-from-raw-data-text.lua
-- Note: File index-raw-data.txt must be in the folder of this script file.


num_of_columns  = 3   -- the number of images on each row
width_of_column = 365 -- the number of pixels for each column


-- no need to change the following code segment
file = io.open("index.html", "w")
if not file then error('Fail to create file index.html') end

tableq, count, firstrowq, txt, id = false, 0, true, '', 0
for s in io.lines("./index-raw-data.txt") do
  if string.match(s, '^item:%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*$') then
    title, html, img, width = string.match(s, '^item:%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*$')
    title = string.gsub(title, "'", "\\'")
    html = string.gsub(html, "'", "\\'")
    if count == 0 and not tableq then
      file:write('<table id=table' .. id .. '></table>\n<script>\nfunction create_table' .. id .. '() {\nreturn create_table([\n')
      id = id + 1
      tableq = true
    end
    if firstrowq then
      txt = txt .. '<td width=' .. width_of_column .. '>'
    else
      txt = txt .. '<td>'
    end
    txt = txt .. title .. '<br><br><a href="' .. html .. '" target=_blank><img src=img/' .. img .. ' width=' .. width .. '></a></td>'
    file:write("'" .. txt .. "',\n"); txt = ''
    count = count + 1
    if count == num_of_columns then
      count = 0
      firstrowq = false
    end
  elseif string.match(s, '^%s*item%s*:') then
    error(s .. ': is not formatted like item: title || html-file || image-file || image-width')
  else
    if tableq then
      if count > 0 then
        for i = 1, num_of_columns - count do
          file:write("'<td></td>',\n")
        end
      end
      file:write('], ' .. num_of_columns .. ');\n};\n</script>\n')
      tableq, count, firstrowq = false, 0, true
    end
    if not string.match(s, '^////') then -- remove comments in index-raw-data.txt
      file:write(s .. '\n')
    end
  end
end

file:close()
os.exit()
