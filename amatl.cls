% amatl.cls: academic poster class.
% https://github.com/Richard7987/amatl-latex
% License: MIT No Attribution (MIT-0).
\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{amatl}[2026/12/18 v0.1.0 Academic poster]

% Options -----------------------------------------------------------------
\newcommand\amatl@size{a0}
\newif\ifamatl@landscape
\newcount\amatl@columns \amatl@columns=3
\DeclareOption{a0}{\renewcommand\amatl@size{a0}}
\DeclareOption{a1}{\renewcommand\amatl@size{a1}}
\DeclareOption{landscape}{\amatl@landscapetrue}
\DeclareOption{portrait}{\amatl@landscapefalse}
\DeclareOption{columns=2}{\amatl@columns=2}
\DeclareOption{columns=3}{\amatl@columns=3}
\DeclareOption{columns=4}{\amatl@columns=4}
\DeclareOption{columns=5}{\amatl@columns=5}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass{article}

% Page size and scale -----------------------------------------------------
% Every length scales with the page: s = sqrt(area / area of A0).
\newdimen\amatl@pw \newdimen\amatl@ph
\def\amatl@scale{1}
\def\amatl@tmp{a0}\ifx\amatl@size\amatl@tmp
  \amatl@pw=841mm \amatl@ph=1189mm \def\amatl@scale{1}
\else
  \amatl@pw=594mm \amatl@ph=841mm \def\amatl@scale{0.70711}
\fi
\ifamatl@landscape
  \dimen0=\amatl@pw \amatl@pw=\amatl@ph \amatl@ph=\dimen0
\fi
\ExplSyntaxOn
\cs_set:Npn \amatl@mm #1 { \fp_to_dim:n { #1 mm * \amatl@scale } }
\ExplSyntaxOff

\newdimen\amatl@mx  \amatl@mx=\amatl@mm{24}
\newdimen\amatl@mb  \amatl@mb=\amatl@mm{18}
\newdimen\amatl@base \amatl@base=\amatl@mm{7.9375}% 22.5pt on A0

\RequirePackage[
  paperwidth=\amatl@pw, paperheight=\amatl@ph,
  left=\amatl@mx, right=\amatl@mx, top=0mm, bottom=\amatl@mb,
  includehead=false, includefoot=false, nohead, nofoot,
]{geometry}
\pagestyle{empty}

% Packages ----------------------------------------------------------------
\RequirePackage{iftex}
\RequirePackage[table]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{lmodern}
\RequirePackage{amsmath}
% Latin Modern keeps big operators at 10pt; let them scale with the poster.
\DeclareFontFamily{OMX}{lmex}{}
\DeclareFontShape{OMX}{lmex}{m}{n}{<->lmex10}{}
\RequirePackage[most]{tcolorbox}
\RequirePackage{tabularx}
\RequirePackage{colortbl}
\RequirePackage{multicol}
\RequirePackage{enumitem}
\RequirePackage{caption}
\RequirePackage{needspace}
\RequirePackage{scalefnt}
\RequirePackage{eso-pic}
\RequirePackage{ragged2e}
\RequirePackage[protrusion=true, expansion=false]{microtype}

% Fonts: Inter for text, Computer Modern for math ---------------------------
\ifPDFTeX\RequirePackage[T1]{fontenc}\fi
\IfFileExists{inter.sty}
  {\RequirePackage[sfdefault]{inter}}
  {\renewcommand\familydefault{\sfdefault}}

% Font sizes relative to the base size ------------------------------------
% Math is set 8 % larger than the text so Computer Modern matches Inter.
\newdimen\amatl@fa \newdimen\amatl@fb
\newcommand\amatl@fs[1]{%
  \amatl@fa=#1\amatl@base
  \amatl@fb=1.08\amatl@fa
  \expandafter\xdef\csname S@\strip@pt\amatl@fa\endcsname{%
    \gdef\noexpand\tf@size{\strip@pt\amatl@fb}%
    \gdef\noexpand\sf@size{\strip@pt\dimexpr 0.7\amatl@fb\relax}%
    \gdef\noexpand\ssf@size{\strip@pt\dimexpr 0.5\amatl@fb\relax}}%
  \fontsize{\amatl@fa}{\dimexpr 1.27\amatl@fa\relax}\selectfont}
\renewcommand\normalsize{\amatl@fs{1}%
  \abovedisplayskip=0.6em plus 0.2em \belowdisplayskip=\abovedisplayskip
  \abovedisplayshortskip=0.3em \belowdisplayshortskip=0.3em}
