jscode = [[
  function combination(n, k) {
    if (n < k) return 0; else if (n == k) return 1;
    if (k < n - k) k = n - k;

    // avoid too big (k+1)(k+2)...n and (n-k)!
    var N = [], D = []; // factors of numerator and denominator in [(k+1)(k+2)...n]/[2 3 ... (n-k)]
    for (let i = k + 1; i <= n; i++) N.push(i);
    for (let i = 2; i <= n - k; i++) D.push(i);

    const P = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97]; // primes
    var maxDI = 0;
    while (maxDI < P.length) {maxDI++; if (P[maxDI]**2 > n) break}

    var dI = 0, p = P[0];
    while (true) {
      var cnt = 0;
      while (true) {
        var I = -1; J = -1;
        for (let i = 0; i < N.length; i++)
          if (N[i] > 1 && N[i] % p == 0) {I = i; break}
        for (let i = 0; i < D.length; i++)
          if (D[i] > 1 && D[i] % p == 0) {J = i; break}
        if (I > -1 && J > -1) {
          N[I] /= p; D[J] /= p; cnt++ // p could still be a common divisor of both numerator and denominator
        } else {
          if (dI == maxDI) break;
          p = P[++dI]
        }
      }
      if (cnt == 0) break
    }
    for (let i = 0; i < D.length; i++)
      if (D[i] > 1)
        for (let j = 0; j < N.length; j++)
          if (N[j] % D[i] == 0) {
            N[j] /= D[i]; break // D[i] is itself prime
          }

    var v = 1;
    for (let i = 0; i < N.length; i++) {
      if (N[i] > 1) v *= N[i];
      if (v === Infinity) break
    }
    return v
  }

  function readable(v) {
    if (v === Infinity) return "\> " + Number.MAX_VALUE;
    if (v <= 100) return '' + v;
    return '' + v.toExponential(12)
  }
  function combination_str(n, k) {
    const v = combination(n, k);
    if (v === Infinity) return "\> " + Number.MAX_VALUE;
    return v > Number.MAX_SAFE_INTEGER? ('=' + v.toExponential(12)): ('=' + v)
  }
  function displaytext() {return readable(combination(n,k))}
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
    width = 600, height = 220, square = false, title = '<h3>Exploring Combination: <sub>n</sub>C<sub>k</sub></h3>',
    xaxis = { showgrid = false, zeroline = false, showticklabels = false },
    yaxis = { showgrid = false, zeroline = false, showticklabels = false }
  },
  enhancements = { -- data and functions to be converted to JavaScript code by MathLua
    {x = 50, y = 64, text = '!"<sub>" + n + "</sub>C<sub>" + mlCtrlk.value + "</sub>" + combination_str(n,k)', color = 'red', size = 20}
  }
}
manipulate(fstr, opts)