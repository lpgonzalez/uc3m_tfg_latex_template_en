# latexmk configuration for the UC3M TFG template.
#   latexmk        build tfg_main.pdf with LuaLaTeX + Biber
#   latexmk -c     remove auxiliary files
#   latexmk -C     remove auxiliary files and the PDF

$pdf_mode = 4;   # 4 = LuaLaTeX

# --shell-escape is required by the svg package (it calls Inkscape).
$lualatex = 'lualatex --shell-escape -interaction=nonstopmode -synctex=1 %O %S';

# Without this, a bare latexmk builds every .tex file in the folder, and
# tfg_template_info.tex and tfg_vars.tex are not standalone documents: it
# exits with an error even though tfg_main.pdf is built. If you rename the
# main file, change this line too.
@default_files = ('tfg_main.tex');

# biblatex uses Biber; latexmk detects it automatically from the .bcf file.
