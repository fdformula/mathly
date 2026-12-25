fstr = '@(x) x^2'
opts = {
  xrange = {-6, 6}, yrange = {-2, 36},
  a = {textbox = true, default = 'x^2', label = 'f(x)'},
  b = {textbox = true, default = 'xrange={-6, 6}, yrange={-2, 36}, resolution=500', label = 'Ranges'},
  c = {textbox = true, default = 'width=500, height=500', label = 'Size'},
  d = {checkbox = true, default = false, label = 'Square'},
  g = {checkbox = true, default = true, label = 'Axes'},
  i = {listbox = {
    '', 'Aquamarine', 'Black', 'Blue', 'Brown', 'Cyan', 'DarkBlue', 'Gray', 'Green', 'LightBlue',
    'Lime', 'Magenta', 'Maroon', 'Olive', 'Orange', 'Pink', 'Purple', 'Red', 'Silver', 'Yellow'}, label = 'Color'},
  controls = 'abcidg',
  javascript_slider_events = {
    a = "mlFy = to_jscript_expr(a);",
    b = "update_ranges(b, false);",
    c = "update_size(c);",
    d = "set_square_aspect_ratio(mlCtrld.checked);",
    g = "show_axes(mlCtrlg.checked);",
    i = "change_color(mlCtrli.value);",
  },
  layout = {width = 450, height = 450, square = false, title = '<h3>Graph of y = f(x)</h3>'},
--  enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true}}
}
--animate(fstr, opts)
manipulate(fstr, opts)
