letter_width = 3
txt = 'Have Fun!                  ' -- trimming spaces? in case users edit the generated HTML file

jscode = [[
function updateX() {
  const txt = ']] .. txt .. [[';
  if (mluaGlobal1.length == 0 || mluaGlobal1[0] == false) {
    if (mluaGlobal.length > 0) { mluaGlobal.length = 0; }
    for (let i = 0; i < txt.length; i++) {
      mluaGlobal.push(100 - X - i*]] .. letter_width .. [[);
    };
    if (mluaGlobal1.length == 0) {
      mluaGlobal1.push(true);
    } else {
      mluaGlobal1[0] = true;
    }
  }
}
function f(i) {
  if (mluaGlobal1.length == 0 || mluaGlobal1[0] == false) {
    updateX();
  }
  return Math.sin(0.1*mluaGlobal[i]); // 0.1? more flat
}

function displaytext() {
  if (mluaGlobal1.length == 0) { // x values must be updated next
    mluaGlobal1.push(false);
  } else {
    mluaGlobal1[0] = false;
  };
  return '';
}
]]

function letter(c)
  if c == '!' then
    return '\\!'
  else
    return c
  end
end

function color()
  local names = {
       "IndianRed",      "LightCoral",          "Salmon",      "DarkSalmon",      "LightSalmon",           "Crimson",
             "Red",       "FireBrick",         "DarkRed",            "Pink",        "LightPink",           "HotPink",
        "DeepPink", "MediumVioletRed",   "PaleVioletRed",     "LightSalmon",            "Coral",            "Tomato",
       "OrangeRed",      "DarkOrange",          "Orange",            "Gold",                     "Moccasin",
       "PeachPuff",   "PaleGoldenrod",           "Khaki",       "DarkKhaki",          "Thistle",              "Plum",
          "Violet",          "Orchid",         "Fuchsia",         "Magenta",     "MediumOrchid",      "MediumPurple",
   "RebeccaPurple",      "BlueViolet",      "DarkViolet",      "DarkOrchid",      "DarkMagenta",            "Purple",
          "Indigo",       "SlateBlue",   "DarkSlateBlue", "MediumSlateBlue",      "GreenYellow",        "Chartreuse",
       "LawnGreen",            "Lime",       "LimeGreen",       "PaleGreen",       "LightGreen", "MediumSpringGreen",
     "SpringGreen",  "MediumSeaGreen",        "SeaGreen",     "ForestGreen",            "Green",         "DarkGreen",
     "YellowGreen",       "OliveDrab",           "Olive",  "DarkOliveGreen", "MediumAquamarine",      "DarkSeaGreen",
   "LightSeaGreen",        "DarkCyan",            "Teal",            "Aqua",             "Cyan",     "PaleTurquoise",
      "Aquamarine",       "Turquoise", "MediumTurquoise",   "DarkTurquoise",        "CadetBlue",         "SteelBlue",
  "LightSteelBlue",      "PowderBlue",       "LightBlue",         "SkyBlue",     "LightSkyBlue",       "DeepSkyBlue",
      "DodgerBlue",  "CornflowerBlue", "MediumSlateBlue",       "RoyalBlue",             "Blue",        "MediumBlue",
        "DarkBlue",            "Navy",    "MidnightBlue",  "BlanchedAlmond",           "Bisque",       "NavajoWhite",
           "Wheat",       "BurlyWood",             "Tan",       "RosyBrown",       "SandyBrown",         "Goldenrod",
   "DarkGoldenrod",            "Peru",       "Chocolate",     "SaddleBrown",           "Sienna",             "Brown",
          "Maroon",       "Gainsboro",       "LightGray",          "Silver",         "DarkGray",              "Gray",
         "DimGray",  "LightSlateGray",       "SlateGray",   "DarkSlateGray",            "Black",
  --[[ colors that are too light
     "LightYellow", "LemonChiffon", "LightGoldenrodYellow", "PapayaWhip",      "Lavender", "LightCyan",
        "Cornsilk",        "White",                 "Snow",   "HoneyDew",     "MintCream",     "Azure",
       "AliceBlue",   "GhostWhite",           "WhiteSmoke",   "SeaShell",         "Beige",   "OldLace",
     "FloralWhite",        "Ivory",         "AntiqueWhite",      "Linen", "LavenderBlush", "MistyRose",
     "Yellow",
  --]]
  }
  return names[randi({1, #names}, 1, 1)[1]]
end

fstr = {'@(t) t', '@(t) sin(t)'}
opts = {
  t = {0, 100, 0.01}, xrange = {0, 100}, yrange = {-40, 128}, width = 1,
  controls = 'p',
  javascript = jscode, color = 'white',
  layout = {
    width = 600, height = 250, -- more flat? smaller height
    square = false, title = '<h3>' .. txt .. '</h3>',
    xaxis = { showgrid = false, zeroline = false, showticklabels = false },
    yaxis = { showgrid = false, zeroline = false, showticklabels = false }
  },
  enhancements = { -- data and functions to be converted to JavaScript code by MathLua
    {x = '105 - mluaGlobal[00]', y = '64 * ( 1 + f(00))', text = letter(txt:sub(01, 01)), color = color(), size = 28},
    {x = '105 - mluaGlobal[01]', y = '64 * ( 1 + f(01))', text = letter(txt:sub(02, 02)), color = color(), size = 20},
    {x = '105 - mluaGlobal[02]', y = '64 * ( 1 + f(02))', text = letter(txt:sub(03, 03)), color = color(), size = 20},
    {x = '105 - mluaGlobal[03]', y = '64 * ( 1 + f(03))', text = letter(txt:sub(04, 04)), color = color(), size = 20},
    {x = '105 - mluaGlobal[04]', y = '64 * ( 1 + f(04))', text = letter(txt:sub(05, 05)), color = color(), size = 20},
    {x = '105 - mluaGlobal[05]', y = '64 * ( 1 + f(05))', text = letter(txt:sub(06, 06)), color = color(), size = 28},
    {x = '105 - mluaGlobal[06]', y = '64 * ( 1 + f(06))', text = letter(txt:sub(07, 07)), color = color(), size = 20},
    {x = '105 - mluaGlobal[07]', y = '64 * ( 1 + f(07))', text = letter(txt:sub(08, 08)), color = color(), size = 20},
    {x = '105 - mluaGlobal[08]', y = '64 * ( 1 + f(08))', text = letter(txt:sub(09, 09)), color = color(), size = 20},
    {x = '105 - mluaGlobal[09]', y = '64 * ( 1 + f(09))', text = letter(txt:sub(10, 10)), color = color(), size = 20},
    {x = '105 - mluaGlobal[10]', y = '64 * ( 1 + f(10))', text = letter(txt:sub(11, 11)), color = color(), size = 20},
    {x = '105 - mluaGlobal[11]', y = '64 * ( 1 + f(11))', text = letter(txt:sub(12, 12)), color = color(), size = 20},
    {x = '105 - mluaGlobal[12]', y = '64 * ( 1 + f(12))', text = letter(txt:sub(13, 13)), color = color(), size = 20},
    {x = '105 - mluaGlobal[13]', y = '64 * ( 1 + f(13))', text = letter(txt:sub(14, 14)), color = color(), size = 20},
    {x = '105 - mluaGlobal[14]', y = '64 * ( 1 + f(14))', text = letter(txt:sub(15, 15)), color = color(), size = 20},
    {x = '105 - mluaGlobal[15]', y = '64 * ( 1 + f(15))', text = letter(txt:sub(16, 16)), color = color(), size = 20},
    {x = '105 - mluaGlobal[16]', y = '64 * ( 1 + f(16))', text = letter(txt:sub(17, 17)), color = color(), size = 20},
    {x = '105 - mluaGlobal[17]', y = '64 * ( 1 + f(17))', text = letter(txt:sub(18, 18)), color = color(), size = 20},
    {x = '105 - mluaGlobal[18]', y = '64 * ( 1 + f(18))', text = letter(txt:sub(19, 19)), color = color(), size = 20},
    {x = '105 - mluaGlobal[19]', y = '64 * ( 1 + f(19))', text = letter(txt:sub(20, 20)), color = color(), size = 20},
    {x = '105 - mluaGlobal[20]', y = '64 * ( 1 + f(20))', text = letter(txt:sub(21, 21)), color = color(), size = 20},
    {x = '105 - mluaGlobal[21]', y = '64 * ( 1 + f(21))', text = letter(txt:sub(22, 22)), color = color(), size = 20},
    {x = '105 - mluaGlobal[22]', y = '64 * ( 1 + f(22))', text = letter(txt:sub(23, 23)), color = color(), size = 20},
    {x = '105 - mluaGlobal[23]', y = '64 * ( 1 + f(23))', text = letter(txt:sub(24, 24)), color = color(), size = 20},
    {x = '105 - mluaGlobal[24]', y = '64 * ( 1 + f(24))', text = letter(txt:sub(25, 25)), color = color(), size = 20},
    {x = '105 - mluaGlobal[25]', y = '64 * ( 1 + f(25))', text = letter(txt:sub(26, 26)), color = color(), size = 20},
    {x = '105 - mluaGlobal[26]', y = '64 * ( 1 + f(26))', text = letter(txt:sub(27, 27)), color = color(), size = 20},
    {x = '105 - mluaGlobal[27]', y = '64 * ( 1 + f(27))', text = letter(txt:sub(28, 28)), color = color(), size = 20},
  }
}
animate(fstr, opts)