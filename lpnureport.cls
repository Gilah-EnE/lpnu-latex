%% lpnureport.cls
%% Клас для звітів до лабораторних, практичних, розрахунково-графічних
%% і курсових робіт Національного університету «Львівська політехніка».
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
\ProvidesClass{lpnureport}[2026/12/24 v2.0 LPNU Report Class]

% ------------------------------------------------------------------
% Опції
%   font=cmu|times --- шрифт (за замовчуванням cmu)
%   nobiblatex     --- не підключати biblatex (стиль gost-numeric)
%   решта опцій передається базовому класу extarticle
% ------------------------------------------------------------------
\newif\iflpnu@biblatex
\lpnu@biblatextrue
\def\lpnu@font{cmu}
\DeclareKeys[lpnureport]{
  font       .store = \lpnu@font,
  nobiblatex .code  = \lpnu@biblatexfalse,
}
\DeclareUnknownKeyHandler[lpnureport]{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessKeyOptions[lpnureport]

\LoadClass[a4paper,14pt,titlepage]{extarticle}
\RequirePackage{lpnu-common}
\RequirePackage[hidelinks]{hyperref}

% ------------------------------------------------------------------
% Дані документа
% ------------------------------------------------------------------
\newcommand*{\@worktitle}{}
\newcommand*{\@worknumber}{}
\newcommand*{\@variant}{}
\newcommand*{\@coursename}{}
\newcommand*{\@authorpos}{}
\newcommand*{\@department}{}
\newcommand*{\@faculty}{}
\newcommand*{\@teacherpos}{}
\newcommand*{\@teachername}{}
\newcommand*{\@worktype}{}
\newcommand*{\@reporttype}{Звіт}
\newcommand*{\@performedlabel}{Виконав:}
\newcommand*{\@acceptedlabel}{Прийняв:}

\newcommand{\worktitle}[1]{\renewcommand{\@worktitle}{#1}}
\newcommand{\worknumber}[1]{\renewcommand{\@worknumber}{#1}}
\newcommand{\variant}[1]{\renewcommand{\@variant}{#1}}
\newcommand{\coursename}[1]{\renewcommand{\@coursename}{#1}}
\newcommand{\authorpos}[1]{\renewcommand{\@authorpos}{#1}}
\newcommand{\department}[1]{\renewcommand{\@department}{#1}}
\newcommand{\faculty}[1]{\renewcommand{\@faculty}{#1}}
\newcommand{\teacherpos}[1]{\renewcommand{\@teacherpos}{#1}}
\newcommand{\teachername}[1]{\renewcommand{\@teachername}{#1}}
\newcommand{\worktype}[1]{\renewcommand{\@worktype}{#1}}
\newcommand{\reporttype}[1]{\renewcommand{\@reporttype}{#1}}
% Підписи на титульній сторінці, напр. \performedlabel{Виконала:}
\newcommand{\performedlabel}[1]{\renewcommand{\@performedlabel}{#1}}
\newcommand{\acceptedlabel}[1]{\renewcommand{\@acceptedlabel}{#1}}

% Тип роботи (номер підставляється під час побудови титульної сторінки,
% тому порядок \worknumber і \islab неважливий)
\newcommand{\islab}{%
  \renewcommand{\@worktype}{до лабораторної роботи №~\@worknumber}%
  \renewcommand{\@reporttype}{Звіт}}
\newcommand{\ispractical}{%
  \renewcommand{\@worktype}{до практичної роботи №~\@worknumber}%
  \renewcommand{\@reporttype}{Звіт}}
\newcommand{\iscoursework}{%
  \renewcommand{\@worktype}{до курсової роботи}%
  \renewcommand{\@reporttype}{Пояснювальна записка}}
\newcommand{\ishomework}{%
  \renewcommand{\@worktype}{до розрахунково-графічної роботи}%
  \renewcommand{\@reporttype}{Звіт}}

\renewcommand*{\lpnu@pdftitle}{\@worktitle}
\renewcommand*{\lpnu@pdfauthor}{\@author}

% ------------------------------------------------------------------
% Титульна сторінка
% ------------------------------------------------------------------
\renewcommand{\maketitle}{%
  \ifx\@worktype\@empty
    \ClassWarningNoLine{lpnureport}{Work type is not set.\MessageBreak
      Use \protect\islab, \protect\ispractical, \protect\ishomework,\MessageBreak
      \protect\iscoursework\space or \protect\worktype}%
  \fi
  \begin{titlepage}
    \thispagestyle{titlefooter}%
    \begin{center}
      \lpnu@ministry\par
      \lpnu@university\par
    \end{center}
    \begin{flushright}
      \@faculty\par
      Кафедра \@department\par
    \end{flushright}
    \begin{center}
      \vspace{\baselineskip}
      \lpnu@includelogo
      \vspace{\baselineskip}
      \textbf{\@reporttype}\par
      \ifx\@worktype\@empty\else\textbf{\@worktype}\par\fi
      \vspace{\baselineskip}
      З курсу: «\@coursename»\par
      \ifx\@worktitle\@empty\else{На тему: \emph{«\@worktitle»}\par}\fi
      \ifx\@variant\@empty\else\textbf{Варіант: \@variant}\par\fi
    \end{center}
    \vfill
    \begin{flushright}
      \textbf{\@performedlabel}\par
      \@authorpos\par
      \@author\par
      \vspace{\baselineskip}
      \textbf{\@acceptedlabel}\par
      \@teacherpos\par
      \@teachername\par
    \end{flushright}
    \vfill
  \end{titlepage}%
  % Титульна сторінка входить до нумерації, але номер на ній не ставиться
  \setcounter{page}{2}%
}

\endinput
