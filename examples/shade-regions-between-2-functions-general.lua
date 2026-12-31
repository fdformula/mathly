-- Designed especially for teaching calculus by David Wang, dwang@liberty.edu, on 12/29/2026
jcode = [[
  function displaytext() {
    const msg = [
      'Tips: Click this area to show tips.',
      'Tips: This app shades at most 3 regions.',
      'Tips: Add/delete // or -- and hit Enter to unshade/shade a region.',
      'Tips: Each function must be defined/entered as y(x) = ...',
      "Tips: Higher resolution increases smoothness, but needs more computing power.",
      "Tips: Color can be <a href='https://www.w3schools.com/tags/ref_colornames.asp' target=_blank>the HTML name of a color or its hex code</a>.",
      "Tips: There are at most 18 labels. Each is of the format: txt@(a,b)@size=9@color=red.",
      "Tips: Label B@(a,b)@size=9@color=red places a red B centered at (a,b) with font size 9.",
      "Tips: In the format of a label, @size and @color are optional.",
      "Tips: With labels, @size and @color default to 10 and black, respectively.",
      "Tips: Point red@(a,b) places a red point at (a,b). There are at most 18 points.",
    ];
    if (mlGlobal.length == 0) {mlGlobal.push(0); mlGlobal1.push(0);}
    mlGlobal[0]++; if (mlGlobal[0] > 100) mlGlobal[0] = 0;
    let first = mlGlobal[0] == 2 && mlGlobal1[0] == 0;
    if (first) mlGlobal1[0] = 1;
    return msg[first? 0 : (mlGlobal[0] % msg.length)]
  }
  mlEchoer = displaytext;

  function curve(txt, color, width = 2) {
    var v = txt.match(/\bcolor\s*=\s*([^,;]+)/); // color, width, resolution
    var c = color, reso = mlResolution, fx;
    if (v)
      c = v[1];
    else {
      v = txt.match(/\bcolor\s*=\s*(#[^,;\s]+)/);
      if (v) c = v[1]
    }
    if (c.length > 0) color = c.replace(/\s+/g, ' ').trim();
    if (width == 2) {
      v = txt.match(/\bwidth\s*=\s*[+-]{0,1}([\d]*\.{0,1}\d*)/);
      if (v) {const w = Number(v[1]); if (w != 0) width = w}
    }
    v = txt.match(/resolution\s*=\s*([+-]{0,1}\d+)/);
    if (v) reso = Math.max(20, Math.abs(Number(v[1])));

    v = txt.match(/label\s*=\s*([^@]+?)@\(\s*([+-]{0,1}[\.\d]+)\s*,\s*([+-]{0,1}[\.\d]+)\s*\)/);
    if (v) {
      const px = eval(to_jscript_expr(v[2])), py = eval(to_jscript_expr(v[3]));
      var lbl = v[1].trim().replace(/\s+/, ' ');
			mlTraces.push({x:[px],y:[py],text:'<i>'+lbl+'</i>',mode:'text',type:'scatter',textposition:'bottom center',name:'',textfont:{color:'black',size:12},fill:'none',hoverinfo:'skip',visible:true});
    }

    v = txt.match(/\by\s*\(\s*x\s*\)\s*=\s*([^,;]+)/);
    if (v) {
      fx = to_jscript_expr(v[1]);
      var xa = mlxMin, xb = mlxMax, xs = mlxStep;
      v = txt.match(/\b(x|xrange)\s*=\s*\[\s*(.+)\s*,\s*(.+)\s*\]/);
      if (v) {
        xa = eval(to_jscript_expr(v[2])); xb = eval(to_jscript_expr(v[3]));
        xs = (xb - xa) / reso
      }
      const x = []; for (let i = xa; i <= xb; i += xs) x.push(i);
      mlTraces.push({x:x,y:x.map(x => eval(fx)),mode:"lines",line:{simplify:false,color:color,width:width},fill:'none',visible:true});
      return [fx, color, width, xs]
    } else {
      alert('Failed to find y(x).');
      return []
    }
  }

  function curve_over_region(ith_curve, txt, shade_color) {
    if (/^\s*(\/\/|--)/.test(txt)) {mlTraces.push({x:[0,1],y:[0,1],mode:"lines",visible:false}); return}
    const cv = mlGlobal2[ith_curve], fill = (ith_curve == 1)? "tonexty" : 'none';
    var c = shade_color;
    v = txt.match(/\bcolor\s*=\s*([^,;]+)/);
    if (v) { c = v[1].trim(); if (c.length == 0) c = shade_color}
    if (cv.length == 4) { // y(x)
      var xa = mlxMin, xb = mlxMax, xs;
      v = txt.match(/\b(x|xrange)\s*=\s*\[\s*(.+)\s*,\s*(.+)\s*\]/);
      if (v) {
        xa = eval(to_jscript_expr(v[2])); xb = eval(to_jscript_expr(v[3])); xs = cv[3];
        const x = []; for (let i = xa; i <= xb; i += xs) x.push(i);
        mlTraces.push({x:x,y:x.map(x => eval(cv[0])),mode:"lines",line:{simplify:false,color:cv[1],width:cv[2]},fill:fill,fillcolor:c,visible:true});
      } else {
        alert('No interval x=[a,b] is found');
        mlTraces.push({x:[0,1],y:[0,1],mode:"lines",visible:false});
      }
    }
  }

  function shade(txt, color) {
    curve_over_region(0, txt, color);
    curve_over_region(1, txt, color);
  }

  function label_points(txt, pointq) {
    txt = txt.trim().replace(/\s+/g, ' '), idx = 0;
    if (!/^\s*(\/\/|--)/.test(txt)) {
      var lbl, px, py, v, size = 9;
      if (pointq) {
        v = txt.match(/^(.*)size\s*=\s*[+-]{0,1}([\.\d]+)(.*)$/);
        if (v){size = Number(v[2]); if (size < 0.1) size = 9; txt = v[1] + ' ' + v[3]}
      }
      while (idx < 18) {
        v = txt.match(/\b([^@]+?)@\(\s*([+-]{0,1}[\.\d]+)\s*,\s*([+-]{0,1}[\.\d]+)\s*\)(.*)$/);
        if (v) {
          px = eval(to_jscript_expr(v[2])); py = eval(to_jscript_expr(v[3]));
          lbl = v[1].trim().replace(/\s+/g, ' ');
          txt =  v[4];
          if (pointq)
    			  mlTraces.push({x:[px],y:[py],mode:'markers',marker:{color:lbl,size:size},hoverinfo:'skip',fill:'none',visible:true});
    		  else { // labels
    		    var size = 10, color = 'black';
    		    for (let i = 0; i <= 1; i++) {
      		    if (/^\s*@/.test(txt)) {
      		      v = txt.match(/^\s*@\s*color\s*=\s*([^,;@]+)(.*)$/)
      		      if (v) {color = v[1]; txt = v[2]}
        		    if (/^\s*@/.test(txt)) {
        		      v = txt.match(/^\s*@\s*size\s*=\s*[+-]{0,1}([\.\d]+)(.*)$/)
        		      if (v) {size = Number(v[1]); txt = v[2]}
        		    }
        		  }
      		  }
      		  v = txt.match(/^\s*[,;]+\s*(.+)$/); if (v) txt = v[1];
    			  mlTraces.push({x:[px],y:[py],text:'<i>'+lbl+'</i>',mode:'text',type:'scatter',textposition:'bottom center',name:'',textfont:{color:color,size:size},fill:'none',hoverinfo:'skip',visible:true})
          }
    			idx++;
    			v = txt.match(/^\s*[,;]*\s*(.*)$/);
    			if (!v) break; txt = v[1]
        } else {
          if (idx == 0) alert('Poor format found in provided ' + (pointq? 'points' : 'labels.'));
          break
        }
      }
    }
    while (idx < 18) {
      mlTraces.push({x:[0, 1], y:[0, 1], mode:"lines", visible:false});
      idx++
    }
  }

  function mlExtraWorkOnTraces() {
    // colors = {'#1f77b4', '#ff7f0e', '#2ca02c', '#d62728', '#9467bd', '#8c564b', '#e377c2', '#7f7f7f', '#bcbd22', '#17becf'}
    if (mlGlobal2.length == 0) {mlGlobal2.push(0); mlGlobal2.push(0);}
    mlGlobal2[0] = curve(a, '#ff7f0e', l); // curve 0
    mlGlobal2[1] = curve(A, '#ff7f0e'); // curve 1
    shade(B, 'lightgrey');
    shade(C, 'lightgrey');
    shade(D, 'lightgrey');

    label_points(E, false); // 18 labels in mlCtrlE
    label_points(F, true);  // 18 points in mlCtrlF

    // plot axes. not gentle but works
    const axes = mlCtrlg.checked;
    mlTraces.push({x:[mlxMin,mlyMax],y:[0,0],mode:'lines',line:{color:'black',width:1},showlegend:false,hoverinfo:'skip',fill:'none',visible:axes});
    mlTraces.push({x:[0,0],y:[mlyMin,mlyMax],mode:'lines',line:{color:'black',width:1},showlegend:false,hoverinfo:'skip',fill:'none',visible:axes});
  }
]]

fstr = nil
opts = {
  xrange = {-6, 6}, yrange = {-6, 6},
  a = {textbox = true, default = 'y(x) = 0.1*x^2, x = [-6, 6], color=blue, width=2, label=f(x)@(3.8,1.1), resolution = 200', label = 'Function<sub>1</sub>'},
  A = {textbox = true, default = 'y(x) = sqrt(8-x^2), x = [-sqrt(7.999), sqrt(7.999)], color=red, width=2, label=g(x)@(1.7,3), resolution = 200', label = 'Function<sub>2</sub>'},
  B = {textbox = true, default = '// x = [-2.73, -1.5], color=orange', label = 'Region<sub>1</sub>'},
  C = {textbox = true, default = '// x = [-1, 1], color=lightgrey', label = 'Region<sub>2</sub>'},
  D = {textbox = true, default = '// x = [1.5, 2.73], color=yellow', label = 'Region<sub>3</sub>'},
  E = {textbox = true, default = '// O@(-0.2,-0.1), A@(-2.8,1.25)@color=black, B@(2.8, 1.3)@size=10@color=black, Hello, the world!@(0,5)@size=18@color=green', label = 'Labels'},
  F = {textbox = true, default = '// size=7, red@(2.74, 0.73), green@(-2.73,0.72)', label = 'Points'},
  b = {textbox = true, default = 'xrange=[-6, 6], yrange=[-6, 6], resolution=500', label = 'Ranges'},
  c = {textbox = true, default = 'width=680, height=544', label = 'Size'},
  d = {checkbox = true, default = false, label = 'Square'},
  g = {checkbox = true, default = true, label = 'Axes'},
  l = {0.1, 10, 0.1, default = 1, label = 'Line width'},
  m = {checkbox = true, default = true, label = 'X ticks'},
  n = {checkbox = true, default = true, label = 'Y ticks'},
  u = {checkbox = true, default = true, label = 'X grids'},
  v = {checkbox = true, default = true, label = 'Y grids'},
  w = {checkbox = true, default = false, label = 'Shade regions between function<sub>1</sub> and the x-axis'},
  controls = 'aABCDEFbcgmnuvldw',
  javascript = jcode,
  javascript_slider_events = {
    A = "if (w) {A = 'y(x)=0, width=1'; mlCtrlA.value = A}",
    b = "update_ranges(b, false, d)",
    c = "update_size(c)",
    d = "set_square_aspect_ratio(mlCtrld.checked)",
    g = "show_axes(mlCtrlg.checked)",
    l = "change_width(mlCtrll.value, 1)",
    m = "show_xaxis_ticklabels(mlCtrlm.checked)",
    n = "show_yaxis_ticklabels(mlCtrln.checked)",
    u = "show_xgrid(mlCtrlu.checked)",
    v = "show_ygrid(mlCtrlv.checked)",
    w = "if (mlCtrlw.checked) {if (mlGlobal3.length == 0) mlGlobal3.push(''); mlGlobal3[0] = mlCtrlA.value; A = 'y(x)=0, width=1'; mlCtrlA.value = A} else {A = mlGlobal3[0]; mlCtrlA.value = A}",
  },
  layout = {width = 680, height = 544, square = false, title = '<h3>Shading Regions between Two Functions</h3>'},
}
manipulate(fstr, opts)
