xmax = 2 * (2*pi*5)
opts = {
  t = {0, tostring(xmax) .. ' / r', 0.1, label = '&theta;'},
  r = {0.1, 5, 0.1, default = 3.6, label = 'Radius'},
  xrange = {-5.1, xmax}, yrange = {-0.1, 10.1},
  color = 'green',
  layout = {width = 600, height = 300},
  enhancements = {
    -- the order of objects matters. a later one can overwrite earlier ones.
    {x = '@(t) r*T + r*cos(t)', y = '@(t) r + r*sin(t)', t = {0, 2 * pi}, color = 'orange', width = 1},
    {x = 'r*T', y = 'r', point = true, color = 'orange', size = 4},
    {x = {'X', 'r*T'}, y = {'Y', 'r'}, line = true, color = 'orange', width = 1},
    {x = 'X', y = 'Y', point = true, color = 'red', size = 6}
  }
}
animate({'@(t) r * (t - sin(t)) + 0*p', '@(t) r * (1 - cos(t))'}, opts)
