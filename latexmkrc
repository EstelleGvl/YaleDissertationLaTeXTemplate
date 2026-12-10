# latexmk detects the named manuscripts.idx written by imakeidx.
# noautomatic in Dissertation.tex leaves index processing to latexmk.
$makeindex = 'makeindex %O -o %D %S';
