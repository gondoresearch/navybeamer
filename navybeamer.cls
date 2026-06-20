% navybeamer.cls — Navy Beamer presentation class
%
% Usage: \documentclass[dark]{navybeamer}    or
%        \documentclass[light]{navybeamer}   or
%        \documentclass[pastel]{navybeamer}
%
% Extra preamble command:
%   \coursecode{SEL309}   — sets the course-code label in the headline
%
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{navybeamer}[2026/06/20 Navy Beamer presentation class]

% ---- palette option -------------------------------------------------------
\newif\if@darkpalette
\newif\if@pastelpalette
\@darkpalettefalse
\@pastelpalettefalse
\DeclareOption{dark}{\@darkpalettetrue}
\DeclareOption{light}{\@darkpalettefalse\@pastelpalettefalse}
\DeclareOption{pastel}{\@pastelpalettetrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax

\LoadClass[11pt,aspectratio=169]{beamer}

% ---- packages -------------------------------------------------------------
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{sourceserifpro}                % body serif  (~ Source Serif 4)
\RequirePackage[scaled=0.94]{sourcesanspro}    % sans labels (~ Source Sans 3)
\RequirePackage{inconsolata}                   % monospace   (~ JetBrains Mono)
\RequirePackage[english]{babel}
\RequirePackage{amsmath,amssymb,amsthm}
\RequirePackage{mathtools}
\RequirePackage{siunitx}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{microtype}
\RequirePackage{tikz}
\RequirePackage{circuitikz}
\usetikzlibrary{positioning,calc,arrows.meta}

% ---- course-code hook (set in preamble with \coursecode{...}) -------------
\def\coursecode#1{\def\@navycoursecode{#1}}
\def\@navycoursecode{???}

% ---- beamer theme ---------------------------------------------------------
\usetheme{default}
\usefonttheme{serif}
\useinnertheme{rectangles}
\useoutertheme{infolines}
\setbeamertemplate{navigation symbols}{}

% ---- colour palettes ------------------------------------------------------
\if@darkpalette
  \definecolor{uspbg}{HTML}{0D1320}
  \definecolor{uspfg}{HTML}{E7EAF1}
  \definecolor{uspnavy}{HTML}{8AA9DA}
  \definecolor{uspnavydeep}{HTML}{1A3A6C}
  \definecolor{uspnavysoft}{HTML}{1A2238}
  \definecolor{uspmuted}{HTML}{98A2B8}
  \definecolor{usprule}{HTML}{2A3344}
  \definecolor{uspwarn}{HTML}{D57280}
  \colorlet{bandbg}{uspnavydeep}
  \colorlet{topicfg}{uspfg}
  \setbeamercolor{normal text}{fg=uspfg,bg=uspbg}
  \setbeamercolor{background canvas}{bg=uspbg}
  \setbeamercolor{frametitle}{fg=uspnavy,bg=uspbg}
  \setbeamercolor{section in toc}{fg=uspfg}
  \setbeamercolor{block body}{bg=uspnavysoft!70!uspbg,fg=uspfg}
  \setbeamercolor{caption name}{fg=uspmuted}
\else\if@pastelpalette
  \definecolor{uspbg}{HTML}{EDE6D8}       % darker warm cream background
  \definecolor{uspfg}{HTML}{2C1A0E}       % dark brown text
  \definecolor{uspnavy}{HTML}{3A6B52}     % dusty green accent
  \definecolor{uspnavydeep}{HTML}{254D3A} % deep green for section band
  \definecolor{uspnavysoft}{HTML}{CBE0D5} % powder green block tint
  \definecolor{uspmuted}{HTML}{8A7260}    % warm brown-grey
  \definecolor{usprule}{HTML}{DDD0C4}     % warm light rule
  \definecolor{uspwarn}{HTML}{B83232}     % red warning
  \colorlet{bandbg}{uspnavydeep}
  \colorlet{topicfg}{uspfg}
  \setbeamercolor{normal text}{fg=uspfg,bg=uspbg}
  \setbeamercolor{background canvas}{bg=uspbg}
  \setbeamercolor{frametitle}{fg=uspnavy,bg=uspbg}
  \setbeamercolor{section in toc}{fg=uspfg}
  \setbeamercolor{block body}{bg=uspnavysoft!40!uspbg,fg=uspfg}
  \setbeamercolor{caption name}{fg=uspmuted}
\else
  \definecolor{uspnavy}{HTML}{1A3A6C}
  \definecolor{uspnavysoft}{HTML}{E6EBF3}
  \definecolor{uspmuted}{HTML}{5A6477}
  \definecolor{usprule}{HTML}{D8DDE6}
  \definecolor{uspwarn}{HTML}{7A1F2B}
  \colorlet{bandbg}{uspnavy}
  \colorlet{topicfg}{black}
  \setbeamercolor{frametitle}{fg=uspnavy}
  \setbeamercolor{section in toc}{fg=black}
  \setbeamercolor{block body}{bg=uspnavysoft!40,fg=black}
\fi\fi

% shared colour assignments
\setbeamercolor{structure}{fg=uspnavy}
\setbeamercolor{title}{fg=uspnavy}
\setbeamercolor{subsection in toc}{fg=uspmuted}
\setbeamercolor{itemize item}{fg=uspnavy}
\setbeamercolor{itemize subitem}{fg=uspnavy}
\setbeamercolor{enumerate item}{fg=uspnavy}
\setbeamercolor{block title}{bg=uspnavysoft,fg=uspnavy}
\setbeamercolor{alerted text}{fg=uspwarn}

% ---- fonts ----------------------------------------------------------------
\setbeamerfont{frametitle}{family=\sffamily,series=\bfseries,size=\LARGE}
\setbeamerfont{title}{family=\sffamily,series=\bfseries,size=\Huge}
\setbeamerfont{subtitle}{series=\mdseries,size=\large,shape=\itshape}
\setbeamerfont{author}{size=\normalsize}
\setbeamerfont{block title}{family=\sffamily,series=\bfseries,size=\small}

% ---- frame title with thin accent rule ------------------------------------
\setbeamertemplate{frametitle}{%
  \nointerlineskip
  \vspace{0.6em}\hspace{1.2em}%
  \begin{minipage}{\dimexpr\paperwidth-2.4em\relax}
    \usebeamerfont{frametitle}\usebeamercolor[fg]{frametitle}\insertframetitle\par
    \vspace{2pt}{\color{uspnavy}\rule{2.4em}{1.5pt}}\hfill
    {\color{usprule}\rule{\dimexpr\linewidth-2.4em\relax}{0.4pt}}
  \end{minipage}\vspace{0.3em}
}

% ---- footline: short author | section | slide N/M -------------------------
\setbeamertemplate{footline}{%
  \leavevmode%
  \hbox{\sffamily%
    \begin{beamercolorbox}[wd=.40\paperwidth,ht=2.3ex,dp=1ex,leftskip=1.2em]{author in head/foot}%
      \usebeamerfont{author in head/foot}%
      \textcolor{uspmuted}{\insertshortauthor\,---\,\insertshorttitle}
    \end{beamercolorbox}%
    \begin{beamercolorbox}[wd=.40\paperwidth,ht=2.3ex,dp=1ex,center]{title in head/foot}%
      \usebeamerfont{title in head/foot}\textcolor{uspmuted}{\insertsectionhead}
    \end{beamercolorbox}%
    \begin{beamercolorbox}[wd=.20\paperwidth,ht=2.3ex,dp=1ex,rightskip=1.2em]{date in head/foot}%
      \usebeamerfont{date in head/foot}%
      \hfill\textcolor{uspmuted}{\insertframenumber\,/\,\inserttotalframenumber}
    \end{beamercolorbox}}%
  \vskip0pt%
}

% ---- headline: course code | section | short title ------------------------
\setbeamertemplate{headline}{%
  \leavevmode%
  \vskip0.6em
  \hbox{\sffamily%
    \hspace{1.2em}\textcolor{uspnavy}{\textbf{\footnotesize\@navycoursecode}}%
    \hspace{0.4em}\textcolor{uspmuted}{\footnotesize/}\hspace{0.4em}%
    \textcolor{uspmuted}{\footnotesize\insertsectionhead}\hfill
    \textcolor{uspmuted}{\footnotesize\insertshorttitle}\hspace{1.2em}%
  }\vskip2pt
  \hbox{\hspace{1.2em}\textcolor{usprule}{\rule{\dimexpr\paperwidth-2.4em\relax}{0.4pt}}}
}

% ---- circuit / math shortcuts ---------------------------------------------
\newcommand{\vt}{V_T}
\newcommand{\vbe}{V_{BE}}
\newcommand{\IEE}{I_{EE}}
\newcommand{\REE}{R_{EE}}
\newcommand{\RC}{R_{C}}
\newcommand{\vd}{v_{d}}
\newcommand{\vcm}{v_{cm}}

% ---- highlight block ------------------------------------------------------
\newenvironment{tightblock}[1]
  {\begin{block}{#1}\small}
  {\end{block}}

% ---- full-bleed section divider -------------------------------------------
% #1 number (e.g. 01)  #2 title (use \\ for line breaks)
% #3 kicker label       #4 topics, as \ditem{...}\ditem{...}
\newcommand{\ditem}[1]{%
  \leavevmode\textcolor{uspnavy}{\footnotesize\raisebox{0.15ex}{$\blacksquare$}}%
  \hspace{0.7em}#1\par\vspace{0.7em}}

\newcommand{\sectiondivider}[4]{%
  {\setbeamertemplate{headline}{}\setbeamertemplate{footline}{}%
   \setbeamertemplate{background}{%
     \begin{tikzpicture}
       \useasboundingbox (0,0) rectangle (\paperwidth,\paperheight);
       \fill[bandbg] (0,0) rectangle (0.40\paperwidth,\paperheight);
       \node[anchor=south west, text width=0.30\paperwidth, align=left,
             inner sep=0pt, text=white]
         at (0.045\paperwidth,0.12\paperheight) {%
           \sffamily
           {\footnotesize\textsc{Section}}\\[1.0em]
           {\fontsize{72}{72}\selectfont\mdseries #1}\\[0.35em]
           {\LARGE\bfseries #2}\par};
       \node[anchor=west, text width=0.47\paperwidth, align=left,
             inner sep=0pt, text=topicfg]
         at (0.46\paperwidth,0.5\paperheight) {%
           \sffamily{\footnotesize\color{uspmuted}\textsc{#3}}\par\vspace{1.1em}
           \large #4};
     \end{tikzpicture}}%
   \begin{frame}[plain]\mbox{}\end{frame}}%
}
