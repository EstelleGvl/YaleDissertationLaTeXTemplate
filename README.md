# Yale Humanities Dissertation LaTeX Template

Prepared by **Estelle Guéville**, Medieval Studies, Yale University. Questions and corrections: estelle.gueville@yale.edu.

A starting point for humanities scholars: Yale page layout and front matter, Chicago footnotes and bibliography, figures, multipage tables, and a manuscript index that records where each manuscript is discussed. 

All image files needed to compile the examples are included in the ZIP.

## Start in Overleaf

1. Upload the template files into a new Overleaf project.
2. Set **Main document** to `Dissertation.tex` and **Compiler** to **pdfLaTeX** in project settings. Keep `latexmkrc` in the project root. Overleaf automatically runs Biber and MakeIndex when needed.
3. Recompile the unchanged example first. The preview should include a bibliography and a Manuscripts index.
4. In `Dissertation.tex`, replace the title, author, adviser, conferral month/year, `\conferralyear`, and `\copyrightyear`. For a December degree, set the copyright year to the following year. Add `\committeechair{...}` only if the chair differs from the adviser.
5. Replace `abstract.tex` and `lay-summary.tex`; then start writing in `chapters/`. Recompile regularly and fix the first error before continuing.

## Yale formatting: December 9, 2026 update

This version follows the Registrar's [current online guide](https://registrar.yale.edu/student-records/dissertations/dissertation-submission/dissertation-formatting-guide) and linked section examples. 

The template now puts title and copyright first (counted as i and ii, numbers hidden), followed by the abstract (iii), lay summary, contents, acknowledgements, dedication, list of figures, list of tables, body, and back matter. Body numbering restarts at 1. Numbers print at the bottom right. Title and abstract headings use regular body-sized type. The default is 12-point type on US Letter with one-inch text margins.

The lay summary is limited to 250 words. Body text and abstract are double-spaced; contents, lists, tables, captions, footnotes, and bibliography use single spacing. Check the spacing between individual entries and the final title-page layout against Yale's examples before depositing. This is a community template, not a Yale-approved or guaranteed submission format; the Registrar's current instructions and departmental guidance remain authoritative.

## Files you will use

| File | What to change |
| --- | --- |
| `Dissertation.tex` | Your details, chapter order, optional sections |
| `abstract.tex`, `lay-summary.tex` | Required research summaries |
| `acknowledgements.tex`, `dedication.tex` | Optional preliminary pages |
| `chapters/` | Dissertation text and worked examples |
| `bibfile.bib` | Real book, article, and PhD thesis examples |
| `figures/` | Three supplied manuscript images and their source notes |
| `manuscripts.csv` | Manuscript catalogue if using the CSV helper |
| `manuscripts.bib` | Manuscript labels (generated if using CSV) |
| `manuscript_index_entries.tex` | Country/city index rules (generated if using CSV) |
| `scripts/build_manuscripts.py` | Optional CSV conversion helper |
| `yalephd.cls` | Page layout and front matter; normally leave alone |
| `latexmkrc` | Build instructions; keep in the project |

For local compilation, install a full TeX distribution with `latexmk`, Biber, and MakeIndex, then run `latexmk -pdf Dissertation.tex`. For Unicode-heavy work use `latexmk -xelatex Dissertation.tex` or `latexmk -lualatex Dissertation.tex`; see the guide for fonts.
