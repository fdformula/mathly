fstr = {'@(t) t', '@(t) t^2'}
opts = {
  t = {-6, 6, label = 't'}, xrange = {-6, 6}, yrange = {-1, 36}, p = { default = 1, stop = true },
  a = {textbox = true, default = 't', label = 'x(t)'},
  b = {textbox = true, default = 't^2', label = 'y(t)'},
  c = {textbox = true, default = 'trange={-6, 6}, xrange={-6, 6}, yrange={-40, 40}, resolution=500', label = 'Ranges'},
  d = {textbox = true, default = 'width=450, height=450', label = 'Size'},
  e = {checkbox = true, default = false, label = 'Square'},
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
  controls = 'abcdegijkl',
  javascript_slider_events = {
    a = "mlFx = to_jscript_expr(a);",
    b = "mlFy = to_jscript_expr(b);",
    c = "update_ranges(c, true);",
    d = "update_size(d);",
    e = "set_square_aspect_ratio(mlCtrle.checked);",
    g = "show_axes(mlCtrlg.checked);",
    i = "change_color(mlCtrli.value);",
    j = "change_dash(mlCtrlj.value);",
    k = "change_symbol(mlCtrlk.value);",
    l = "change_width(mlCtrll.value);",
  },
  layout = {width = 450, height = 450, square = false, title = '<h3>Parametric curve: x = x(t), y = y(t)</h3>'},
--  enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true}}
}
animate(fstr, opts)
