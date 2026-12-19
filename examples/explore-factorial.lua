jscode = [[
function factorial(n) {
  let v = 1;
  for (let i = 2; i <= n; i++) { v *= i; }
  return v;
}

function displaytext() { const v = factorial(n); return (v < 100)? '' : '' + v.toExponential(2); }
]]

fstr = {'@(t) 9999', '@(t) 9999'} -- out of canvas
opts = {
  t = {0, 100, 0.01}, xrange = {0, 100}, width = 1,
  n = {1, 100, default = 1, label = 'n'},
  controls = 'n',
  javascript = jscode,
  layout = {
    width = 600, height = 300, square = false, title = '<h3>Exploring n!</h3>',
    xaxis = { showgrid = false, zeroline = false, showticklabels = false },
    yaxis = { showgrid = false, zeroline = false, showticklabels = false }
  },
  enhancements = { -- data and functions to be converted to JavaScript code by MathLua
    {x = 50, y = 64, text = '!!"" + n + "!=" + factorial(n)', color = 'red', size = 20}
  }
}
manipulate(fstr, opts)