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

# Glossary and acronyms (glossaries package): latexmk runs makeglossaries
# when needed. Without this, the Acronyms and Glossary chapters come out
# empty locally with no error at all (Overleaf already does it on its own).
add_cus_dep('glo', 'gls', 0, 'run_makeglossaries');
add_cus_dep('acn', 'acr', 0, 'run_makeglossaries');
sub run_makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    pushd $path;
    my $return = system 'makeglossaries', $base_name;
    popd;
    return $return;
}
push @generated_exts, 'glo', 'gls', 'glg', 'acn', 'acr', 'alg';
$clean_ext .= ' %R.ist %R.xdy';
