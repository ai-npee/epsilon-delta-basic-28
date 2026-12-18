\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{shared/lecture}[Reconstruction of 高等数学基础讲义]
\LoadClass[UTF8,fontset=none,zihao=5,twoside]{ctexart}
\RequirePackage{geometry}
\geometry{paperwidth=541.333bp,paperheight=753.939bp,
  left=65bp,right=65bp,top=72bp,bottom=66bp,
  headheight=13bp,headsep=9bp,footskip=24bp}
\RequirePackage{fontspec,amsmath,mathtools,unicode-math}
\RequirePackage{fancyhdr,enumitem,tabularx,array,refcount,pifont}
\RequirePackage{tikz}
\usetikzlibrary{decorations.pathreplacing}
\RequirePackage[hidelinks,unicode,hypertexnames=false]{hyperref}
\RequirePackage{bookmark}
\RequirePackage{lecture-links}

\setmainfont{Latin Modern Roman}
\setsansfont{Arial}
\setmathfont{Latin Modern Math}
\setCJKmainfont[BoldFont=SimHei]{SimSun}
\setCJKsansfont[BoldFont=SimHei]{SimHei}
\xeCJKsetup{PunctStyle=banjiao,CJKecglue={\hskip .06em plus .02em}}
\newCJKfontfamily\LectureKai{KaiTi}
\definecolor{lecturepurple}{HTML}{812990}
\definecolor{lecturebadgepurple}{rgb}{.504906,.161639,.564111}
\definecolor{lecturelilac}{rgb}{.781369,.698512,.840406}

\setlength\parindent{2em}
\setlength\parskip{0pt}
\setlist{nosep}
\raggedbottom
\AtBeginDocument{\linespread{1}\fontsize{10.3bp}{17.05bp}\selectfont
  \setlength\abovedisplayskip{4.2bp}\setlength\belowdisplayskip{4.2bp}%
  \setlength\abovedisplayshortskip{3bp}\setlength\belowdisplayshortskip{3bp}%
  \setlength\jot{3bp}}

\fancypagestyle{lecture}{%
  \fancyhf{}%
  \renewcommand\headrulewidth{0pt}%
  \fancyfoot[LE,RO]{\hspace{6bp}\textbullet\enspace\thepage\enspace\textbullet\hspace{8bp}}}
\pagestyle{lecture}

