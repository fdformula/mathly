jcode = [[
  function displaytext() {
    const m = [
      'Tips: Click this area to show tips.',
      'Tips: Plot at most 5 curves.',
      'Tips: Add/delete // or -- and hit Enter to hide/show an extra curve.',
      "Tips: Animate an extra curve? Use T, X or Y like t=[0,T], t = [-T,T+pi], and t=[0,X].",
      "Tips: T (X, or Y) is the t (x or y) value of the point being plotted on the main curve.",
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
        mlTraces.push({x:[0, 1], y:[0, 1], mode:"lines", visible:false})
      else {
        var v = txt.match(/\br\s*\(\s*t\s*\)\s*=\s*([^,]+)/)
        if (v) {
          const str = '(' + to_jscript_expr(v[1]) + ')*';
          const fx = str + 'Math.cos(t)', fy = str + 'Math.sin(t)';
          var ta = mltMin, tb = mltMax, ts = mltStep, reso = mlResolution;
          v = txt.match(/\b(t|trange)\s*=\s*\[\s*(.+)\s*,\s*(.+)\s*\]/);
          if (v) {
            ta = eval(to_jscript_expr(v[2])); tb = eval(to_jscript_expr(v[3])); reso = mlResolution;
            v = txt.match(/resolution\s*=\s*([+-]{0,1}\d+)/);
            if (v) reso = Math.abs(Number(v[1]));
            ts = (tb - ta) / reso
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

          const t = []; for (let i = ta; i <= tb; i += ts) t.push(i);
          mlTraces.push({x:t.map(t => eval(fx)), y:t.map(t => eval(fy)), mode:"lines", line:{simplify:false, color:color, width:width}, fill: 'none', visible:true})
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
  A = {textbox = true, default = '// r(t) = 2*cos(3*t) + 1, t = [0, T], color=red, width=2, resolution = 200', label = 'Polar curve<sub>2</sub>'},
  B = {textbox = true, default = '// r(t) = 2*cos(3*t) + 2, t = [0, 2*pi], color=#7f7f7f, width=2, resolution = 200', label = 'Polar curve<sub>3</sub>'},
  C = {textbox = true, default = '-- r(t) = 2*cos(3*t) + 3, t = [-T, T], color=blue, width=2, resolution = 200', label = 'Polar curve<sub>4</sub>'},
  D = {textbox = true, default = '// r(t) = 2*cos(3*t) + 4, t = [0, T+pi], color=orange, width=2, resolution = 200', label = 'Polar curve<sub>5</sub>'},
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
  m = {checkbox = true, default = true, label = 'X ticks'},
  n = {checkbox = true, default = true, label = 'Y ticks'},
  u = {checkbox = true, default = true, label = 'X grids'},
  v = {checkbox = true, default = true, label = 'Y grids'},
  controls = 'gmnuvaABCDdefijkl',
  javascript = jcode,
  javascript_slider_events = {
    a = "a = a.trim(); mlCtrla.value = a; mlFx = to_jscript_expr('(' + a + ') * cos(t)'); mlFy = to_jscript_expr('(' + a + ') * sin(t)')",
    d = "update_ranges(d, true, f)",
    e = "update_size(e)",
    f = "set_square_aspect_ratio(mlCtrlf.checked)",
    g = "show_axes(mlCtrlg.checked)",
    i = "change_color(mlCtrli.value)",
    j = "change_dash(mlCtrlj.value)",
    k = "change_symbol(mlCtrlk.value)",
    l = "change_width(mlCtrll.value)",
    m = "show_xaxis_ticklabels(mlCtrlm.checked)",
    n = "show_yaxis_ticklabels(mlCtrln.checked)",
    u = "show_xgrid(mlCtrlu.checked)",
    v = "show_ygrid(mlCtrlv.checked)",
  },
  layout = {width = 680, height = 544, square = true, title = '<h3>Polar Curves: r = r(t)</h3>'},
  --enhancements = {{x = 'X', y = 'Y', color = 'red', size = 10, point = true},{x='@(t) t', y='@(t) t^2', t={0,2}}}
}
animate(fstr, opts)
