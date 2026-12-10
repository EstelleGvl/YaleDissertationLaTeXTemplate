# Writing your dissertation with this template

LaTeX separates your writing from its appearance. You write in the files on the left of Overleaf; **Recompile** updates the PDF on the right. A command begins with a backslash. Braces hold its contents. A line beginning with `%` is a comment and will not print. A blank line starts a new paragraph.

Make a copy of your project before major changes. First compile the untouched example so you know that your project is set up correctly. All commands below work with the packages already loaded in `Dissertation.tex`.

## 1. Personalize the project

Follow the five steps in the README. Change the conferral date, not just the submission date. The year in the abstract comes from `\conferralyear{2027}`; the copyright year comes from `\copyrightyear{2027}`. Neither changes automatically when you change `\date{May 2027}`. For December 2027, copyright is 2028. Check your name against your Yale student record and use matching names throughout.

The abstract and lay summary have their own files. Keep their `\begin` and `\end` lines; replace only the sample paragraphs. Write the lay summary for a general reader, in no more than 250 words.

## 2. Write and arrange chapters

Open `chapters/Chapter1.tex`. Replace `\chapter{Sample Chapter}` with your chapter title. Use `\section{Sources}` and `\subsection{Dating}` for subdivisions. LaTeX numbers these automatically. The introduction and conclusion use `\chapter*` for an unnumbered heading plus `\addcontentsline` to put it in the contents.

To add a chapter, create `chapters/Chapter7.tex`, begin it with `\chapter{Your Title}`, and add `\include{chapters/Chapter7}` in the desired position in `Dissertation.tex`. Do not put `.tex` inside `\include`. Remove unused includes and `\part` lines. 

Remove an optional acknowledgements or dedication page by commenting out its `\input` line. Remove `\listoffigures` or `\listoftables` if there are none. Keep the required abstract and lay summary.

For an appendix, add `\appendix` before its chapter includes, after the conclusion and before the index. Subsequent chapters are numbered A, B, and so on.

Use `\emph{word}` for emphasis and `\footnote{Your explanatory note.}` for a note. Type `\&`, `\%`, `\_`, and `\#` to print those symbols. An unmatched brace is a common cause of compilation errors.

## 3. Books, articles, and Chicago footnotes

`bibfile.bib` is a catalogue of sources, not the printed bibliography. Each record has a unique **key**, such as `beach_women_2004`. Keep keys stable: they connect your text to the catalogue. The three demonstration records are real sources: a book, a journal article, and a PhD thesis. 

```latex
A book citation with a page range.\footcite[45--47]{beach_women_2004}
An article citation.\footcite[3]{radini_medieval_2019}
A doctoral thesis citation.\footcite[12]{beach_female_1996}
```

`\footcite` creates a footnote and lets Chicago style choose full or shortened form. `\footfullcite{beach_women_2004}` requests a full reference explicitly. `\cite` alone does not create a footnote. Inside an existing note, write `\footnote{For comparison, see \cite[45]{beach_women_2004}.}` rather than nesting `\footcite`.

Only cited works appear in the bibliography. To include an uncited work intentionally, put `\nocite{its_key}` in the text. Avoid `\nocite{*}` unless you intend to include the entire catalogue. Manuscript records are excluded from the printed secondary bibliography.

To add a record by hand, copy a matching entry in `bibfile.bib`, give it a new key, and replace its fields. Separate multiple authors with `and`; enter names as `Surname, First Name`. Protect proper capitalization with braces, for example `title = {Writing in {Paris}}`. Use `pages = {12--34}` for a range.

For Zotero, export the needed collection in **BibLaTeX** format and upload it as `bibfile.bib`. Better BibLaTeX export can also be used if installed. Keep citation keys stable across exports, and **back up hand edits** before replacing this file. This is a file import, not a live Zotero connection. Review notes, access dates, URLs, and other exported fields. `@software` entries are mapped to `@online` for Chicago compatibility. Other unusual entry types may need manual correction. Always proofread the final citations.

If you see a bold key or `?`, check spelling and capitalization against the `.bib` file, then use Overleaf's **Recompile from scratch** option. Biber is the program that builds the bibliography; Overleaf runs it automatically. Locally, use `latexmk` rather than running LaTeX only once.

## 4. Manuscript mentions and the automatic index

This system answers **“On which dissertation pages did I discuss this manuscript?”** It is separate from Chicago footnotes. Its page numbers refer to your dissertation. It indexes uses of `\ms`, not ordinary typed shelfmarks, and does not create a full descriptive manuscript catalogue.

