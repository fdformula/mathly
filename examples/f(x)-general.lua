fstr = '@(x) x^2'
opts = {
  xrange = {-6, 6}, yrange = {-2, 36},
  a = {textbox = true, default = 'x^2', label = 'f(x)'},
  b = {textbox = true, default = 'xrange={-6, 6}, yrange={-2, 36}, resolution=500', label = 'Ranges'},
  c = {textbox = true, default = 'width=450, height=450', label = 'Size'},
  d = {checkbox = true, default = false, label = 'Square'},
  g = {checkbox = true, default = true, label = 'Axes'},
  i = {listbox = {
    'Color', 'Aquamarine', 'Black', 'Blue', 'Brown', 'Cyan', 'DarkBlue', 'Gray', 'Green', 'LightBlue',
    'Lime', 'Magenta', 'Maroon', 'Olive', 'Orange', 'Pink', 'Purple', 'Red', 'Silver', 'Yellow'}},
  j = {listbox = {'Line', 'solid', 'dot', 'dash', 'longdash', 'dashdot', 'longdashdot'}},
  k = {listbox = {
    'Symbol', 'circle', 'square', 'diamond', 'cross', 'x', 'star', 'triangle-up', 'triangle-down', 'triangle-left', 'triangle-right',
    'pentagon', 'hexagon', 'octagon', 'arrow-up', 'arrow-down', 'arrow-left', 'arrow-right', 'arrow-bar-up', 'arrow-wide',
    'hash', 'circle-open', 'square-dot', 'diamond-open-dot'}},
  l = {0.1, 10, 0.1, default = 1, label = 'Line width'},
  controls = 'abcdgijkl',
  javascript_slider_events = {
    a = "mlFy = to_jscript_expr(a);",
    b = "update_ranges(b, false);",
    c = "update_size(c);",
    d = "set_square_aspect_ratio(mlCtrld.checked);",
    g = "show_axes(mlCtrlg.checked);",
    i = "change_color(mlCtrli.value);",
    j = "change_dash(mlCtrlj.value);",
    k = "change_symbol(mlCtrlk.value);",
    l = "change_width(mlCtrll.value);",
  },
  layout = {width = 450, height = 450, square = false, title = '<h3>Graph of y = f(x)</h3>'},
--  enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true}}
}
--animate(fstr, opts)
manipulate(fstr, opts)
