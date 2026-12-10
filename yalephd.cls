% Yale dissertation class. Updated December 9, 2026.
% Based on yalethesis/yalephd by James Szinger (1996) and Una Smith (2000).
% Humanities template maintained by Estelle Guéville.
% See README.md and the current Yale Registrar guide before submission.
\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{yalephd}[2026/12/09 Yale doctoral dissertation class]

% Warn user that the following options are ignored because they are disallowed by the Yale Graduate School:
%
\DeclareOption{legalpaper}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `letterpaper'.}}
\DeclareOption{executivepaper}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `letterpaper'.}}
\DeclareOption{a4paper}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `letterpaper'.}}
\DeclareOption{a5paper}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `letterpaper'.}}
\DeclareOption{b5paper}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `letterpaper'.}}
\DeclareOption{twoside}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `oneside'.}}
\DeclareOption{twocolumn}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `onecolumn'.}}
\DeclareOption{landscape}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `portrait'.}}
\DeclareOption{notitlepage}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `titlepage'.}}
\DeclareOption{openright}{\PackageWarning{yalephd}%
{Option `\CurrentOption' ignored.  Must use `openany'.}}

% Class option for draft mode -- Puts Date on page headings.
\newif\ifdraft\draftfalse
\DeclareOption{draft}{\drafttrue}

% What to do with other options?  Pass them on to book.cls.
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}

\PassOptionsToClass{onecolumn}{book}
\PassOptionsToClass{oneside}{book}
\PassOptionsToClass{letterpaper}{book}
\PassOptionsToClass{openany}{book}

\ProcessOptions\relax

\LoadClass{book} \RequirePackage{setspace}

%--------------------------------------------------------------------
% Physical layout of the page.
%--------------------------------------------------------------------

\setlength{\topmargin}{-0.5in}      % header .5" from top of sheet
\setlength{\headsep}{-\topmargin}   % body is 1" from top of sheet
\addtolength{\headsep}{-\headheight}
\setlength{\textheight}{9in}        % 1" top and 1" bottom on 11" paper
\setlength{\footskip}{.5in}         % footer .5" from bottom
\setlength{\oddsidemargin}{0in}     % 1" left margin (effective: 1in+0in)
\setlength{\evensidemargin}{0in}    % 1" right margin
\setlength{\textwidth}{6.5in}       % 8.5in - 2*1in = 6.5in textwidth

% Default line spacing left to document; keep single-spacing baseline here
\setstretch{1.0}

\catcode`\@=11\relax


% Front matter updated to the Yale Registrar's fall 2026 guide.
% The historical class authors are credited above; old usage notes are superseded.
\newcommand{\conferralyear}[1]{\gdef\@conferralyear{#1}}
\newcommand{\copyrightyear}[1]{\gdef\@copyrightyear{#1}}
\def\@conferralyear{\the\year}
\def\@copyrightyear{\@conferralyear}
\newcommand{\advisor}[1]{\gdef\@dvisor{#1}}
\def\@dvisor{Adviser Name}
\newcommand{\committeechair}[1]{\gdef\@committeechair{#1}}
\let\@committeechair\@empty

% Footer extends to 0.5 inch from the right paper edge.
\def\ps@plain{%
  \let\@oddhead\@empty\let\@evenhead\@empty
  \def\@oddfoot{\hfil\normalfont\thepage\hspace*{-0.5in}}%
  \let\@evenfoot\@oddfoot}
\pagestyle{plain}

% Distribute the title, degree statement, and author block over the text area.
% Keep the same font and point size as the body; do not force a subtitle break.
\renewcommand{\maketitle}{%
  \clearpage\pagenumbering{roman}\thispagestyle{empty}
  \begingroup\normalfont\singlespacing
  \setlength{\parindent}{0pt}%
  \setlength{\parskip}{0pt}%
  \vbox to \dimexpr\textheight-0.1in\relax{%
    \centering
    \vspace*{1.07in}%
    \@title\par
    \vspace{\stretch{1.15}}%
    A Dissertation\\
    Presented to the Faculty of the Graduate School\\
    of\\
    Yale University\\
    in Candidacy for the Degree of\\
    Doctor of Philosophy\par
    \vfill
    by\\
    \@author\par
    \vspace{\baselineskip}%
    Dissertation Adviser: \@dvisor\par
    \ifx\@committeechair\@empty\else
      Committee Chair: \@committeechair\par
    \fi
    \vspace{\baselineskip}%
    \@date\par
    \ifdraft Draft of \today\par\fi
  }%
  \endgroup\clearpage
}
\newcommand{\makecopyright}{%
  \thispagestyle{empty}
  \vspace*{3in}
  \begin{center}\singlespacing
    \copyright\ \@copyrightyear\ by \@author\\
    All rights reserved.
  \end{center}\clearpage
}
\newenvironment{abstract}{%
  \clearpage\thispagestyle{plain}\doublespacing
  \begin{center}\normalfont
    Abstract\par
    \@title\par
    \@author\par
    \@conferralyear\par
  \end{center}
\raggedright\setlength{\parindent}{1.5em}%
  \@endpefalse\everypar{}\indent\ignorespaces
}{\par\clearpage}
\newenvironment{laysummary}{%
  \clearpage\thispagestyle{plain}\doublespacing
  \begin{center}\normalfont Lay Summary\end{center}
  \raggedright\setlength{\parindent}{1.5em}%
  \@endpefalse\everypar{}\indent\ignorespaces
}{\par\clearpage}
% book's mainmatter forces recto pages; this dissertation is single-sided.
\renewcommand{\mainmatter}{\clearpage\@mainmattertrue\pagenumbering{arabic}}
\catcode`\@=12\relax
