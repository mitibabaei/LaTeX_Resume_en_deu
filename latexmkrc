# Forces XeLaTeX on Overleaf (and with latexmk locally),
# even if the project's compiler is left on the default pdfLaTeX.
# The template uses fontspec, which needs XeLaTeX or LuaLaTeX.
$pdflatex = 'xelatex %O %S';
$pdf_mode = 1;