```latex
For the illustration, see \ms{ms001}, fol. 81v.
A shorter label is \ms[BnF Français 603]{ms001}.
```

The first command prints the full canonical label. The optional brackets provide a shorter visible label; both commands still index the same manuscript under its canonical label. Put folio references outside the command. Each occurrence adds its current page; MakeIndex combines repeated page references. 

`\mslabel{ms001}` prints the label without explicitly adding an index occurrence. Do not put `\ms` in chapter/section titles or captions copied to the contents/lists: those copies can create unwanted index page references. Use plain shelfmark text there and `\ms` in the surrounding discussion.

The sample index groups **country → city → manuscript**. Countries, cities, and institutions sort alphabetically, ignoring accents for sorting. Within each institution and shelfmark series, numbers sort naturally: MS 2 comes before MS 10. Roman numerals sort alphabetically. Use consistent place names, institution names, and shelfmark prefixes. Records with different citation keys are treated as distinct, even if they describe the same manuscript.

### Add a manuscript without running Python

This is practical for a handful of records. Edit **both** files below. If you later run the CSV helper, it overwrites these files; **first add the same records to the CSV.**

Add to `manuscripts.bib` (use a new unique key):

```bibtex
@manuscript{ms004,
  shorthand = {London, Example Library, MS 4},
  institution = {Example Library},
  title = {MS 4},
  location = {London, United Kingdom},
  keywords = {manuscript}
}
```

Add this line to `manuscript_index_entries.tex`:

```latex
\expandafter\def\csname msindex@ms004\endcsname{\index[manuscripts]{united kingdom@United Kingdom!london@London!london example library ms 4@\protect\mslabel{ms004}}}
```

In that rule, `!` separates levels and `@` separates sorting text from printed text. Copy the structure carefully. Then write `\ms{ms004}` in a chapter and recompile from scratch. Confirm its label and page in the index. A record in `.bib` alone can print a label, but without a rule its index entry falls back to the key and loses country/city grouping.

### Add many manuscripts using a spreadsheet

Use `manuscripts.csv` as the master catalogue. Open it in a spreadsheet application and preserve these exact column headings:

| Column | What to enter |
| --- | --- |
| Manuscript H-ID | Unique digits, such as `004`; keep leading zeros as text |
| Manuscript Record Title | Full label, used as a fallback if location/institution/call number are incomplete |
| Holding Institution Record Title | Repository name |
| Country | Consistent country name for grouping |
| Institution City | Consistent city name for grouping |
| Call number | Shelfmark, such as `MS 4` |
| Ms Dating | Optional year, range (`1450-1500`), or prose date |

In “H-ID”, any unique numeric identifier works. `004` produces the key `ms004`; `4` produces `ms4`, a different key. **Never renumber existing records after citing them.** Missing city/country values become “Unknown city/country.”

Save as **CSV UTF-8, comma-delimited**, retaining the header. In a terminal opened in the template folder, run:

```bash
python3 scripts/build_manuscripts.py
```

This replaces `manuscripts.bib` and `manuscript_index_entries.tex`. It does not change your chapters. Back up direct edits first. For Overleaf, run the helper on your computer, then upload the CSV and both generated files; Overleaf does **not** automatically run the Python script. Recompile from scratch. You need Python 3 only for this conversion; no extra Python packages are required.

Check the output by adding a mention of a new key, recompiling, and finding its dissertation page in the index. Undefined key? Check both the key and leading zeros. Missing index? Check `latexmkrc`, keep all three manuscript files, and recompile from scratch. Empty index? Make sure the chapters actually use `\ms`.

## 5. Figures and cross-references