\renewcommand\small{\amatl@fs{0.87}}
\renewcommand\footnotesize{\amatl@fs{0.8}}
\renewcommand\scriptsize{\amatl@fs{0.65}}
\renewcommand\tiny{\amatl@fs{0.55}}
\renewcommand\large{\amatl@fs{1.16}}
\renewcommand\Large{\amatl@fs{1.42}}
\renewcommand\LARGE{\amatl@fs{1.95}}
\renewcommand\huge{\amatl@fs{2.6}}
\renewcommand\Huge{\amatl@fs{3.55}}
\normalsize

\setlength\parindent{0pt}
\setlength\parskip{0.32em plus 0.1em}
\setlength\emergencystretch{1em}


% Palette -----------------------------------------------------------------
% Redefine any of these with \definecolor after \documentclass.
\definecolor{primary}{HTML}{1F3B63}
\definecolor{secondary}{HTML}{3B6EA8}
\definecolor{light}{HTML}{E9EFF7}
\definecolor{accent}{HTML}{D9822B}
\definecolor{muted}{gray}{0.37}
\definecolor{rule}{HTML}{C9D3E3}
\definecolor{onprimary}{HTML}{FFFFFF}
\definecolor{onprimarymuted}{HTML}{C9D6EA}

% Header ------------------------------------------------------------------
\newcommand\amatl@title{Poster title}
\newcommand\amatl@subtitle{}
\newcommand\amatl@authors{}
\newcommand\amatl@affiliation{}
\newcommand\amatl@logo{}
\newcommand\amatl@headerright{}
\newcommand\amatl@footer{}
\renewcommand\title[1]{\renewcommand\amatl@title{#1}}
\newcommand\subtitle[1]{\renewcommand\amatl@subtitle{#1}}
\renewcommand\author[1]{\renewcommand\amatl@authors{#1}}
\newcommand\affiliation[1]{\renewcommand\amatl@affiliation{#1}}
\newcommand\logo[1]{\renewcommand\amatl@logo{#1}}
\newcommand\headerright[1]{\renewcommand\amatl@headerright{#1}}
\newcommand\footer[1]{\renewcommand\amatl@footer{#1}}

\newsavebox\amatl@logobox
\newsavebox\amatl@rightbox
\newsavebox\amatl@footbox
\newdimen\amatl@infow
\newdimen\amatl@gutter

\newcommand\amatl@info{%
  \RaggedRight
  {\Huge\bfseries\color{onprimary}\amatl@title\par}%
  \ifx\amatl@subtitle\@empty\else
    \vspace{0.15em}{\LARGE\color{onprimary}\amatl@subtitle\par}%
  \fi
  \ifx\amatl@authors\@empty\else
    \vspace{0.6em}{\Large\bfseries\color{onprimary}\amatl@authors\par}%
  \fi
  \ifx\amatl@affiliation\@empty\else
    \vspace{0.15em}{\large\color{onprimarymuted}\amatl@affiliation\par}%
  \fi}

\newcommand\amatl@header{%
  \amatl@gutter=\amatl@mm{16}%
  \sbox\amatl@logobox{\amatl@logo}%
  \sbox\amatl@rightbox{\amatl@headerright}%
  \amatl@infow=\linewidth
  \ifdim\wd\amatl@logobox>0pt \advance\amatl@infow by -\dimexpr\wd\amatl@logobox+\amatl@gutter\relax\fi
  \ifdim\wd\amatl@rightbox>0pt \advance\amatl@infow by -\dimexpr\wd\amatl@rightbox+\amatl@gutter\relax\fi
  \begin{tcolorbox}[
      enhanced, sharp corners, boxrule=0pt, frame hidden, colback=primary,
      grow to left by=\amatl@mx, grow to right by=\amatl@mx,
      left=\amatl@mx, right=\amatl@mx, top=\amatl@mm{18}, bottom=\amatl@mm{15},
      boxsep=0pt, before skip=0pt, after skip=\amatl@mm{11}]
    \ifdim\wd\amatl@logobox>0pt
      \begin{minipage}[c]{\wd\amatl@logobox}\usebox\amatl@logobox\end{minipage}%
      \hspace{\amatl@gutter}%
    \fi
    \begin{minipage}[c]{\amatl@infow}\amatl@info\end{minipage}%
    \ifdim\wd\amatl@rightbox>0pt
      \hspace{\amatl@gutter}%
      \begin{minipage}[c]{\wd\amatl@rightbox}\usebox\amatl@rightbox\end{minipage}%
    \fi
  \end{tcolorbox}}

% Footer: measured first, then the bottom margin grows to make room for it.
\newcommand\amatl@placefooter{%
  \ifx\amatl@footer\@empty\else
    \sbox\amatl@footbox{\begin{minipage}[b]{\textwidth}
      {\color{primary}\rule{\linewidth}{0.09em}}\par\vspace{\amatl@mm{5}}%
      \footnotesize\amatl@footer
    \end{minipage}}%
    \newgeometry{
      paperwidth=\amatl@pw, paperheight=\amatl@ph,
      left=\amatl@mx, right=\amatl@mx, top=0mm,
      bottom=\dimexpr\amatl@mb+\ht\amatl@footbox+\dp\amatl@footbox+\amatl@mm{8}\relax,
      nohead, nofoot}%
    \AddToShipoutPictureFG*{\AtPageLowerLeft{%
      \hspace*{\amatl@mx}\raisebox{\amatl@mb}{\usebox\amatl@footbox}}}%
  \fi}

% Sections ----------------------------------------------------------------
\newcounter{amatlsection}
\RenewDocumentCommand\section{s m}{%
  \par\needspace{6\baselineskip}%
  \IfBooleanF{#1}{\refstepcounter{amatlsection}}%
  \begin{tcolorbox}[
      enhanced, boxrule=0pt, frame hidden, colback=primary,
      sharp corners=south, arc=0.45em, boxsep=0pt,
      left=0.8em, right=0.8em, top=0.58em, bottom=0.58em,
      before skip=1.2em, after skip=0.9em]
    {\Large\bfseries\color{onprimary}%
      \IfBooleanF{#1}{\theamatlsection.\hspace{0.3em}}#2\par}%
  \end{tcolorbox}\nobreak\@afterheading}
\renewcommand\subsection[1]{\par\needspace{3\baselineskip}%
  \vspace{0.6em}{\large\bfseries\color{primary}#1\par}\nobreak\vspace{0.2em}\@afterheading}

% Callout and badge -------------------------------------------------------
\newtcolorbox{callout}[1][]{
  enhanced, boxrule=0pt, frame hidden, colback=light,
  borderline west={0.22em}{0pt}{secondary},
  sharp corners=west, arc=0.27em, boxsep=0pt,
  left=0.71em, right=0.71em, top=0.53em, bottom=0.53em,
  before skip=0.7em, after skip=0.7em, #1}

\newcommand\badge[2][accent]{%
  \tcbox[on line, enhanced, boxrule=0pt, frame hidden, colback=#1, arc=0.22em, boxsep=0pt,
    left=0.31em, right=0.31em, top=0.13em, bottom=0.13em]{%
    \scalefont{0.76}\bfseries\color{white}\strut #2}}

% Inline code -------------------------------------------------------------
\newcommand\code[1]{{\setlength\fboxsep{0.13em}\colorbox{light}{\ttfamily\small\strut #1}}}

% Lists -------------------------------------------------------------------
\setlist{itemsep=0.25em, topsep=0.4em, parsep=0pt, partopsep=0pt, leftmargin=1.5em, labelsep=0.5em}
\setlist[itemize]{label={\tikz[baseline=-0.05em]\fill[secondary] (0,0) -- (0.48em,0.27em) -- (0,0.54em) -- cycle;}}

% Tables ------------------------------------------------------------------
% \begin{postertable}{Xrl} \hd{Head} & \hd{Head} & \hd{Head} \\ ... \end{postertable}
\newcommand\hd[1]{\leavevmode\color{onprimary}\bfseries #1}
\newenvironment{postertable}[1]{%
  \par\small\setlength\tabcolsep{0.46em}\renewcommand\arraystretch{1.3}%
  \rowcolors{2}{white}{light}%
  \noindent\tabularx{\linewidth}{#1}\rowcolor{primary}}
  {\endtabularx\par}

% Captions ----------------------------------------------------------------
\DeclareCaptionFont{amatlmuted}{\color{muted}}
\DeclareCaptionLabelFormat{amatl}{\textcolor{primary}{\bfseries #1~#2}}
\captionsetup{font={footnotesize,amatlmuted}, labelformat=amatl, labelsep=period,
  justification=justified, singlelinecheck=true, skip=0.6em}
\captionsetup[table]{position=top}
\RequirePackage{float}
\floatplacement{figure}{H}
\floatplacement{table}{H}
\setlength\abovecaptionskip{0.6em}
\setlength\intextsep{0.7em plus 0.2em}

% Placeholder box for figures you have not made yet ------------------------
\newcommand\placeholder[2]{%
  \begin{tikzpicture}
    \draw[rounded corners=0.27em, fill=black!5, draw=black!30, dashed, line width=0.07em]
      (0,0) rectangle (\linewidth-0.07em, #1);
    \node[text=black!53] at (0.5\linewidth, #1/2) {#2};
  \end{tikzpicture}}

% Layout ------------------------------------------------------------------
\setlength\columnsep{\amatl@mm{18}}
\setlength\multicolsep{0pt}
\raggedcolumns

\AtBeginDocument{%
  \normalsize\color{black!92}
  \amatl@placefooter
  \amatl@header
  \ifnum\amatl@columns>1 \begin{multicols*}{\amatl@columns}\fi}
\AtEndDocument{%
  \ifnum\amatl@columns>1 \end{multicols*}\fi}

\endinput
