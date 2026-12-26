fstr = {'@(t) cos(3*t)*cos(t)', '@(t) cos(3*t)*sin(t)'}
opts = {
  t = {0, 2*pi}, p = { default = 1, stop = true },
  xrange = {-1.1, 1.1}, yrange = {-1.1, 1.1}, resolution=5000,
  a = {textbox = true, default = 'cos(3*t)', label = 'r(t)'},
  b = {textbox = true, default = 'cos(3*t)*cos(t)', label = 'x(t)'},
  c = {textbox = true, default = 'cos(3*t)*sin(t)', label = 'y(t)'},
  d = {textbox = true, default = 'trange={0, 2*pi}, xrange={-1.1, 1.1}, yrange={-1.1, 1.1}, resolution=500', label = 'Ranges'},
  e = {textbox = true, default = 'width=450, height=450', label = 'Size'},
  f = {checkbox = true, default = true, label = 'Square'},
  g = {checkbox = true, default = true, label = 'Axes'},
  i = {listbox = {
    'Color', 'Aquamarine', 'Black', 'Blue', 'Brown', 'Cyan', 'DarkBlue', 'Gray', 'Green', 'LightBlue',
    'Lime', 'Magenta', 'Maroon', 'Olive', 'Orange', 'Pink', 'Purple', 'Red', 'Silver', 'Yellow'}, label = 'Color'},
  j = {listbox = {'Line', 'solid', 'dot', 'dash', 'longdash', 'dashdot', 'longdashdot'}},
  k = {listbox = {
    'Symbol', 'circle', 'square', 'diamond', 'cross', 'x', 'star', 'triangle-up', 'triangle-down', 'triangle-left', 'triangle-right',
    'pentagon', 'hexagon', 'octagon', 'arrow-up', 'arrow-down', 'arrow-left', 'arrow-right', 'arrow-bar-up', 'arrow-wide',
    'hash', 'circle-open', 'square-dot', 'diamond-open-dot'}},
  l = {0.1, 10, 0.1, default = 1, label = 'Line width'},
  controls = 'abcdefgijkl',
  javascript_slider_events = {
    a = "a = a.trim(); mlCtrla.value = a; b = '(' + a + ') * cos(t)'; mlCtrlb.value = b; mlFx = to_jscript_expr(b); c = '(' + a + ') * sin(t)'; mlCtrlc.value = c; mlFy = to_jscript_expr(c);",
    b = "a = a.trim(); mlCtrla.value = a; b = '(' + a + ') * cos(t)'; mlCtrlb.value = b; mlFx = to_jscript_expr(b); c = '(' + a + ') * sin(t)'; mlCtrlc.value = c; mlFy = to_jscript_expr(c);",
    c = "a = a.trim(); mlCtrla.value = a; b = '(' + a + ') * cos(t)'; mlCtrlb.value = b; mlFx = to_jscript_expr(b); c = '(' + a + ') * sin(t)'; mlCtrlc.value = c; mlFy = to_jscript_expr(c);",
    d = "update_ranges(d, true);",
    e = "update_size(e);",
    f = "set_square_aspect_ratio(mlCtrlf.checked);",
    g = "show_axes(mlCtrlg.checked);",
    i = "change_color(mlCtrli.value);",
    j = "change_dash(mlCtrlj.value);",
    k = "change_symbol(mlCtrlk.value);",
    l = "change_width(mlCtrll.value);",
  },
  layout = {width = 450, height = 450, square = true, title = '<h3>Polar Curves: r = r(t)</h3>'},
  --enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true}}
}
animate(fstr, opts)
