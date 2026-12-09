require 'mathly'

jscode = [[
  function displaytext() {
    var s = 'y = ';
    if (a == 0) { return 'The tangent line: y = 0' }
    s = s + (2*a) + '(x '
    if (a > 0) {
      s = s + '- ' + (a)
    } else {
      s = s + '+ ' + (-a)
    }
    s = s + ') + ' + (Math.round(a*a*100)/100)
    return 'The tangent line: ' + s;
  }
]]
opts = {
  a = {-2.9, 2.9, 0.1, default = -2, label = 'x'},
  color = 'orange',
  xrange = {-3, 3}, yrange = {-0.3, 9},
  javascript = jscode,
  layout = {width = 600, height = 400, square = false, title = '<h3>Exploring tangent lines: y = x<sup>2</sup></h3>'},
  enhancements = {
    {x = '@(t) t', y = '@(t) t^2', t = {-3, 3}, width = 2, color = 'green'},
    {x = 'a', y = 'a^2', point = true, size = 10, color = 'red'}
  }
}
manipulate('@(x) a^2 + (2*a)*(x - a)', opts)
