jscode = [[
  function displaytext() { const v = (n + 1)**k; return (n + 1 == 10 || v < 100)? '' : '' + v.toExponential(2); }
]]

fstr = {'@(t) 9999', '@(t) 9999'} -- out of canvas
opts = {
  t = {0, 100, 0.01}, xrange = {0, 100}, width = 1,
  n = {listbox = {2, 3, 4, 5, 6, 7, 8, 9, 10}, default = 1, label = 'n'}, k = {1, 100, default = 1, label = 'k'},
  controls = 'nk',
  javascript = jscode,
  layout = {
    width = 600, height = 300, square = false, title = '<h3>Exploring n<sup>k</sup></h3>',
    xaxis = { showgrid = false, zeroline = false, showticklabels = false },
    yaxis = { showgrid = false, zeroline = false, showticklabels = false }
  },
  enhancements = { -- data and functions to be converted to JavaScript code by MathLua
    {x = 50, y = 64, text = '!!"" + (n + 1) + "<sup>" + k + "</sub>=" + ((n + 1)^k)', color = 'red', size = 20}
  }
}
manipulate(fstr, opts)