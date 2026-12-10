# Images and references selected from the dissertation

All three image files were copied unchanged from Estelle Guéville's supplied dissertation export, *Qui Scripsit Scribal Semper. Female Scribal Practices in Premodern Europe*. The source is the group of illustrations in `chapters/Introduction.tex`, captioned “Representations of women writing in medieval and early modern manuscript illumination.” Repository, shelfmark, and folio information below follows those source captions and `manuscripts.bib`.

| Included image | Identification carried over from the dissertation | Template use |
| --- | --- | --- |
| `intro_christine_fr603.png` | Christine de Pizan writing; Paris, Bibliothèque nationale de France, Français 603, fol. 81v | Single image in the introduction |
| `intro_marie_france.png` | Marie de France writing; Paris, Bibliothèque de l'Arsenal, MS 3142, fol. 256r | Left panel in Chapter 2 |
| `intro_bridget_nurembergVI43f.jpg` | St. Bridget at her writing desk; Nuremberg, Stadtbibliothek, Cent. VI 43f, fol. 236v | Right panel in Chapter 2 |

These are image assets supplied with the dissertation, not newly sourced substitutes. No new photographer, license, or permission statement has been assigned. Retain any further image credits or permission statements associated with your own copies when adapting these examples. Original source filenames are preserved to make the `\includegraphics` commands easy to compare with the dissertation.

## Bibliography examples

The following records were selected from the dissertation's `bibfile.bib`, retaining its citation keys:

- `beach_women_2004`: Alison I. Beach, *Women as Scribes: Book Production and Monastic Reform in Twelfth-Century Bavaria* (Cambridge University Press, 2004).
- `radini_medieval_2019`: A. Radini and colleagues, “Medieval Women's Early Involvement in Manuscript Production Suggested by Lapis Lazuli Identification in Dental Calculus,” *Science Advances* 5, no. 1 (2019), eaau7126. DOI: 10.1126/sciadv.aau7126.
- `beach_female_1996`: Alison Isdale Beach, “The Female Scribes of Twelfth-Century Bavaria” (PhD dissertation, Columbia University, 1996).

Only the scholarly fields needed for the examples were copied. Zotero reading tags, abstracts, citation-count notes, and local attachment paths were omitted. Fields were normalized to BibLaTeX (`journal` to `journaltitle`, `school` to `institution`, `year` to `date`, and `address` to `location`). The thesis uses `@thesis` with `type={phdthesis}`; the journal's article identifier uses `eid`, rather than a fictitious page range. Display capitalization was regularized without changing the titles' words.

## Manuscript catalogue examples

The three records in `manuscripts.csv` describe the manuscripts in the image captions. The template uses simple local keys `ms001`, `ms002`, and `ms003`, corresponding to the dissertation's `msBnFfr603`, `msArsenal3142`, and `ms16155`. These local numbers are teaching identifiers, not official repository identifiers. They demonstrate grouping two Paris manuscripts together and a Nuremberg manuscript separately. The CSV regenerates `manuscripts.bib` and `manuscript_index_entries.tex` using the supplied helper.
