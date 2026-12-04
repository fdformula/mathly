# MathLua is a Tiny, Portable, Free but Powerful MATLAB and More

The heart of MathLua is Mathly, a Lua module that turns Lua into a tiny, portable, free but powerful MATLAB and more. It provides commonly used MATLAB functions and convenient matrix operations as well. They make preparing, processing, and plotting data much easier and faster than working in most other programming languages.

No other packages are needed! The entire MathLua toolkit, including Lua interpreter, is less than 5 MB. Because it is super lightweight and fast, it can run fast even on old and slow devices.

MathLua is especially good for instructors and students of calculus, linear algebra, statistics, and numerical computing. Lua is so simple and natural a language that students without programming skills can understand most of Lua code.

## MathLua makes it easy to prepare, process, and plot data.

```Lua
x = linspace(0, pi, 200) -- prepare data
y = x * sin(x^2)         -- process data
plot(x, y, '-r')         -- plot data
```
<p><img src="https://github.com/fdformula/mathly/blob/main/img/md/plot1.png" width="300"></p>

## Elementwise operations make it easy to process data.

```Lua
x = tt{0.2, 1.1, 1.5, 2.3, 3.6, 4.2, 5.1} -- enable elementwise operations
y = tt{-0.43, 1.31, 1.69, 2.38, 2.90, 3.12, 4.32}
n = length(x)
Sxy = sum(x * y) -- elementwise operations: x * y, x * x, y * y
Sxx = sum(x * x)
Syy = sum(y * y)
Sx  = sum(x)
Sy  = sum(y)
r = (n*Sxy - Sx * Sy) / sqrt((n*Sxx - Sx^2) * (n*Syy - Sy^2))
print(r) -- 0.96086...

a1 = (n*Sxy - Sx * Sy) / (n*Sxx - Sx^2)
a0 = (Sxx * Sy - Sxy * Sx) / (n*Sxx - Sx^2)
function f(x) return a1*x + a0 end
axisnotsquare()
plot(x, y, 'ob', f, {xrange = {0, 5.5}})
```
<p><img src="https://github.com/fdformula/mathly/blob/main/img/md/plot0.png" width="300"></p>

## MathLua can do calculus.
```Lua
f = ff('@(x) x * cos(x)') -- f(x) = x cos(x)
x0 = pi/2
slope = diff(f, x0) -- slope of f(x) at x = x0
function tangent_line(x) return f(x0) + slope * (x - x0) end
plot(f, '-r', tangent_line, '--g')
```
<p><img src="https://github.com/fdformula/mathly/blob/main/img/md/plot2.png" width="300"></p>

## It is easy to implement animations.
```Lua
fstr = '@(x) a * (x - h)^2 + k' -- a, h, and k are each a control here
opts = {
  a = {-3, 3, 0.02, default = 3}, h = {-10, 10, 0.5, default = 0}, k = {-90, 90, default = 0},
  xrange = {-10, 10}, yrange = {-100, 100},
  layout = {
    width = 600, height = 400, square = false,
    title = "y = a (x - h)^2 + k"
  }
}
manipulate(fstr, opts)
```
<p><a href="https://fdformula.github.io/mathly/img/md/anim1.html" title="Click this image to play animation." target=_blank><img src="https://github.com/fdformula/mathly/blob/main/img/md/anim1.png" width="380"></a></p>
<p>More animations? See <a href=https://fdformula.github.io/mathly/animations/index.html target=_blank>Gallery of Math Animations</a></p>
<p>MathLua manual? See <a href=https://fdformula.github.io/mathly target=_blank>https://fdformula.github.io/mathly</a></p>