The supplied `figures` folder already contains three real images. Compile the example first; then upload your own PDF, PNG, or JPG into that folder. PDF is usually best for diagrams; PNG/JPG for photographs. Convert SVG to PDF or PNG first. Use simple filenames without spaces.

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\linewidth]{figures/intro_christine_fr603.png}
  \caption[Christine de Pizan writing]{Christine de Pizan writing.
    Paris, Bibliothèque nationale de France, Français 603, fol. 81v.
    Image supplied with Estelle Guéville's dissertation.}
  \label{fig:opening}
\end{figure}
See Figure~\ref{fig:opening} on page~\pageref{fig:opening}.
```

This example compiles as written using the supplied PNG. Replace the filename, manuscript identification, and credit when you substitute your own image. The optional short caption appears in the list of figures; the full caption prints below the image. Place `\label` after `\caption`. Use a unique label for each object; do not type figure numbers by hand. The tilde keeps “Figure” and its number together. Recompile twice if a new reference shows `??`.

`[htbp]` lets LaTeX place the image here, at the top/bottom, or on a separate page. Some movement is normal. Mention it near its source position. Avoid forcing every figure with `[H]`; it often creates large gaps. For a very tall image, constrain both dimensions: `width=\linewidth,height=0.75\textheight,keepaspectratio`.

The `subcaption` package supports side-by-side panels. Use two `subfigure` environments, each `0.48\linewidth` wide, and `\includegraphics[width=\linewidth]{...}` inside each; add a caption and label for each panel and then one for the whole figure. For images and transcriptions that need medieval signs, see the font section below.

## 6. Tables: short, long, and wide

For a short table, copy this complete example. `tabularx` fits prose to the available width; `X` is a wrapping column. `&` separates cells and `\\` ends a row. Write `\&` for an ampersand inside a cell.

```latex
\begin{table}[htbp]
  \caption{Sources by category}
  \label{tab:sources}
  \centering
  \begin{tabularx}{\linewidth}{lXr}
    \toprule
    Category & Description & Count \\
    \midrule
    Manuscripts & Surviving witnesses & 12 \\
    Editions & Printed texts consulted & 8 \\
    \bottomrule
  \end{tabularx}
\end{table}
See Table~\ref{tab:sources}.
```

Table headings go above the table. Tables and figures are numbered by chapter automatically. The template applies small, single-spaced table text consistently. `L{3cm}` is an available left-aligned wrapping column for `tabular` or `longtable`; plain `l` does not wrap.

For a table that needs several pages, copy the complete `longtable` example from `chapters/Chapter1.tex`. Keep its `\endfirsthead`, `\endhead`, `\endfoot`, and `\endlastfoot`: they control the first-page heading, repeated headings, continuation notice, and final rule. Add rows before `\end{longtable}`. A longtable stands on its own: **never put it inside `table`**. Its caption already adds it to the list of tables. A single row cannot break across pages; split exceptionally long entries into multiple rows.

A table that is too **wide** needs narrower/wrapping columns or landscape orientation; switching to longtable only solves **height**. Column widths must leave room for cell padding and vertical rules. Use `tabularx` for a short prose table or reduce the sum of fixed column widths for a longtable. Do not shrink an entire table until its words become unreadable.

For a wide multipage table:

```latex
\begin{landscape}
% Insert the complete longtable here.
\end{landscape}
```

`pdflscape` rotates the page in the PDF viewer. Check both page margins and page-number placement in the final landscape PDF; complex rotated material may need individual adjustment. Landscape does not remove the need to fit columns within the available line width.

## 7. Fonts and specialist characters

pdfLaTeX works for ordinary accented Latin text and is the default. For medieval abbreviation signs or a broader range of scripts, choose **XeLaTeX** or **LuaLaTeX** in Overleaf. The template then uses TeX Gyre Termes for the main text when available, with Latin Modern Roman as a fallback. It does not assume Junicode is installed.

For medieval signs, install Junicode locally (or upload its font files to Overleaf and configure their paths), then uncomment `\newfontfamily\medievalfont{Junicode}` in the non-pdfLaTeX branch. Write, for example, `{\medievalfont ꝑ}`. Confirm that the actual glyph appears: a successful compilation can still contain missing-glyph boxes. Unlike the dissertation export, this template does not silently substitute modern letter labels for scholarly signs. Non-Latin scripts may require additional fonts and language packages.

## 8. Recover from errors and check before submission

| Symptom | First action |
| --- | --- |
| Compilation stops | Read the first error; inspect that line and the preceding line for missing braces or `\end` |
| Citation key prints instead of citation | Match the key in the `.bib` file; recompile from scratch |
| Manuscript changes do not appear | Regenerate/upload both manuscript output files, then recompile from scratch |
| `??` instead of figure/table number | Check label spelling and placement; recompile again |
| Image not found | Match filename, extension, folder, and capitalization |
| Text or table crosses a margin | Break long text/URLs, use wrapping columns, or adjust image dimensions |
| Too many cells in a table | Count the `&` separators; check for an unescaped ampersand in text |

Before sharing or depositing, review the entire PDF: verify the title and date, count the lay summary words, check contents links, inspect every figure and table, and spot-check manuscript index pages. Proofread citations against the sources. Check the [current Registrar guide and its examples](https://registrar.yale.edu/student-records/dissertations/dissertation-submission/dissertation-formatting-guide) again before submission. 
