-- Generate index.html from index-raw-data.txt

-- If more animations are added to animations/index.html, do not add manually. Instead,
-- add to index-raw-data.txt. Then, run this Lua script, and its output can be
-- animations/index.html.

-- How to run this script? Execute command: /usr/bin/lua generate-index.html-from-raw-data-text.lua
-- Note: File index-raw-data.txt must be in the folder of this script file.


num_of_columns  = 3   -- the number of images on each row
width_of_column = 350 -- the number of pixels for each column


-- no need to change the following code segment
file = io.open("index.html", "w")
if not file then error('Fail to create file index.html') end

tableq, count, firstrowq, txt = false, 0, true, ''
for s in io.lines("./index-raw-data.txt") do
  if string.match(s, '^item:%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*$') then
    title, html, img, width = string.match(s, '^item:%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*||%s*(.-)%s*$')
    if count == 0 and not tableq then
      file:write('<table>\n')
      tableq = true
    end
    if count == 0 then txt = '<tr>' end
    if firstrowq then
      txt = txt .. '<td width=' .. width_of_column .. '>'
    else
      txt = txt .. '<td>'
    end
    txt = txt .. title .. '<br><br><a href="' .. html .. '"><img src=img/' .. img .. ' width=' .. tostring(width) .. '></a></td>'
    count = count + 1
    if count == num_of_columns then
      txt = txt .. '</tr>'
      file:write(txt .. '\n'); txt = ''
      count = 0
      firstrowq = false
    end
  elseif string.match(s, '^%s*item%s*:') then
    error(s .. ': is not formatted like item: title || html-file || image-file || image-width')
  else
    if tableq then
      if count > 0 then
        txt = txt .. string.rep('<td></td>', num_of_columns - count) .. '</tr>'
      end
      if txt ~= '' then file:write(txt .. '\n') end
      file:write('</table>\n')
      tableq, count, firstrowq = false, 0, true
    end
    file:write(s .. '\n')
  end
end

file:close()
os.exit()
