\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}[2026/04/28 CV class]
\LoadClass[10pt,a4paper]{article}

% --- Packages ---
\RequirePackage[top=1.4cm,bottom=1.2cm,left=1.2cm,right=1.2cm]{geometry}
\RequirePackage{paracol}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{fontspec}
\RequirePackage[colorlinks=true,urlcolor=accentcolor,hidelinks]{hyperref}
\RequirePackage{enumitem}
\RequirePackage{parskip}
\RequirePackage{microtype}

% --- Colors ---
\definecolor{accentcolor}{HTML}{008080}
\definecolor{darkgray}{HTML}{333333}
\definecolor{midgray}{HTML}{666666}

% --- Typography ---
\setmainfont{Latin Modern Roman}
\pagestyle{empty}
\setlist[itemize]{noitemsep,topsep=1pt,leftmargin=1em}

% --- Layout ---
% Single wrapper avoids nested \begin{paracol} env-stack conflict.
% Users write \begin{cvbody}...sidebar...\switchcolumn...main...\end{cvbody}.
\newenvironment{cvbody}{%
  \setlength{\columnsep}{0.8cm}%
  \columnratio{0.38}%
  \begin{paracol}{2}%
  \backgroundcolor{c[0]}{gray!10}%
  \setlength{\parskip}{2pt}%
}{%
  \end{paracol}%
}

\newcommand{\cvsection}[1]{%
  \vspace{5pt}%
  {\color{accentcolor}\bfseries\small\MakeUppercase{#1}}\par
  \vspace{1pt}%
  {\color{accentcolor}\rule{\linewidth}{0.5pt}}\par
  \vspace{2pt}%
}

% --- Main Column Commands ---
\newcommand{\cventry}[4]{%
  \noindent{\bfseries #1}\hfill{\small\color{midgray}#3}\\%
  {\color{accentcolor}#2}\\[1pt]%
  \begin{itemize}#4\end{itemize}%
  \vspace{3pt}%
}

\newcommand{\cvproject}[3]{%
  \noindent{\bfseries #1}~{\small\color{midgray}--- #2}\\[2pt]%
  #3\par\vspace{6pt}%
}

\newcommand{\cvcert}[2]{%
  \noindent #1\par
  {\small\color{midgray}#2}\par\vspace{4pt}%
}

% --- Sidebar Commands ---
\newcommand{\cvcontact}[3]{%
  \small #1\par
  #2\par
  #3\par
  \normalsize
}

\newcommand{\cvlink}[2]{%
  \small\href{#2}{#1}\par\normalsize
}

\newcommand{\cvsublang}[2]{%
  \small #1 --- #2\par\normalsize
}

% --- Header ---
\newcommand{\cvname}{}
\newcommand{\cvtagline}{}
\newcommand{\name}[1]{\renewcommand{\cvname}{#1}}
\newcommand{\tagline}[1]{\renewcommand{\cvtagline}{#1}}

\newcommand{\makeheader}{%
  \noindent{\color{darkgray}\fontsize{26}{30}\selectfont\bfseries\cvname}\par
  \vspace{2pt}%
  \noindent{\color{accentcolor}\large\cvtagline}\par
  \vspace{6pt}%
  \noindent{\color{accentcolor}\rule{\linewidth}{0.8pt}}\par
  \vspace{8pt}%
}
