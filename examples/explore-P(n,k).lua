jscode = [[
  function permutation(n, k) { // n!/(n-k)!
    if (n < k) return 0;
    var v = 1;
    for (let i = n - k + 1; i <= n; i++)
      if (v === Infinity)
        break;
      else
        v *= i;
    return v
  }
  function readable(v) {
    if (v === Infinity) return "\> " + Number.MAX_VALUE;
    if (v <= 100) return '' + v;
    return '' + v.toExponential(12)
  }
  function permutation_str(n, k) {
    const v = permutation(n, k);
    if (v === Infinity) return "\> " + Number.MAX_VALUE;
    return v > Number.MAX_SAFE_INTEGER? ('=' + v.toExponential(12)): ('=' + v)
  }
  function displaytext() {return readable(permutation(n,k))}
]]

fstr = nil
opts = {
  xrange = {0, 100}, width = 1,
  n = {1, 10000, 1, default = 2, label = 'n'}, k = {1, 10000, default = 1, label = 'k'},
  controls = 'nk',
  javascript = jscode,
  javascript_slider_events = {
    n = "if (mlCtrln.value < k) {mlCtrlk.value = n; k = n; mlCtrlkEcho.innerHTML = n}",
    k = "if (mlCtrlk.value > n) {mlCtrlk.value = n; k = n; mlCtrlkEcho.innerHTML = n}",
  },
  layout = {
    width = 600, height = 220, square = false, title = '<h3>Exploring Permutation: <sub>n</sub>P<sub>k</sub></h3>',
    xaxis = { showgrid = false, zeroline = false, showticklabels = false },
    yaxis = { showgrid = false, zeroline = false, showticklabels = false }
  },
  enhancements = { -- data and functions to be converted to JavaScript code by MathLua
    {x = 50, y = 64, text = '!"<sub>" + n + "</sub>P<sub>" + mlCtrlk.value + "</sub>" + permutation_str(n,k)', color = 'red', size = 20}
  }
}
manipulate(fstr, opts)
