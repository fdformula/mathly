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
    '', 'Aquamarine', 'Black', 'Blue', 'Brown', 'Cyan', 'DarkBlue', 'Gray', 'Green', 'LightBlue',
    'Lime', 'Magenta', 'Maroon', 'Olive', 'Orange', 'Pink', 'Purple', 'Red', 'Silver', 'Yellow'}, label = 'Color'},
  controls = 'abcdeifg',
  javascript_slider_events = {
    a = "a = a.trim(); mlCtrla.value = a; b = '(' + a + ') * cos(t)'; mlCtrlb.value = b; mlFx = to_jscript_expr(b); c = '(' + a + ') * sin(t)'; mlCtrlc.value = c; mlFy = to_jscript_expr(c);",
    b = "a = a.trim(); mlCtrla.value = a; b = '(' + a + ') * cos(t)'; mlCtrlb.value = b; mlFx = to_jscript_expr(b); c = '(' + a + ') * sin(t)'; mlCtrlc.value = c; mlFy = to_jscript_expr(c);",
    c = "a = a.trim(); mlCtrla.value = a; b = '(' + a + ') * cos(t)'; mlCtrlb.value = b; mlFx = to_jscript_expr(b); c = '(' + a + ') * sin(t)'; mlCtrlc.value = c; mlFy = to_jscript_expr(c);",
    d = "update_ranges(d, true);",
    e = "update_size(e);",
    f = "set_square_aspect_ratio(mlCtrlf.checked);",
    g = "show_axes(mlCtrlg.checked);",
    i = "change_color(mlCtrli.value);",
  },
  layout = {width = 450, height = 450, square = true, title = '<h3>Polar Curves: r = r(t)</h3>'},
  --enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true}}
}
animate(fstr, opts)
