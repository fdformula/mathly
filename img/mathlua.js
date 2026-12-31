//
// Subroutines developed for 'animate' and 'manipulate' of MathLua
// by David Wang, dwang@liberty.edu, on 12/25/2026 Friday
//

// convert an ordinary math expression string s to its JavaScript version with
// **, sin, exp, pi, etc. translated to ^, Math.sin, and Math.PI, respectively
function to_jscript_expr(s) {
  var p = [
    ["\\^", "**"],
    ["asin", "ArcS"], ["acos", "ArcC"], ["atan", "ArcT"],
    ["arcsin", "ArcS"], ["arccos", "ArcC"], ["arctan", "ArcT"],
    "abs", "sin", "cos", "tan", "ceil", "exp", "floor", "log", "max", "min",
    "pow", "random", "round", "sqrt", "trunc",
    ["phi", "1.6180339887499"], ["eps", "Number.EPSILON"], ["pi", "Math.PI"],
    ["ArcS", "Math.asin"], ["ArcC", "Math.acos"], ["ArcT", "Math.atan"]
  ];
  for (let i = 0; i < p.length; i++) {
    var r, n;
    if (typeof p[i] === 'string') {
      r = new RegExp(p[i], 'g');
      n = "Math." + p[i]
    } else {
      r = new RegExp(p[i][0], 'g');
      n = p[i][1]
    }
    s = s.replaceAll(r, n)
  }
  return s
}

// set square aspect ratio. MathLua: b is a boolean value of a checkbox
function set_square_aspect_ratio(b) {
  var v = {'xaxis.range':[mlxMin, mlxMax]};
  if (b)
    v = {...v, 'yaxis.scaleanchor':'x', 'yaxis.scaleratio':1};
  else
    v = {...v, 'yaxis.range':[mlyMin, mlyMax], 'yaxis.scaleanchor':null, 'yaxis.scaleanchor':null};
  Plotly.relayout(mlDiv, v)
}

// set new ranges of t, x, and/or y. LuaMath: s is the text entered by users in a textbox
// input format: ... xrange = [ -10, 10 ] ... yrange = [ -1, 1 ] ... t = [ 0, 2*pi ] ...
function update_ranges(s, tq, square = false) { // s: text in a textbox; tq? parametric_curve : y=f(x)
  var v = s.match(/(x|xrange)\s*=\s*\[\s*(.+?)\s*,\s*(.+?)\s*\]/), q = 0;
  if (v) {
    v[2] = Number(v[2]); v[3] = Number(v[3]);
    if (mlxMin != v[2]) {mlxMin = v[2]; q = 1}
    if (mlxMax != v[3]) {mlxMax = v[3]; q = 1}
    if (q == 1) mlLayout.xaxis = {range: [mlxMin, mlxMax]}
  }
  v = s.match(/(y|yrange)\s*=\s*\[\s*(.+?)\s*,\s*(.+?)\s*\]/);
  if (v) {
    v[2] = Number(v[2]); v[3] = Number(v[3]);
    if (mlyMin != v[2]) {mlyMin = v[2]; q = 1}
    if (mlyMax != v[3]) {mlyMax = v[3]; q = 1}
    if (q == 1) mlLayout.yaxis = {range: [mlyMin, mlyMax]}
  }
  if (tq) {
    v = s.match(/(t|trange)\s*=\s*\[\s*(.+?)\s*,\s*(.+?)\s*\]/);
    if (v) {
      let a = to_jscript_expr(v[2]), b = to_jscript_expr(v[3]);
      mltMin = eval(a); mltMax = eval(b)
    }
  }
  v = s.match(/resolution\s*=\s*([+-]{0,1}[\d]+)/);
  if (v) {
    v = Math.max(500, Math.abs(Number(v[1])));
    if (v != mlResolution) {mlResolution = v; q = 1}
  }
  mlxStep = (mlxMax - mlxMin) / mlResolution; mltStep = (mltMax - mltMin) / mlResolution;
  if (q == 0) return;
  Plotly.relayout(mlDiv, mlLayout);
  set_square_aspect_ratio(square);
}

// set new canvas size. MathLua: s is the text entered by users in a textbox
// input format: ... width = 320 ... height = 400 ...
function update_size(s) {
  var v = s.match(/\b(w|width)\s*=\s*([+-]{0,1}[\d]+)/), q = 0;
  if (v) {v = Math.max(200, Math.abs(Number(v[2]))); if (v != mlWidth) mlWidth = v; q = 1}
  v = s.match(/\b(h|height)\s*=\s*([+-]{0,1}[\d]+)/);
  if (v) {v = Math.max(200, Math.abs(Number(v[2]))); if (v != mlHeight) mlHeight = v; q = 1}
  if (q == 0) return;
  Plotly.relayout(mlDiv, {width:mlWidth, height:mlHeight})
}

// show, if b = true, or hide axes. MathLua: b is a boolean value of a checkbox
function show_axes(b) {
  Plotly.relayout(mlDiv, {'xaxis.visible':b, 'yaxis.visible':b})
}

// show, if b = true, or hide x-axis tick labels . MathLua: b is a boolean value of a checkbox
function show_xaxis_ticklabels(b) {
  Plotly.relayout(mlDiv, {'xaxis.showticklabels':b})
}

// show, if b = true, or hide y-axis tick labels . MathLua: b is a boolean value of a checkbox
function show_yaxis_ticklabels(b) {
  Plotly.relayout(mlDiv, {'yaxis.showticklabels':b})
}

// show, if b = true, or hide x-axis grids . MathLua: b is a boolean value of a checkbox
function show_xgrid(b) {
  Plotly.relayout(mlDiv, {'xaxis.showgrid':b})
}

// show, if b = true, or hide y-axis grids . MathLua: b is a boolean value of a checkbox
function show_ygrid(b) {
  Plotly.relayout(mlDiv, {'yaxis.showgrid':b})
}

// change the color of the nth (default: first) trace/curve to a slected one, usually on a listbox
function change_color(i, n = 0) {
  const color = [
    ' ', 'Aquamarine', 'Black', 'Blue', 'Brown', 'Cyan', 'DarkBlue', 'Gray', 'Green', 'LightBlue',
    'Lime', 'Magenta', 'Maroon', 'Olive', 'Orange', 'Pink', 'Purple', 'Red', 'Silver', 'Yellow'];
  if (i > 1) Plotly.restyle(mlDiv, {'line.color':color[i - 1]}, [n])
}

function change_dash(i, n = 0) {
  let dash = ['Line', 'solid', 'dot', 'dash', 'longdash', 'dashdot', 'longdashdot'];
  if (i > 1) Plotly.restyle(mlDiv, {'line.dash':dash[i - 1]}, [n])
}

function change_symbol(i, n = 0) {
  let symbols = [
    'Symbol', 'circle', 'square', 'diamond', 'cross', 'x', 'star', 'triangle-up', 'triangle-down', 'triangle-left',
    'triangle-right', 'pentagon', 'hexagon', 'octagon', 'arrow-up', 'arrow-down', 'arrow-left', 'arrow-right',
    'arrow-bar-up', 'arrow-wide', 'hash', 'circle-open', 'square-dot', 'diamond-open-dot'];
  if (i == 1) mlMode = 'lines'; else mlMode = 'lines+markers';
  if (i > 1) Plotly.restyle(mlDiv, {'marker.symbol':symbols[i - 1], 'mode': mlMode}, [n])
}

function change_width(w, n = 0) {
  Plotly.restyle(mlDiv, {'line.width':w}, [n])
}

