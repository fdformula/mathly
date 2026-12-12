-- Animating the double integral of f(x, y) over [a, b] x [c, d]
-- by David Wang, dwang@liberty.edu, October 2025

mathly = require('mathly')

jcode = [[
  function f(x, y) { return 16 - x*x - 2*y*y; }
  let a = 0, b = 2, c = 0, d = 2;

  function plotgrids(hx, hy) {
    let x = a, y = c;
    for (i = 0; i <= m; i++) {
      mthlyTraces.push({ x: [x, x], y: [c, d], mode: 'lines', line: { color: 'green', width: 1  } });
      x += hx;
    }
    for (i = 0; i <= n; i++) {
      mthlyTraces.push({ x: [a, b], y: [y, y], mode: 'lines', line: { color: 'green', width: 1  } });
      y += hy;
    }
  }
  function sum() {
    let hx = (b - a) / m, hy = (d - c) / n;
    let randq = false;
    plotgrids(hx, hy);
    var x, ystart, s = 0;
    if (O == 1) {
      x = a + hx / 2; ystart = c + hy / 2;
    } else if (O == 2) {
      x = a; ystart = c;
    } else if (O == 3) {
      x = a; ystart = c + hy;
    } else if (O == 4) {
      x = a + hx; ystart = c;
    } else if (O == 5) {
      x = a + hx; ystart = c + hy;
    } else {
      randq = true;
    }

    if (randq) {
      x = a;
      for (i = 0; i < m; i++) {
        y = c;
        for (j = 0; j < n; j++ ) {
          let X = x + hx * Math.random(), Y = y + hy * Math.random();
          mthlyTraces.push({ x: [X], y: [Y], mode: 'markers', marker: { color: 'red', size: 6  } });
          s += f(X, Y);
          y += hy;
        }
        x += hx;
      }
    } else {
      for (i = 1; i <= m; i++) {
        let y = ystart;
        for (j = 1; j <= n; j++) {
          mthlyTraces.push({ x: [x], y: [y], mode: 'markers', marker: { color: 'red', size: 6  } });
          s += f(x, y);
          y += hy;
        }
        x += hx;
      }
    }

    // plot enough extra objects outside the graph so that no old traces will stay - ugly, but works!
    x = mthlyxMax + 1;
    for (i = 0; i < mthlymMax; i++) {
      y = mthlyyMax + 1
      for (j = 0; j < mthlynMax; j++) {
        mthlyTraces.push({ x: [x], y: [y], mode: 'markers'});
        y += hy;
      }
      x += hx;
    }
    return s * hx * hy;
  }

  function displaytext() { const s = sum(); return s + ' (Exact value: 48)'; }
]]

fstr = '@(x) mthlyyMax + 5' -- any curve outside of the graph
opts = {
  m = {1, 32, 1, default = 8, label = 'X Subintervals'},
  n = {1, 32, 1, default = 8, label = 'Y Subintervals'},
  O = {listbox = {"Midpoints", "Left down endpoints", "Left up endpoints", "Right down endpoints", "Right up endpoints", "Random points"}, default = 1, label = 'Method'},
  xrange = {0, 2.1}, yrange = {-0.05, 2.1},
  controls = 'Omn', javascript = jcode,
  layout = {
    width = 640, height = 640, square = true,
    title = '<font size=4>Double integral of f(x, y) = 16 - x<sup>2</sup> - 2y<sup>2</sup> over [0, 2] &times; [0, 2]</font>' }
}
manipulate(fstr, opts)
