## [CudaText](https://cudatext.github.io/) is a very good "IDE" for MathLua

If you download CudaText (Windows) or related configuration files (Linux or MacOS) here, quite a few CudaText plugins are included. Some plugins are customized and even have new features added. While in CudaText, press
```
  F1               to open help on current Lua/MathLua function
  F2               to start MathLua in the folder of the current file

  Ctrl-,           to run the selected code or the current line in the editor (or Shift-Enter)
  Ctrl-.           to run all code in the editor (or Ctrl-Enter. HTML file? open it in a browser)

  Ctrl-Space       to trigger auto (Lua and MathLua) lexical completion
  Ctrl-Alt-Space   to trigger auto (Lua and MathLua) lexical completion wiht more items
  Shift-Alt-Space  to trigger auto text completion (Ctrl-P D, load an English dictionary as part of the text)

  Ctrl-P L         to turn on/off Lua lexer switch (when editing Lua script, say, in a HTML file)
  Ctrl-P P         to insert template for plot(...)
```
`F2`, `Ctrl-,`, and `Ctrl-.` work with Bash, Julia, Octave, Python, R, Ruby, and some other languages with interactive REPL terminals.
CudaText detects and selects the very language according to the extension of the present filename (defaults to Lua). See: The first few
lines of the file, `cudatext/py/cuda_ex_terminal/__init__.py`.

Other hotkeys? See `cudatext/hotkeys-for-mathlua.txt`.

Only one interpreter is allowed at a time. To change an interpreter, you may enter the interpreter terminal, and press ctrl-c or execute commands like `os.exit()`, `exit`, `quit`, `exit()`, etc., to exit the present interpreter. Then, go to the very file in the editor and press F2 to start the associated interpreter.

&rArr; Microsoft Windows users may download on this very page the file, `cudatext-for-mathlua-win-*.7z`. It includes the text editor, CudaText, with Lua 5.5.1 and
MathLua included and integrated. Use [7-zip](https://www.7-zip.org/) to unzip it to C:\ (the root directory of the C drive). <em>Do not change the name of the folder,
`C:\mathlua`</em>.

&rArr; Linux users? Download, say, [cudatext-linux-gtk3-amd64-1.240.0.6.tar.xz](https://sourceforge.net/projects/cudatext/files/release/1.240.0.6/cudatext-linux-gtk3-amd64-1.240.0.6.tar.xz) and install it. Then, download on this page the file, [cudatext-for-mathlua-linux.tar.gz](https://github.com/fdformula/mathly/blob/main/IDE%20-%20CudaText/cudatext-for-mathlua-linux.tar.gz), execute the command: `tar xfz cudatext-for-mathlua-linux.tar.gz`, and refer to the included file, `cudatext-for-mathlua-linux/note.txt`, for further steps.

&rArr; MacOS users? Download, say, [cudatext-macos-cocoa-amd64-1.240.0.6.zip](https://sourceforge.net/projects/cudatext/files/release/1.240.0.6/cudatext-macos-cocoa-amd64-1.240.0.6.zip) and install it. Then, download on this page the file, [cudatext-for-mathlua-macosx.tar.gz](https://github.com/fdformula/mathly/blob/main/IDE%20-%20CudaText/cudatext-for-mathlua-macos.tar.gz), expand it, and refer to the included file, `note.txt`, for other steps.

`Note`: [Lite XL](https://github.com/fdformula/mathly/tree/main/IDE%20-%20Lite%20XL) is another very good "IDE" for MathLua.
