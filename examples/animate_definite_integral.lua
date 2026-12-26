-- Animating the definite integral of f(x) on [a, b]
-- by David Wang, dwang@liberty.edu, October 2025

mathly = require('mathly')

jscode = [[
  function f(x) { return 1 - x*x; }
  const a = 0, b = 1;

  const style = { 'color': 'grey', 'width': 1};
  function sum() {
    var x1 = a, x, randq = false, s = 0, h = (b - a) / N, trapzq = false, f1, f2;
    if (O == 2) {
      x = a;
    } else if (O == 3) {
      x = a + h;
    } else if (O == 1 || O == 4) {
      x = a + h/2;
    } else if (O == 5) {
      randq = true;
      x = a + h * Math.random();
    } else {
      x = a; f1 = f(x1);
      trapzq = true;
    }
    for (let i = 0; i < N; i++) {
      const x2 = x1 + h, fx = f(x);
      if (trapzq) {
        f2 = f(x2);
        mlTraces.push({x: [x1, x1], y: [0, f1], mode: 'lines', line: style});
        mlTraces.push({x: [x1, x2], y: [f1, f2], mode: 'lines', line: style});
        mlTraces.push({x: [x2, x2], y: [f2, 0], mode: 'lines', line: style});
        mlTraces.push({x: [x1], y: [0], mode: 'markers', marker: { color: 'red', size: 6}});
        mlTraces.push({x: [x2], y: [0], mode: 'markers', marker: { color: 'red', size: 6}});
        if (i < N - 1) { s += f2; }
        f1 = f2;
      } else {
        mlTraces.push({x: [x1, x1], y: [0, fx], mode: 'lines', line: style});
        mlTraces.push({x: [x1, x2], y: [fx, fx], mode: 'lines', line: style});
        mlTraces.push({x: [x2, x2], y: [fx, 0], mode: 'lines', line: style});
        mlTraces.push({x: [x, x], y: [0, fx], mode: 'lines', line: { color: 'grey', width: 0.3}}); // dash: 'dot'
        mlTraces.push({x: [x], y: [0], mode: 'markers', marker: { color: 'red', size: 6}});
        s += fx;
      }
      x1 = x2;
      if (randq) { x = x1 + h * Math.random(); } else { x = x + h; }
    }

    // plot enough extra objects outside the graph so that no old traces will stay - ugly, but works!
    x = mlxMax + 5;
    for (i = 0; i < mlNMax * 5; i++) {
      mlTraces.push({ x: [x], y: [mlyMax + 5], mode: 'markers'});
      x += h;
    }

    if (trapzq) { s += (f(a) + f2) / 2; }
    return s * h;
  }
  function displaytext() { const s = sum(); return '' + s + ' (Exact value: 2/3 or 0.6666666666666667)'; }
]]

MaxN = 50 -- max number of subintervals
fstr = '@(x) 1 - x^2'
opts = {
  N = {1, MaxN, 1, default = 12, label = 'Subintervals'},
  O = {listbox = {'Method', 'Left endpoint', 'Right endpoint', 'Midpoint', 'Random point', 'Trapezoidal'}, default = 1},
  controls = 'ON',
  xrange = {-0.1, 1.1}, yrange = {-0.1, 1.12},
  javascript = jscode,
  layout = {
    width = 640, height = 640, square = true,
    title = "<h3>Animating the integral of f(x) = 1 - x<sup>2</sup> on [0, 1]</h3>",
    xaxis = { showgrid = false }, yaxis = { showgrid = false }
  }
}
manipulate(fstr, opts)