\newcounter{lecturechapter}
\newcounter{lecturesection}[lecturechapter]
\newcounter{lecturepoint}[lecturesection]
\newcounter{lectureexample}[lecturechapter]
\renewcommand{\thelectureexample}{\arabic{lecturechapter}.\arabic{lectureexample}}
% All levels go in the PDF outline; only chapters go in the printed contents.
\newcommand{\LectureIndexedBookmark}[3]{%
  \pdfbookmark[#1]{#2}{#3}%
  \ifnum#1=0\relax
    \addtocontents{toc}{\protect\LectureContentsRow{#1}{#2}{\thepage}{#3}}%
  \fi}
\newcommand{\LectureChapter}[1]{%
  \refstepcounter{lecturechapter}%
  \LectureIndexedBookmark{0}{第\zhnum{lecturechapter}章\texorpdfstring{\enspace}{\space}#1}{chapter.\arabic{lecturechapter}}%
  {\centering\color{lecturepurple}\sffamily\fontsize{14bp}{19bp}\selectfont
  \LectureJump{lecture.contents.chapter.\arabic{lecturechapter}}{第\zhnum{lecturechapter}章\qquad #1}\par}\vspace{5bp}}
\newcommand{\LectureIcon}{%
  \tikz[baseline=-.45ex,x=1bp,y=1bp,draw=lecturepurple,line cap=round]{
    \draw[line width=1.1bp] (5,5) circle[radius=5];
    \draw[line width=1.1bp] (8.65,1.35)--(12,-2);
    \draw[line width=.8bp] (2.5,5.5) arc[start angle=168,end angle=95,radius=2.6];}}
\newcounter{lectureoutline}
\NewDocumentCommand{\LectureHeading}{O{} m}{%
  \par\addvspace{7bp}\stepcounter{lectureoutline}%
  \LectureIndexedBookmark{1}{#2}{heading.\arabic{lectureoutline}}%
  \noindent\LectureIcon\hspace{5bp}{\color{lecturepurple}\sffamily
  \fontsize{11.4bp}{16bp}\selectfont\LectureBodyLabel{#1}{#2}}\par\nobreak\smallskip}
\NewDocumentCommand{\LectureSection}{O{} m}{%
  \refstepcounter{lecturesection}\LectureHeading[#1]{\zhnum{lecturesection}、#2}}
\NewDocumentCommand{\LecturePoint}{O{} m}{%
  \par\addvspace{5bp}\refstepcounter{lecturepoint}%
  \stepcounter{lectureoutline}\LectureIndexedBookmark{2}{\arabic{lecturepoint}. #2}{heading.\arabic{lectureoutline}}%
  \noindent\textbf{\LectureBodyLabel{#1}{\arabic{lecturepoint}. #2}}\par\nobreak}

% The badges use the trim dimensions of the original print file (in bp).
\newfontfamily\LectureExampleDigits{Calibri Bold}[FakeStretch=1.09]
\newfontfamily\LectureSolutionLetters{Verdana Bold}
\newCJKfontfamily\LectureBadgeChinese{Microsoft YaHei Bold}
\newsavebox{\LectureExampleDigitsBox}
\newdimen\LectureExampleCap
\newcommand{\LectureExampleBadge}{%
  \sbox{\LectureExampleDigitsBox}{\color{white}\LectureExampleDigits\fontsize{10.8bp}{12bp}\selectfont\thelectureexample}%
  \LectureExampleCap=\dimexpr\wd\LectureExampleDigitsBox+11.35bp\relax
  \begin{tikzpicture}[x=1bp,y=1bp,baseline=0bp]
    \coordinate (cap) at (\LectureExampleCap,0);
    \fill[lecturebadgepurple]
      (0,-.9)--([yshift=-.9bp]cap)
      .. controls ([shift={(3.577bp,-.9bp)}]cap) and ([shift={(6.479bp,1.784bp)}]cap)
      .. ([shift={(6.479bp,5.092bp)}]cap)
      .. controls ([shift={(6.479bp,8.4bp)}]cap) and ([shift={(3.577bp,11.085bp)}]cap)
      .. ([yshift=11.085bp]cap)--(0,11.085)--cycle;
    \node[anchor=base,inner sep=0pt,text=white,
      font=\LectureBadgeChinese\fontsize{8.8bp}{10bp}\selectfont] at (8.31,1.85) {例};
    \node[anchor=base west,inner sep=0pt,text=white] at (12.9,1.65)
      {\usebox{\LectureExampleDigitsBox}};
  \end{tikzpicture}}
\newcommand{\LectureSolutionBadge}{%
  \begin{tikzpicture}[x=1bp,y=1bp,baseline=0bp]
    \fill[lecturebadgepurple] (2.955,-1.25)--(19.701,-1.25)--(19.701,10.588)--(2.955,10.588)
      .. controls (1.32,10.588) and (0,9.288) .. (0,7.677)
      --(0,1.661).. controls (0,.05) and (1.32,-1.25).. (2.955,-1.25)--cycle;
    \fill[lecturelilac] (22.020,-2.407)--(29.804,-1.193)
      .. controls (31.283,-.962) and (32.290,.403) .. (32.056,1.860)
      --(30.823,9.527) .. controls (30.589,10.984) and (29.203,11.976) .. (27.724,11.745)
      --(19.941,10.531) .. controls (18.462,10.300) and (17.454,8.934) .. (17.688,7.478)
      --(18.921,-.190) .. controls (19.155,-1.646) and (20.541,-2.639) .. (22.020,-2.407)--cycle;
    \node[anchor=base west,inner sep=0pt,text=white,
      font=\LectureSolutionLetters\fontsize{9.45bp}{11bp}\selectfont] at (2.00,1.18) {EP};
    \node[anchor=base,inner sep=0pt,text=lecturebadgepurple,
      font=\LectureBadgeChinese\fontsize{8.5bp}{10bp}\selectfont] at (24.87,1.65) {解};
  \end{tikzpicture}}
\newcommand{\LectureNoteBadge}{%
  \begin{tikzpicture}[x=1bp,y=1bp,baseline=0bp]
    \fill[lecturebadgepurple] (5.726,3.795) circle[radius=5.726bp];
    \node[anchor=base,inner sep=0pt,text=white,
      font=\LectureBadgeChinese\fontsize{7.9bp}{9bp}\selectfont] at (5.78,.75) {注};
  \end{tikzpicture}}

\newcommand{\LectureExampleBookmark}[1]{%
  \pdfbookmark[3]{例\thelectureexample}{lecture.example.#1}}
\newcommand{\LectureExample}[1]{%
  \LecturePromptContext{#1}%
  \par\refstepcounter{lectureexample}\label{example:#1}\LectureExampleBookmark{#1}%
  \noindent\kern .12bp\LectureNamedTarget{lecture.prompt.#1}%
  \ifLectureSolutions\LectureBoxJump{lecture.solution.#1}{\LectureExampleBadge}%
  \else\LectureExampleBadge\fi\nobreak\hspace{5.55bp}\ignorespaces}
\newcommand{\LectureSolution}[1]{%
  \LectureSolutionContext{#1}%
  \par\indent\kern .48bp\LectureNamedTarget{lecture.solution.#1}%
  \LectureBoxJump{lecture.prompt.#1}{\LectureSolutionBadge}\nobreak\hspace{5.84bp}\ignorespaces}
% Scope the CJK note font without touching the math font or later paragraphs.
\NewDocumentEnvironment{LectureNoteBlock}{}{\par\LectureKai}{\par}
% Keep the original case rows, with a narrower open brace.
\newsavebox{\LectureCaseRows}
\newsavebox{\LectureCaseBrace}
\newcommand{\LectureSlimCases}[1]{%
  \begingroup
  \renewcommand{\arraystretch}{1.2}%
  \sbox{\LectureCaseRows}{$\begin{array}{@{}l@{\quad}l@{}}#1\end{array}$}%
  \setlength{\nulldelimiterspace}{0pt}%
  \sbox{\LectureCaseBrace}{$\left\{\vphantom{\usebox{\LectureCaseRows}}\right.$}%
  \mathopen{\scalebox{.68}[1]{\usebox{\LectureCaseBrace}}}%
  \mskip 2mu\usebox{\LectureCaseRows}%
  \endgroup}
\newcounter{lecturenoteitem}
\newcommand{\LectureNoteItem}{%
  \stepcounter{lecturenoteitem}%
  \begin{tikzpicture}[x=1bp,y=1bp,baseline=0bp]
    \draw[line width=.32bp] (4.6,3.68) circle[radius=4.44bp];
    \node[anchor=base,inner sep=0pt,font=\rmfamily\fontsize{8.8bp}{10bp}\selectfont]
      at (4.6,.93) {\arabic{lecturenoteitem}};
  \end{tikzpicture}%
  \nobreak\hspace{4.7bp}\ignorespaces}
\newcommand{\LectureNoteContinuation}{\par\indent\hspace{18.53bp}}
\newcommand{\LectureNote}{%
  \setcounter{lecturenoteitem}{0}%
  \par\indent\kern .48bp\LectureNoteBadge\nobreak
  \@ifnextchar\LectureNoteItem{\hspace{6.6bp}}{\hspace{3.71bp}}}
\newcommand{\LectureExtension}{\par\indent{\color{lecturepurple}\sffamily 拓展：}\ignorespaces}
\newcommand{\LectureBlank}{\underline{\hspace{29bp}}}
\newcommand{\LectureCircled}[1]{%
  \tikz[baseline=(digit.base)]\node[circle,draw,line width=.35bp,
    inner sep=.7bp,font=\fontsize{7bp}{8bp}\selectfont] (digit) {#1};}
\newcounter{lecturecircle}
\newcommand{\LectureResetCircles}{\setcounter{lecturecircle}{0}}
% Store the displayed number; the destination lives with each visible circle.
\newcommand{\LectureMark}[1]{%
  \stepcounter{lecturecircle}%
  \expandafter\edef\csname lecture@circle@#1\endcsname{\arabic{lecturecircle}}}
\newcommand{\LectureCircleNavigation}[3]{%
  \LectureNamedTarget{lecture.#1.#3}%
  \LectureBoxJump{lecture.#2.#3}{\LectureCircled{\csname lecture@circle@#3\endcsname}}}
\newcommand{\LectureEquationTag}[1]{%
  \text{\LectureCircleNavigation{equation}{calculation}{#1}}}
\newcommand{\LectureCircleRef}[1]{%
  \LectureCircleNavigation{calculation}{equation}{#1}}

\newcounter{lecturepart}
\newcommand{\LectureResetParts}{\setcounter{lecturepart}{0}}
\newcommand{\LecturePartLabel}{\stepcounter{lecturepart}（\arabic{lecturepart}）}
\newcommand{\LecturePart}{\par\indent\LecturePartLabel\ignorespaces}
\newcommand{\LectureContinuation}{\par\noindent\ignorespaces}

\DeclareMathOperator{\arccot}{arccot}
\tikzset{lecture axis/.style={->,line width=.45bp},
  lecture curve/.style={line width=.65bp,draw=black},
  lecture guide/.style={densely dashed,draw=black!64,line width=.35bp},
  lecture bound/.style={draw=lecturepurple,line width=.55bp},
  every picture/.append style={line cap=round,line join=round}}
\newcounter{lecturequestion}
\newcommand{\LectureResetQuestions}{\setcounter{lecturequestion}{0}}
\NewDocumentCommand{\LectureQuestionLabel}{o}{%
  \refstepcounter{lecturequestion}\IfValueT{#1}{\label{#1}}%
  \LecturePartNavigation{（\arabic{lecturequestion}）}}
\newcommand{\LectureQuestion}{\par\indent\LectureQuestionLabel\ignorespaces}
\newcounter{lecturestep}
\newcommand{\LectureResetSteps}{\setcounter{lecturestep}{0}}
\newcommand{\LectureStep}{\stepcounter{lecturestep}第\zhnum{lecturestep}步，\ignorespaces}
% Question records supply both the source-page replay and the workbook.
\ExplSyntaxOn
\prop_new:N \g_lecture_question_stem_prop
\prop_new:N \g_lecture_question_tail_prop
\prop_new:N \g_lecture_question_size_prop
\seq_new:N \g_lecture_question_order_seq
\msg_new:nnn {lecture}{duplicate-question}{Question~'#1'~is~already~declared.}
\msg_new:nnn {lecture}{unknown-question}{Question~'#1'~has~not~been~declared.}

\NewDocumentCommand \DeclareLectureQuestion {m m +m +O{}}
 {
  \prop_if_in:NnT \g_lecture_question_stem_prop {#1}
    {\msg_fatal:nnn {lecture}{duplicate-question}{#1}}
  \seq_gput_right:Nn \g_lecture_question_order_seq {#1}
  \prop_gput:Nnn \g_lecture_question_stem_prop {#1}{#3}
  \prop_gput:Nnn \g_lecture_question_tail_prop {#1}{#4}
  \prop_gput:Nnn \g_lecture_question_size_prop {#1}{#2}
 }
\NewDocumentCommand \LecturePrintQuestion {m}
 {
  \prop_if_in:NnTF \g_lecture_question_stem_prop {#1}
    {\LectureExample{#1}\prop_item:Nn \g_lecture_question_stem_prop {#1}}
    {\msg_fatal:nnn {lecture}{unknown-question}{#1}}
 }
\NewDocumentCommand \LecturePrintContinuation {m}
 {\LecturePromptContext{#1}\prop_item:Nn \g_lecture_question_tail_prop {#1}}
\NewExpandableDocumentCommand \LectureQuestionSize {m}
 {\prop_item:Nn \g_lecture_question_size_prop {#1}}
\NewDocumentCommand \LectureMapQuestions {m}
 {\seq_map_function:NN \g_lecture_question_order_seq #1}
\ExplSyntaxOff
\endinput
