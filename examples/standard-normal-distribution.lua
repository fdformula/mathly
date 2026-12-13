maxx = 6

slider_event_handler_jcode = {
  a = 'if (k == 1) { mluaCtrla.value = -' .. tostring(maxx) .. '}; if (mluaCtrlc.checked && k > 2) { let a = Math.abs(mluaCtrla.value); mluaCtrla.value = -a; mluaCtrlb.value = a;}', -- events on control a
  b = 'if (k == 2) { mluaCtrlb.value = ' .. tostring(maxx) .. '}; if (mluaCtrlc.checked && k > 2) { let a = Math.abs(mluaCtrlb.value); mluaCtrla.value = -a; mluaCtrlb.value = a;}',  -- events on control b
  c = 'if (mluaCtrlc.checked && mluaCtrlk.value > 2) { let a = Math.min(Math.abs(mluaCtrla.value), Math.abs(mluaCtrlb.value)); mluaCtrla.value = -a; mluaCtrlb.value = a;}; if (mluaCtrlk.value < 3) { mluaCtrlc.checked = false; }',
  k = 'if (mluaCtrlc.checked && mluaCtrlk.value > 2) { let a = Math.min(Math.abs(mluaCtrla.value), Math.abs(mluaCtrlb.value)); mluaCtrla.value = -a; mluaCtrlb.value = a;}; if (mluaCtrlk.value < 3) { mluaCtrlc.checked = false; }'
}

jcode = [[
  const maxx = ]] .. tostring(maxx) .. [[;
  function leftendpt() {
    if (k == 4) {
      return 0;
    } else {
      return a;
    }
  }
  function rightendpt() {
    if (k == 4) {
      return 0;
    } else {
      return b;
    }
  }
  function LeftEndpt() {
    if (k == 4) {
      return a;
    } else {
      return -maxx;
    }
  }
  function RightEndpt() {
    if (k == 4) {
      return b;
    } else {
      return maxx;
    }
  }

  function f(x) { return 1/Math.sqrt(2*Math.PI)*Math.exp(-0.5*x**2); }

  function integral(a, b) { // 20-point gauss quadrature
    const x = [
      -0.9931285991, -0.9639719272, -0.9122344282, -0.8391169718,
      -0.7463319064, -0.6360536807, -0.5108670019, -0.3737060887,
      -0.2277858511, -0.0765265211,  0.0765265211,  0.2277858511,
       0.3737060887,  0.5108670019,  0.6360536807,  0.7463319064,
       0.8391169718,  0.9122344282,  0.9639719272,  0.9931285991,
    ];
    const w = [
      0.0176140071, 0.0406014298, 0.0626720483, 0.0832767415,
      0.1019301198, 0.1181945319, 0.1316886384, 0.1420961093,
      0.1491729864, 0.1527533871, 0.1527533871, 0.1491729864,
      0.1420961093, 0.1316886384, 0.1181945319, 0.1019301198,
      0.0832767415, 0.0626720483, 0.0406014298, 0.0176140071,
    ];
    const A = (b - a)/2, B = (b + a)/2;
    var s = 0;
    for (let i = 0; i < x.length; i++) {
      s = s + w[i] * f(A*x[i] + B);
    }
    return A * s;
  }

  function displaytext() {
    if (k == 1) {
      a = -maxx;
    } else if (k == 2) {
      b = maxx;
    }
    mluaCtrla.value = a;
    document.getElementById("mluaCtrlavalue").innerHTML = a;
    mluaCtrlb.value = b;
    document.getElementById("mluaCtrlbvalue").innerHTML = b;

    var s = ''
    if (a < b) {
      let p = integral(a, b);
      if (k == 4) { p = 1 - p; }
      s = "Probability: " + (Math.round(p*10000)/10000).toFixed(4);
    }
    return s;
  }
]]

fstr = '@(t) 1/sqrt(2*pi)*exp(-0.5*t^2)'
opts = {
  t = {-maxx, maxx},
  a = {-maxx, maxx, 0.01, default = -2, label = 'Left endpoint'},
  b = {-maxx, maxx, 0.01, default = 2, label = 'Right endpoint'},
  k = {listbox = {"Left-tailed", "Right-tailed", "Between", "Two-tailed"}, default = 1, label = 'Region'}, -- 1: left-tailed; 2: right-tailed; 3: middle; 4: two-tailed
  c = {checkbox = true, label = 'Symmetrical', default = false}, -- default: true - checked; false - unchecked
  controls = 'abkc',
  xrange = {-maxx, maxx}, yrange = {-0.1, 0.5}, width = 1, color = 'darkblue',
  javascript = jcode,
  javascript_slider_events = slider_event_handler_jcode,
  layout = {
    width = 600, height = 300, square = false,
    title = '<h3>Standard Normal Distribution</h3>',
    xaxis = {visible = true }, yaxis = { visible = true }
  },
  enhancements = {
    {x = '@(t) t', y = fstr, t = {-maxx, maxx}, width = 1, color = 'grey'},
    {x = '@(t) t', y = fstr, t = {-maxx, 'LeftEndpt()'}, width = 1, color = 'grey', fill = 'fa'},
    {x = '@(t) t', y = fstr, t = {'RightEndpt()', maxx}, width = 1, color = 'grey', fill = 'fa'},
    {x = '@(t) t', y = fstr, t = {'leftendpt()', 'rightendpt()'}, width = 1, color = 'grey', fill = 'fa'}
  }
}
manipulate({'@(t) t + 0*a + 0*b + 0*k', fstr}, opts)
