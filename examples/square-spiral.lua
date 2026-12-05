opts = {
  t = {0, '2*k*pi'}, color = 'deepblue',
  k = {1, 2500, default = 365},
  xrange = {-1, 1}, yrange = {-1, 1}, resolution = 4000,
  layout = {
    square = true, width = 500, height = 500,
    xaxis = { visible = false }, yaxis = { visible = false },
    title = 'Square Spiral'
  }
}
-- https://mathstud.io/documentation/?entry=scripts-square-spiral
manipulate({'@(t) (.99)^t*cos(2*pi^2*t) + (k-k)', '@(t) (.99)^t*sin(2*pi^2*t)'}, opts)
-- + (k-k) or + 0*k? help the parser of animate/manipulate recognize a control, k
