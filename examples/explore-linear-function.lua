jcode = [[
  function displaytext() { // dynamically show the function
    let op1 = '-', op2 = '+', h1 = h, k1 = k, x = 'x', t = '', ax = ''
    if (h < 0) { op1 = '+'; h1 = -h; }
    if (k < 0) { op2 = '-'; k1 = -k; }
    if (h != 0) { x = '(x ' + op1 + ' ' + h1 + ')'; }
    if (k != 0) { t = op2 + ' ' + k1; }
    if (a != 0) {
      ax = '' + ((a == 1)? '' : ((a == -1)? '-' : a)) + x + ' ';
    } else {
      t = k;
    }
    const y = Math.round((a*(0 - h) + k) * 100) / 100
    return 'y = ' + ax + t + ((a == 0)? '' : ' or y = ' + a + 'x' + ((y == 0)? '' : (((y < 0)? ' - ' : ' + ') + Math.abs(y))));
  }
]]
fstr = '@(x) a * (x - h) + k'
opts = {
  a = {-15, 15, 0.01, default = 3, label = 'k'}, h = {-15, 15, 0.5, default = 1, label = 'x<sub>0</sub>'}, k = {-15, 15, default = 0, label = 'y<sub>0</sub>'},
  xrange = {-15, 15}, yrange = {-15, 15},
  javascript = jcode,
  layout = {
    width = 500, height = 600, square = true,
    title = "<em>y = k</em> (<em>x - x<sub>0</sub></em>) + <em>y<sub>0</sub></em>"
  },
  enhancements = {
    {x = 'h', y = 'k', point = true, color = 'red', size = 10},
    {x = '0', y = 'a*(0 - h) + k', point = true, color = 'blue', size = 10},
    {x = 8, y = -14, text = '!"The line passes through (" + h + ", " + k + ") with "', size = 8},
    {x = 7.8, y = -15.5, text = '!"slope " + a + " and y-intercept (0, " + (a*(0 - h) + k).toFixed(2) + ")."', size = 8}
  }
}
manipulate(fstr, opts)