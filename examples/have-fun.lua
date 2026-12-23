letter_width = 3
title = 'Have Fun!'
max_count = 36

jscode = [[
function updateX() {
  const txt = a;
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
  a = {textbox = true, label = 'Text', default = 'Have Fun!'},
  controls = 'ap',
  javascript = jscode, color = 'white',
  layout = {
    width = 600, height = 250, -- more flat? smaller height
    square = false, title = '<h3>' .. title .. '</h3>',
    xaxis = { showgrid = false, zeroline = false, showticklabels = false },
    yaxis = { showgrid = false, zeroline = false, showticklabels = false }
  },
  enhancements = {}
}
for i = 1, max_count do
  local I = i - 1
  opts.enhancements[i] = {x = '105 - mluaGlobal[' .. I .. ']', y = '64 * ( 1 + f(' .. I .. '))', text = '!a.substring( ' .. I .. ',' .. i .. ')', color = color(), size = 20}
end
animate(fstr, opts)