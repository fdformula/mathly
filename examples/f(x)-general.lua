jcode = [[
  function displaytext() {
    const m = [
      'Tips: Click this area to show tips.',
      'Tips: Plot at most 5 functions.',
      'Tips: Add/delete // or -- and hit Enter to hide/show an extra curve.',
      "Tips: Animate an extra function? Use X as in x=[0,X] and x = [-X,X+pi].",
      "Tips: X is the x value of the present point being plotted for the main function.",
      "Tips: Higher resolution increases smoothness, but needs more computing power.",
      "Tips: Color can be <a href='https://www.w3schools.com/tags/ref_colornames.asp' target=_blank>the HTML name of a color or its hex code</a>.",
    ];
    if (mlAutoPlayq) return m[0];
    if (mlGlobal.length == 0) {mlGlobal.push(0); mlGlobal1.push(0);}
    mlGlobal[0]++; if (mlGlobal[0] > 100) mlGlobal[0] = 0;
    let first = mlGlobal[0] == 2 && mlGlobal1[0] == 0;
    if (first) mlGlobal1[0] = 1;
    return m[first? 0 : (mlGlobal[0] % m.length)]
  }
  mlEchoer = displaytext;

  function mlExtraWorkOnTraces() {
    function polar_trace(txt, color) {
      const hide = /^\s*(\/\/|--)/.test(txt); // commented in Lua/JavaScript
      if (hide)
        mlTraces.push({x:[0, 1], y:[0, 1], mode:"lines", visible:false});
      else {
        var v = txt.match(/\by\s*\(\s*x\s*\)\s*=\s*([^,]+)/)
        if (v) {
          const f = to_jscript_expr(v[1]);
          var xa = mlxMin, xb = mlxMax, xs = mlxStep, reso = mlResolution;
          v = txt.match(/\b(x|xrange)\s*=\s*\[\s*(.+)\s*,\s*(.+)\s*\]/);
          if (v) {
            xa = eval(to_jscript_expr(v[2])); xb = eval(to_jscript_expr(v[3])); reso = mlResolution;
            v = txt.match(/resolution\s*=\s*([+-]{0,1}\d+)/);
            if (v) reso = Math.max(20, Math.abs(Number(v[1])));
            xs = (xb - xa) / reso
          }

          v = txt.match(/\bcolor\s*=\s*([^,]+)/);
          var c;
          if (v)
            c = v[1];
          else {
            v = txt.match(/\bcolor\s*=\s*(#[^,\s]+)/);
            if (v) c = v[1]
          }
          if (c.length > 0) color = c.replace(/\s+/g, ' ').trim();
          var width = 2;
          v = txt.match(/\bwidth\s*=\s*[+-]{0,1}([\d]*\.{0,1}\d*)/);
          if (v) {width = Number(v[1]); if (width == 0) width = 2}

          const x = []; for (let i = xa; i <= xb; i += xs) x.push(i);
          mlTraces.push({x:x, y:x.map(x => eval(f)), mode:"lines", line:{simplify:false, color:color, width:width}, fill: 'none', visible:true})
        } else
  				alert("No y(x) is found.")
      }
    }
    // colors = {'#1f77b4', '#ff7f0e', '#2ca02c', '#d62728', '#9467bd', '#8c564b', '#e377c2', '#7f7f7f', '#bcbd22', '#17becf'}
    polar_trace(A, '#ff7f0e');
    polar_trace(B, '#2ca02c');
    polar_trace(C, '#d62728');
    polar_trace(D, '#9467bd');
  }
]]

fstr = '@(x) x^2'
opts = {
  xrange = {-6, 6}, yrange = {-36, 36}, p = { default = 1, stop = true },
  a = {textbox = true, default = 'x^2', label = 'f(x)'},
  A = {textbox = true, default = '-- y(x) = 8*cos(x), x = [-2*pi, X], color=red, width=2, resolution = 200', label = 'Function<sub>2</sub>'},
  B = {textbox = true, default = '// y(x) = sqrt(16 - x^2), x = [-abs(X), abs(X)], color=#7f7f7f, width=2, resolution = 100', label = 'Function<sub>3</sub>'},
  C = {textbox = true, default = '// y(x) = exp(x), x = [-4, 6], color=blue, width=2, resolution = 200', label = 'Function<sub>4</sub>'},
  D = {textbox = true, default = '// y(x) = 20*log(x), x = [0.001, abs(X)], color=orange, width=2, resolution = 200', label = 'Function<sub>5</sub>'},
  b = {textbox = true, default = 'xrange=[-6, 6], yrange=[-36, 36], resolution=500', label = 'Ranges'},
  c = {textbox = true, default = 'width=680, height=544', label = 'Size'},
  d = {checkbox = true, default = false, label = 'Square'},
  g = {checkbox = true, default = true, label = 'Axes'},
  i = {listbox = {
    'Color', 'Aquamarine', 'Black', 'Blue', 'Brown', 'Cyan', 'DarkBlue', 'Gray', 'Green', 'LightBlue',
    'Lime', 'Magenta', 'Maroon', 'Olive', 'Orange', 'Pink', 'Purple', 'Red', 'Silver', 'Yellow'}},
  j = {listbox = {'Line', 'solid', 'dot', 'dash', 'longdash', 'dashdot', 'longdashdot'}},
  k = {listbox = {
    'Symbol', 'circle', 'square', 'diamond', 'cross', 'x', 'star', 'triangle-up', 'triangle-down', 'triangle-left', 'triangle-right',
    'pentagon', 'hexagon', 'octagon', 'arrow-up', 'arrow-down', 'arrow-left', 'arrow-right', 'arrow-bar-up', 'arrow-wide',
    'hash', 'circle-open', 'square-dot', 'diamond-open-dot'}},
  l = {0.1, 10, 0.1, default = 1, label = 'Line width'},
  m = {checkbox = true, default = true, label = 'X ticks'},
  n = {checkbox = true, default = true, label = 'Y ticks'},
  u = {checkbox = true, default = true, label = 'X grids'},
  v = {checkbox = true, default = true, label = 'Y grids'},
  controls = 'gmnuvaABCDbcdijkl',
  javascript = jcode,
  javascript_slider_events = {
    a = "mlFy = to_jscript_expr(a);",
    b = "update_ranges(b, false, d);",
    c = "update_size(c);",
    d = "set_square_aspect_ratio(mlCtrld.checked);",
    g = "show_axes(mlCtrlg.checked);",
    i = "change_color(mlCtrli.value);",
    j = "change_dash(mlCtrlj.value);",
    k = "change_symbol(mlCtrlk.value);",
    l = "change_width(mlCtrll.value);",
    m = "show_xaxis_ticklabels(mlCtrlm.checked)",
    n = "show_yaxis_ticklabels(mlCtrln.checked)",
    u = "show_xgrid(mlCtrlu.checked)",
    v = "show_ygrid(mlCtrlv.checked)",
  },
  layout = {width = 680, height = 544, square = false, title = '<h3>Graph of y = f(x)</h3>'},
--  enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true}}
}
--animate(fstr, opts)
animate(fstr, opts)
