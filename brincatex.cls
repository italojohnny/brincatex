% -------------------------------------------------------
% BrincaTeX Class — v2025/10/07
% -------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{brincatex}[2025/10/07 Base class for BrincaTeX sheets]


\makeatletter
\DeclareRobustCommand{\BrincaTeX}{%
  \raise.2ex\hbox{B}%
  \kern-.03em%
  r%
  \kern-.00em%
  i%
  \kern-.00em%
  n%
  \kern-.00em%
  c%
  \kern-.00em%
  a%
  \kern-.15em%
  \raise.17ex\hbox{\scalebox{0.75}{T}}%
  \kern-.1667em%
  \lower.5ex\hbox{E}%
  \kern-.125em%
  X%
}
\makeatother

% -------------------------------------------------------
% Base class
% -------------------------------------------------------
\LoadClass[a4paper]{article}

% -------------------------------------------------------
% Options (portrait is default)
% -------------------------------------------------------
\newif\ifBrincaLandscape
\BrincaLandscapefalse

\DeclareOption{landscape}{
  \BrincaLandscapetrue
  \PassOptionsToPackage{landscape}{geometry}
}
\ProcessOptions\relax

% -------------------------------------------------------
% Geometry setup
% -------------------------------------------------------
\ifBrincaLandscape
  \RequirePackage[
    %showframe,
    a4paper,
    landscape,
    margin=0.5cm,
    headheight=14pt,
    headsep=0.05cm,
    footskip=0.05cm
  ]{geometry}
\else
  \RequirePackage[
    %showframe,
    a4paper,
    margin=0.5cm,
    headheight=14pt,
    headsep=0.05cm,
    footskip=0.05cm
  ]{geometry}
\fi

% -------------------------------------------------------
% Visual and typography
% -------------------------------------------------------
\RequirePackage{fancyhdr}
\RequirePackage{fontspec}
\setmainfont{DejaVu Sans}
\RequirePackage{xcolor}
\definecolor{BrincaHeaderText}{rgb}{0.5, 0.5, 0.5}

% -------------------------------------------------------
% Header and footer layout
% -------------------------------------------------------
\pagestyle{fancy}
%\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

% placeholders (atualizados no \AtBeginDocument)
\fancyhead[L]{BrincaTeX}
\fancyhead[C]{StageName}
\fancyhead[R]{Age}
\fancyfoot[L]{Stage}
\fancyhead[C]{Theme}
\fancyfoot[R]{Seed}

% -------------------------------------------------------
% Updates the data after the document definitions
% -------------------------------------------------------
\AtBeginDocument{%
  \pagestyle{fancy}
  \thispagestyle{fancy}

  \fancyhead[L]{%
    \textcolor{BrincaHeaderText}{\BrincaTeX}%
  }
  \fancyhead[C]{%
    \textcolor{BrincaHeaderText}{%
      \ifdefined\stagename \stagename\else BrincaTeX\fi%
    }
  }
  \fancyhead[R]{%
    \textcolor{BrincaHeaderText}{%
      \ifdefined\agegroup \agegroup\else ~\fi%
    }
  }

  \fancyfoot[L]{%
    \textcolor{BrincaHeaderText}{%
      \ifdefined\stageid Stage \stageid\else Stage?\fi%
    }
  }
  \fancyfoot[C]{%
    \textcolor{BrincaHeaderText}{%
      \ifdefined\theme \theme\else Theme?\fi%
    }
  }
  \fancyfoot[R]{%
    \textcolor{BrincaHeaderText}{%
      \ifdefined\seed \seed\else ~\fi%
    }
  }
}

% -------------------------------------------------------
% Load the functional package of the project
% -------------------------------------------------------
\RequirePackage{brincatex}
