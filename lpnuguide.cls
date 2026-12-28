%% lpnuguide.cls
%% Клас для методичних вказівок до лабораторних робіт
%% Національного університету «Львівська політехніка».
%% Працює з pdfLaTeX, XeLaTeX і LuaLaTeX.
%%
%% Copyright (C) 2025--2026 Artem Stefankiv
%%
%% This work may be distributed and/or modified under the conditions of the
%% LaTeX Project Public License, either version 1.3c of this license or (at
%% your option) any later version. The latest version of this license is in
%%   https://www.latex-project.org/lppl.txt
%% This work has the LPPL maintenance status `maintained'.
%% This work consists of the files lpnu-common.sty, lpnureport.cls and 
%% lpnuguide.cls.
\NeedsTeXFormat{LaTeX2e}[2022/11/01]
\ProvidesClass{lpnuguide}[2026/12/24 v2.0 LPNU Laboratory Instructions Class]

% ------------------------------------------------------------------
% Опції
%   font=cmu|times --- шрифт (за замовчуванням cmu)
%   nobiblatex     --- не підключати biblatex (стиль gost-numeric)
%   решта опцій передається базовому класу extarticle
% ------------------------------------------------------------------
\newif\iflpnu@biblatex
\lpnu@biblatextrue
\def\lpnu@font{cmu}
\DeclareKeys[lpnuguide]{
  font       .store = \lpnu@font,
  nobiblatex .code  = \lpnu@biblatexfalse,
}
\DeclareUnknownKeyHandler[lpnuguide]{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessKeyOptions[lpnuguide]

\LoadClass[a4paper,14pt,titlepage]{extarticle}
\RequirePackage{lpnu-common}
\RequirePackage{tabto}
\RequirePackage{changepage}
\RequirePackage{zref-totpages}
\RequirePackage[hidelinks]{hyperref}

% ------------------------------------------------------------------
% Дані документа
% ------------------------------------------------------------------
\newcommand*{\@labworktitle}{}
\newcommand*{\@labnumber}{}
\newcommand*{\@coursename}{}
\newcommand*{\@specialtycode}{}
\newcommand*{\@specialtyname}{}
\newcommand*{\@departmentname}{}
\newcommand*{\@protocolnum}{}
\newcommand*{\@protocoldate}{}
\newcommand*{\@editor}{}
\newcommand*{\@typist}{}
\newcommand*{\@publisher}{Видавництво Національного університету «Львівська політехніка»}
\newcommand*{\@compilerslabel}{Укладачі:}
\newcommand*{\@issuerlabel}{Відповідальний за випуск:}
\newcommand*{\@reviewerslabel}{Рецензенти:}

\newcommand{\labworktitle}[1]{\renewcommand{\@labworktitle}{#1}}
\newcommand{\labnumber}[1]{\renewcommand{\@labnumber}{#1}}
\newcommand{\coursename}[1]{\renewcommand{\@coursename}{#1}}
\newcommand{\specialtycode}[1]{\renewcommand{\@specialtycode}{#1}}
\newcommand{\specialtyname}[1]{\renewcommand{\@specialtyname}{#1}}
\newcommand{\departmentname}[1]{\renewcommand{\@departmentname}{#1}}
\newcommand{\protocolnum}[1]{\renewcommand{\@protocolnum}{#1}}
\newcommand{\protocoldate}[1]{\renewcommand{\@protocoldate}{#1}}
\newcommand{\editor}[1]{\renewcommand{\@editor}{#1}}
\newcommand{\typist}[1]{\renewcommand{\@typist}{#1}}
\newcommand{\publisher}[1]{\renewcommand{\@publisher}{#1}}
% Підписи розділів на звороті титульної сторінки
\newcommand{\compilerslabel}[1]{\renewcommand{\@compilerslabel}{#1}}
\newcommand{\issuerlabel}[1]{\renewcommand{\@issuerlabel}{#1}}
\newcommand{\reviewerslabel}[1]{\renewcommand{\@reviewerslabel}{#1}}

% Списки осіб: \author, \issuer, \reviewer --- коротке ім'я для
% бібліографічного опису (можна викликати кілька разів);
% \authordetail, \issuerdetail, \reviewerdetail --- окремий рядок
% з посадою і науковим ступенем (крапка в кінці додається автоматично).
\newcommand*{\lpnu@addname}[2]{% #1 --- список, #2 --- ім'я
  \ifx#1\@empty\gdef#1{#2}\else\g@addto@macro#1{, #2}\fi}
\newcommand*{\lpnu@adddetail}[2]{% #1 --- список, #2 --- рядок
  \ifx#1\@empty\gdef#1{\tabto{7.5cm}#2.}%
  \else\g@addto@macro#1{\\[0.5em]\tabto{7.5cm}#2.}\fi}

\let\@authorlist\@empty
\let\@authordetails\@empty
\let\@issuerlist\@empty
\let\@issuerdetails\@empty
\let\@reviewerlist\@empty
\let\@reviewerdetails\@empty

\renewcommand{\author}[1]{\lpnu@addname\@authorlist{#1}}
\newcommand{\authordetail}[1]{\lpnu@adddetail\@authordetails{#1}}
\newcommand{\issuer}[1]{\lpnu@addname\@issuerlist{#1}}
\newcommand{\issuerdetail}[1]{\lpnu@adddetail\@issuerdetails{#1}}
\newcommand{\reviewer}[1]{\lpnu@addname\@reviewerlist{#1}}
\newcommand{\reviewerdetail}[1]{\lpnu@adddetail\@reviewerdetails{#1}}

\renewcommand*{\lpnu@pdftitle}{\@labworktitle}
\renewcommand*{\lpnu@pdfauthor}{\@authorlist}

% Блок «підпис: перелік», якщо перелік не порожній
\newcommand*{\lpnu@namedblock}[2]{%
  \ifx#2\@empty\else
    \par\noindent\textbf{#1} #2\par
    \vspace{\baselineskip}%
  \fi}

% ------------------------------------------------------------------
% Титульна сторінка та її зворот
% ------------------------------------------------------------------
\renewcommand{\maketitle}{%
  \begin{titlepage}
    \thispagestyle{titlefooter}%
    \begin{center}
      \lpnu@ministry\par
      \lpnu@university\par
      \vspace{\baselineskip}
    \end{center}
    \begin{flushright}
      Кафедра «\@departmentname»\par
    \end{flushright}
    \begin{center}
      \vspace{\baselineskip}
      \lpnu@includelogo
      \vspace{\baselineskip}
      \textbf{\@labworktitle}\par
      \vspace{\baselineskip}
      Методичні вказівки до лабораторної роботи №~\@labnumber\par
      з курсу «\@coursename»\par
      \vspace{\baselineskip}
      для студентів спеціальності\par
      \@specialtycode~«\@specialtyname»\par
    \end{center}
    \vfill
    \begin{adjustwidth}{4.5cm}{-4.5cm}
      \begin{center}
        \itshape Затверджено\\ на засіданні кафедри\\ «\@departmentname»,\\
        протокол №~\@protocolnum{} від \@protocoldate
      \end{center}
    \end{adjustwidth}
    \vfill
  \end{titlepage}%
  % Титульна сторінка входить до нумерації
  \setcounter{page}{2}%
  % Бібліографічний опис (ДСТУ 8302:2015)
  \noindent\@labworktitle\ : методичні вказівки до лабораторної роботи
  №~\@labnumber{} з курсу «\@coursename» для студентів спеціальності
  \@specialtycode~«\@specialtyname»%
  \ifx\@authorlist\@empty\else\ / \textit{укл.:~\@authorlist}\fi.
  -- Львів~: \@publisher, \the\year. -- \ztotpages~с.\par
  \vspace{2\baselineskip}%
  \lpnu@namedblock{\@compilerslabel}{\@authordetails}%
  \lpnu@namedblock{\@issuerlabel}{\@issuerdetails}%
  \lpnu@namedblock{\@reviewerslabel}{\@reviewerdetails}%
  \clearpage
}

% ------------------------------------------------------------------
% Остання сторінка (вихідні відомості)
% ------------------------------------------------------------------
\newcommand{\makeendpage}{%
  \clearpage
  \thispagestyle{endpagefooter}%
  \begin{center}
    НАВЧАЛЬНЕ ВИДАННЯ\par
    \vspace*{4\baselineskip}
    \@labworktitle\par
    \vspace*{\baselineskip}
    \textbf{МЕТОДИЧНІ ВКАЗІВКИ}\par
    \vspace*{\baselineskip}
    до лабораторної роботи №~\@labnumber\par
    для студентів спеціальності \@specialtycode~«\@specialtyname»\par
  \end{center}
  \vspace*{5\baselineskip}
  \ifx\@authordetails\@empty\else
    \noindent\@compilerslabel{} \@authordetails\par
    \vspace*{\baselineskip}
  \fi
  \ifx\@editor\@empty\else
    \noindent\textit{Редактор}\tabto{7.5cm}\@editor.\par
  \fi
  \ifx\@typist\@empty\else
    \noindent\textit{Комп'ютерне верстання}\tabto{7.5cm}\@typist.\par
  \fi
}

\endinput
