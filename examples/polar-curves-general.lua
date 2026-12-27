jcode = [[
  function displaytext() {
    const m = [
      'Plot at most 5 curves. Add/delete // or -- and hit Enter to hide/show an extra curve.',
      "Animate an extra curve? Use T, X or Y like t=[0,T], t = [-T,T+pi], and t=[0,X].",
      "T (X, or Y) is the t (x or y) value of the point being plotted on the main curve.",
      "Higher resolution increases smoothness, but needs more computing power."
    ];
    if (mlAutoPlayq) return m[0];
    if (mlGlobal.length == 0) {mlGlobal.push(0); mlGlobal1.push(0);}
    mlGlobal[0]++; if (mlGlobal[0] > 100) mlGlobal[0] = 0;
    let first = mlGlobal[0] == 2 && mlGlobal1[0] == 0;
    if (first) mlGlobal1[0] = 1;
    return m[first? 0 : (mlGlobal[0] % m.length)]
  }
  function mlExtraTraces() {
    function polar_trace(txt, color) {
      const hide = /^\s*(\/\/|--)/.test(txt); // commented in Lua/JavaScript
      if (hide) {
        const x = [0, 1, 2];
        mlTraces.push({x:[0, 1], y:[0, 1], mode:"lines", visible:false})
      } else {
        var val = txt.match(/\br\s*\(\s*t\s*\)\s*=\s*([^,]+)/)
        if (val) {
          const str = '(' + to_jscript_expr(val[1]) + ')*';
          const fx = str + 'Math.cos(t)', fy = str + 'Math.sin(t)';
          var ta = mltMin, tb = mltMax, ts = mltStep, reso = mlResolution;
          val = txt.match(/\b(t|trange)\s*=\s*\[\s*(.+)\s*,\s*(.+)\s*\]/);
          if (val) {
            ta = eval(to_jscript_expr(val[2])); tb = eval(to_jscript_expr(val[3])); reso = mlResolution;
            val = txt.match(/resolution\s*=\s*([+-]{0,1}\d+)/);
            if (val) reso = Math.abs(Number(val[1]));
            ts = (tb - ta) / reso
          }
          const t = []; for (let i = ta; i < tb; i += ts) t.push(i);
          mlTraces.push({x:t.map(t => eval(fx)), y:t.map(t => eval(fy)), mode:"lines", line:{simplify:false, color:color}, fill: 'none', visible:true})
        } else
  				alert("No polar function r(t) is found.")
      }
    }
    // colors = {'#1f77b4', '#ff7f0e', '#2ca02c', '#d62728', '#9467bd', '#8c564b', '#e377c2', '#7f7f7f', '#bcbd22', '#17becf'}
    polar_trace(A, '#ff7f0e');
    polar_trace(B, '#2ca02c');
    polar_trace(C, '#d62728');
    polar_trace(D, '#9467bd');
  }
]]

fstr = {'@(t) 2*cos(3*t)*cos(t)', '@(t) 2*cos(3*t)*sin(t)'}
opts = {
  t = {0, 2*pi}, p = { default = 1, stop = true },
  xrange = {-6, 6}, yrange = {-6, 6}, resolution=5000,
  a = {textbox = true, default = '2*cos(3*t)', label = 'r(t)'},
  A = {textbox = true, default = '// r(t) = 2*cos(3*t) + 1, t = [0, T], resolution = 200', label = 'Polar curve<sub>2</sub>'},
  B = {textbox = true, default = '// r(t) = 2*cos(3*t) + 2, t = [0, 2*pi], resolution = 200', label = 'Polar curve<sub>3</sub>'},
  C = {textbox = true, default = '-- r(t) = 2*cos(3*t) + 3, t = [-T, T], resolution = 200', label = 'Polar curve<sub>4</sub>'},
  D = {textbox = true, default = '// r(t) = 2*cos(3*t) + 4, t = [0, T+pi], resolution = 200', label = 'Polar curve<sub>5</sub>'},
  d = {textbox = true, default = 'trange=[0, 2*pi], xrange=[-6, 6], yrange=[-6, 6], resolution=500', label = 'Ranges'},
  e = {textbox = true, default = 'width=680, height=544', label = 'Size'},
  f = {checkbox = true, default = true, label = 'Square'},
  g = {checkbox = true, default = true, label = 'Axes'},
  i = {listbox = {
    'Color', 'Aquamarine', 'Black', 'Blue', 'Brown', 'Cyan', 'DarkBlue', 'Gray', 'Green', 'LightBlue',
    'Lime', 'Magenta', 'Maroon', 'Olive', 'Orange', 'Pink', 'Purple', 'Red', 'Silver', 'Yellow'}, label = 'Color'},
  j = {listbox = {'Line', 'solid', 'dot', 'dash', 'longdash', 'dashdot', 'longdashdot'}},
  k = {listbox = {
    'Symbol', 'circle', 'square', 'diamond', 'cross', 'x', 'star', 'triangle-up', 'triangle-down', 'triangle-left', 'triangle-right',
    'pentagon', 'hexagon', 'octagon', 'arrow-up', 'arrow-down', 'arrow-left', 'arrow-right', 'arrow-bar-up', 'arrow-wide',
    'hash', 'circle-open', 'square-dot', 'diamond-open-dot'}},
  l = {0.1, 10, 0.1, default = 1, label = 'Line width'},
  controls = 'aABCDdefgijkl',
  javascript = jcode,
  javascript_slider_events = {
    a = "a = a.trim(); mlCtrla.value = a; mlFx = to_jscript_expr('(' + a + ') * cos(t)'); mlFy = to_jscript_expr('(' + a + ') * sin(t)')",
    d = "update_ranges(d, true)",
    e = "update_size(e)",
    f = "set_square_aspect_ratio(mlCtrlf.checked)",
    g = "show_axes(mlCtrlg.checked)",
    i = "change_color(mlCtrli.value)",
    j = "change_dash(mlCtrlj.value)",
    k = "change_symbol(mlCtrlk.value)",
    l = "change_width(mlCtrll.value)",
  },
  layout = {width = 680, height = 544, square = true, title = '<h3>Polar Curves: r = r(t)</h3>'},
  --enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true},{x='@(t) t', y='@(t) t^2', t={0,2}}}
}
animate(fstr, opts)
