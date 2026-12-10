% 燕山大学电气工程学院 085406 控制工程专业学位硕士论文
% 依据学院 Word 模板及燕山大学研究生学位论文撰写规范（2024 版）。
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ysuthesis}[2026/12/06 Yanshan University Control Engineering thesis]
\RequirePackage{iftex}
\RequireXeTeX
\LoadClass[UTF8,a4paper,zihao=-4,fontset=none,linespread=1,twoside,openany]{ctexbook}
\RequirePackage[left=28mm,right=28mm,top=30mm,bottom=30mm,
  headheight=22.7bp,headsep=-3bp,footskip=13bp]{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{graphicx,xcolor,tabularx,booktabs,longtable}
\RequirePackage{amsmath,amsthm,amssymb}
\RequirePackage{caption,subcaption}
\RequirePackage{titletoc,multicol}
\RequirePackage[perpage]{footmisc}
\RequirePackage[backend=biber,style=gb7714-2015,sorting=none,
  gbalign=gb7714-2015,gbnamefmt=uppercase,gbannote=true,
  doi=false,isbn=false,eprint=false]{biblatex}
\RequirePackage[hidelinks,hypertexnames=false]{hyperref}
\RequirePackage{bookmark}

\setmainfont{Times New Roman}
\setCJKmainfont[AutoFakeBold,ItalicFont=KaiTi]{SimSun}
\setCJKsansfont{SimHei}
\setCJKfamilyfont{zhsong}[AutoFakeBold]{SimSun}
\setCJKfamilyfont{zhhei}[AutoFakeBold]{SimHei}
\setCJKfamilyfont{zhkai}{KaiTi}
\ProvideDocumentCommand\songti{}{\CJKfamily{zhsong}}
\ProvideDocumentCommand\heiti{}{\CJKfamily{zhhei}}
\ProvideDocumentCommand\kaishu{}{\CJKfamily{zhkai}}

% 英文语境中的西文引号、撇号、连接号、破折号和省略号按西文字形排版。
\newcommand\ysu@englishpunctuation{%
  \XeTeXcharclass"2018=0\relax
  \XeTeXcharclass"2019=0\relax
  \XeTeXcharclass"201C=0\relax
  \XeTeXcharclass"201D=0\relax
  \XeTeXcharclass"2013=0\relax
  \XeTeXcharclass"2014=0\relax
  \XeTeXcharclass"2026=0\relax}
\NewDocumentCommand\EnglishText{m}{{\ysu@englishpunctuation#1}}
\pdfstringdefDisableCommands{\def\EnglishText#1{#1}}
\AtEveryBibitem{\iffieldequalstr{userd}{english}{\ysu@englishpunctuation}{}}

% Word 的最小值行距用基线距表达。较高的行由 TeX 自动撑开。
\newcommand\ysu@font[2]{\fontsize{#1bp}{#2bp}\selectfont}
\let\ysu@originalnormalsize\normalsize
\renewcommand\normalsize{\ysu@originalnormalsize\ysu@font{12}{22}}
\normalsize
\raggedbottom
\setlength\parskip{0pt}
\ctexset{
  autoindent=2,
  chapter={
    name={第,章},number=\arabic{chapter},aftername=\hspace{1\ccwd},
    format=\normalfont\heiti\centering\ysu@font{18}{22},
    beforeskip=10bp,afterskip=22bp,afterindent=true,
    pagestyle=ysu,fixskip=false
  },
  section={
    format=\normalfont\heiti\raggedright\ysu@font{15}{22},
    aftername=\hspace{1\ccwd},beforeskip=11bp,afterskip=11bp,afterindent=true
  },
  subsection={
    format=\normalfont\heiti\raggedright\ysu@font{14}{22},
    aftername=\hspace{1\ccwd},beforeskip=11bp,afterskip=11bp,afterindent=true
  },
  subsubsection={
    format=\normalfont\heiti\raggedright\ysu@font{12}{22},
    aftername=\hspace{1\ccwd},beforeskip=0bp,afterskip=1sp,afterindent=true
  },
  contentsname={目\quad 次},
  figurename=图,tablename=表,bibname=参考文献,
  appendixname=附录
}
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}

\renewcommand\chaptermark[1]{%
  \markboth{\if@mainmatter\CTEXthechapter\hspace{1\ccwd}\fi #1}{}}
\newsavebox\ysu@headbox
\newcommand\ysu@runninghead[1]{%
  \sbox\ysu@headbox{\normalfont\songti\ysu@font{10.5}{12}#1}%
  \raisebox{3.2bp}[\ht\ysu@headbox][\dp\ysu@headbox]{%
    \ifdim\wd\ysu@headbox>\headwidth
      \resizebox{\headwidth}{!}{\usebox\ysu@headbox}%
    \else
      \usebox\ysu@headbox
    \fi}}
\newcommand\ysu@pagestyle{%
  \fancyhf{}%
  \fancyheadinit{\ysu@font{10.5}{12}}%
  \renewcommand\headruleskip{-8.6bp}%
  \fancyfootinit{\ysu@font{9}{11}}%
  \fancyhead[CO]{\ysu@runninghead{\leftmark}}%
  \fancyhead[CE]{\ysu@runninghead{燕山大学电子信息硕士学位论文}}%
  \fancyfoot[C]{\normalfont\ysu@font{9}{11}%
    \raisebox{.67bp}[\height][\depth]{-\enspace\thepage\enspace-}}%
  \renewcommand\headrule{\vbox to 0pt{%
    \vskip -2.55bp
    \hbox to \headwidth{\hss\relax
      \vbox{\hsize=\dimexpr\headwidth+3bp\relax
        \hrule width\hsize height 1.5bp \vskip .65bp \hrule width\hsize height .75bp}%
      \hss\relax}%
    \vss}}%
  \renewcommand\footrulewidth{0pt}%
}
\fancypagestyle{ysu}{\ysu@pagestyle}
\pagestyle{empty}

% 中文摘要起双面排页，目次和正文从奇数页开始。
\renewcommand\frontmatter{%
  \ysu@rightpage\@mainmatterfalse\pagenumbering{Roman}\pagestyle{ysu}}
\renewcommand\mainmatter{%
  \ysu@rightpage\@mainmattertrue\pagenumbering{arabic}}
\newcommand\ysu@rightpage{\clearpage\ifodd\c@page\else\null\clearpage\fi}

\newcommand\ysu@tocfont{\normalfont\songti\ysu@font{12}{18.7}}
\newcommand\ysu@tocleader{\titlerule*[.42em]{\textperiodcentered}\contentspage}
\titlecontents{chapter}[4.5em]{\ysu@tocfont\heiti}
  {\contentslabel{4.5em}}{\hspace*{-4.5em}}{\ysu@tocleader}
\titlecontents{section}[4em]{\ysu@tocfont}
  {\contentslabel{2.75em}}{}{\ysu@tocleader}
\titlecontents{subsection}[5.5em]{\ysu@tocfont}
  {\contentslabel{3.5em}}{}{\ysu@tocleader}
\NewDocumentCommand\MakeTOC{}{%
  \ysu@rightpage\pdfbookmark[0]{目次}{ysu.contents}\tableofcontents}

% 图、表、公式按章编号。题注位置由对应环境中的 \caption 位置决定。
\renewcommand\thefigure{\thechapter-\arabic{figure}}
\renewcommand\thetable{\thechapter-\arabic{table}}
\numberwithin{equation}{chapter}
\renewcommand\theequation{\thechapter-\arabic{equation}}
\DeclareCaptionFont{ysu}{\normalfont\songti\ysu@font{10.5}{18}}
\DeclareCaptionLabelSeparator{ysu}{\hspace{\ccwd}}
\captionsetup{font=ysu,labelsep=ysu,justification=centering}
\captionsetup[table]{position=top,skip=5bp}
\captionsetup[figure]{position=bottom,skip=5bp}
\captionsetup[subfigure]{font=ysu,labelformat=parens,labelsep=none}
\setlength\textfloatsep{11bp}
\setlength\intextsep{11bp}
\setlength\floatsep{11bp}
\AddToHook{env/tabular/begin}{\ysu@font{10.5}{13}}
\AddToHook{env/tabular*/begin}{\ysu@font{10.5}{13}}
\AddToHook{env/longtable/begin}{\ysu@font{10.5}{13}}
\newcommand\ContinuedTableCaption{%
  \caption*{\tablename\thetable（续）}}
\newfontfamily\ysu@footnotefont{SimSun}
\DeclareRobustCommand\ysu@circledfootnote[1]{%
  {\ysu@footnotefont
   \ifnum#1<21
     \iffontchar\font\numexpr"245F+#1\relax
       \symbol{\numexpr"245F+#1\relax}%
     \else\textcircled{#1}\fi
   \else\textcircled{#1}\fi}}
\renewcommand\thefootnote{\ysu@circledfootnote{\value{footnote}}}
\renewcommand\footnotesize{\@setfontsize\footnotesize{10.5bp}{18bp}}
\newtheorem{them}{定理}[chapter]
\providecommand\themautorefname{定理}
\renewcommand\proofname{证明}

\ExplSyntaxOn
\prop_new:N \g_ysu_info_prop
\keys_define:nn {ysu/info}
  {
    title .code:n = \prop_gput:Nnn \g_ysu_info_prop {title}{#1},
    title-en .code:n = \prop_gput:Nnn \g_ysu_info_prop {title-en}{#1},
    author .code:n = \prop_gput:Nnn \g_ysu_info_prop {author}{#1},
    author-en .code:n = \prop_gput:Nnn \g_ysu_info_prop {author-en}{#1},
    supervisor .code:n = \prop_gput:Nnn \g_ysu_info_prop {supervisor}{#1},
    supervisor-en .code:n = \prop_gput:Nnn \g_ysu_info_prop {supervisor-en}{#1},
    co-supervisor .code:n = \prop_gput:Nnn \g_ysu_info_prop {co-supervisor}{#1},
    co-supervisor-en .code:n = \prop_gput:Nnn \g_ysu_info_prop {co-supervisor-en}{#1},
    thesis-type .code:n = \prop_gput:Nnn \g_ysu_info_prop {thesis-type}{#1},
    classification .code:n = \prop_gput:Nnn \g_ysu_info_prop {classification}{#1},
    udc .code:n = \prop_gput:Nnn \g_ysu_info_prop {udc}{#1},
    confidentiality .code:n = \prop_gput:Nnn \g_ysu_info_prop {confidentiality}{#1},
    cover-date .code:n = \prop_gput:Nnn \g_ysu_info_prop {cover-date}{#1},
    defense-date .code:n = \prop_gput:Nnn \g_ysu_info_prop {defense-date}{#1},
    submission-date-en .code:n = \prop_gput:Nnn \g_ysu_info_prop {submission-date-en}{#1},
    defense-date-en .code:n = \prop_gput:Nnn \g_ysu_info_prop {defense-date-en}{#1},
    keywords .code:n = \prop_gput:Nnn \g_ysu_info_prop {keywords}{#1},
    keywords-en .code:n = \prop_gput:Nnn \g_ysu_info_prop {keywords-en}{#1},
  }
\NewDocumentCommand\YSUSetup{m}{\keys_set:nn {ysu/info}{#1}}
\NewExpandableDocumentCommand\YSUInfo{m}{\prop_item:Nn \g_ysu_info_prop {#1}}
\NewDocumentCommand\ysu@ifinfo{m+m}
  {\tl_if_blank:eF {\YSUInfo{#1}} {#2}}
\NewExpandableDocumentCommand\ysu@submissiondateen{}
  {
    \tl_if_blank:eTF {\YSUInfo{submission-date-en}}
      {\YSUInfo{defense-date-en}}
      {\YSUInfo{submission-date-en}}
  }
\NewDocumentCommand\ysu@distributed{m}
  {\hbox_to_wd:nn {112bp} {\tl_map_inline:nn {#1} {##1\hfil}\unskip}}
\ExplSyntaxOff
\YSUSetup{confidentiality=公开}
\NewExpandableDocumentCommand\Author{}{\YSUInfo{author}}
\NewExpandableDocumentCommand\AuthorEn{}{\YSUInfo{author-en}}
\AtBeginDocument{\hypersetup{pdftitle={\YSUInfo{title}},pdfauthor={\Author}}}

\NewDocumentCommand\MakeCover{}{%
  \clearpage\thispagestyle{empty}%
  \begingroup\centering\parindent=0pt
  \vspace*{26bp}%
  \includegraphics[width=200.3bp]{images/ysu-logo.jpg}\par
  \vspace{37bp}%
  {\heiti\bfseries\ysu@font{36}{42}硕\enspace 士\enspace 学\enspace 位\enspace 论\enspace 文\par}
  \vspace{7bp}%
  {\ysu@font{18}{22}\ysu@englishpunctuation MASTER’S DISSERTATION\par}
  \vspace{5bp}%
  {\heiti\ysu@font{18}{22}（\,专\enspace 业\enspace 学\enspace 位\,）\par}
  \vspace{36bp}%
  \begin{tabularx}{.84\textwidth}{@{}p{90bp}@{\hspace{10bp}}X@{}}
    \heiti\ysu@font{18}{26}论文题名 & \kaishu\ysu@font{18}{26}\YSUInfo{title}
  \end{tabularx}\par
  \vfill
  \begin{tabularx}{.84\textwidth}{@{}p{90bp}@{\hspace{10bp}}X@{}}
    \heiti\ysu@font{18}{26}作者姓名 & \kaishu\ysu@font{18}{26}\Author \\[19.5bp]
    \heiti\ysu@font{18}{26}学科专业 & \kaishu\ysu@font{18}{26}控制工程 \\[19.5bp]
    \heiti\ysu@font{18}{26}指导教师 & \kaishu\ysu@font{18}{26}\YSUInfo{supervisor}
  \end{tabularx}\par
  \vspace{0bp plus .65fill}%
  {\ysu@font{18}{22}\YSUInfo{cover-date}\par}
  \vspace{16bp}%
  \endgroup\clearpage
}

\newcommand\ysu@titlerow[2]{%
  {\heiti\ysu@font{14}{18}\ysu@distributed{#1}}&{\heiti\ysu@font{14}{18}：}& #2\\[10bp]}
\newcommand\ysu@chinesetitle{%
  \thispagestyle{empty}%
  \begingroup\parindent=0pt
  \noindent 中图分类号：\YSUInfo{classification}\hfill
    \makebox[100bp][l]{学校代码：10216}\par
  \noindent UDC：\YSUInfo{udc}\hfill
    \makebox[100bp][l]{密级：\YSUInfo{confidentiality}}\par
  \vspace{50bp}%
  \centering
  {\songti\bfseries\ysu@font{18}{22}专业学位硕士学位论文\par}
  \vspace{11bp}%
  {\songti\ysu@font{16}{22}（\YSUInfo{thesis-type}）\par}
  \vspace{27bp}%
  {\heiti\ysu@font{22}{29}\YSUInfo{title}\par}
  \vfill
  \begin{tabular}{@{}l@{}l@{\hspace{5bp}}p{134bp}@{}}
    \ysu@titlerow{硕士研究生}{\ysu@font{14}{18}\Author}
    \ysu@titlerow{导师}{\ysu@font{14}{18}\YSUInfo{supervisor}}
    \ysu@ifinfo{co-supervisor}{\ysu@titlerow{副导师}{\ysu@font{14}{18}\YSUInfo{co-supervisor}}}
    \ysu@titlerow{申请学位}{\ysu@font{14}{18}电子信息硕士}
    \ysu@titlerow{学科专业}{\ysu@font{14}{18}控制工程}
    \ysu@titlerow{所属学院}{\ysu@font{14}{18}电气工程学院}
    \ysu@titlerow{答辩日期}{\ysu@font{14}{18}\YSUInfo{defense-date}}
    \ysu@titlerow{授予学位单位}{\ysu@font{14}{18}燕山大学}
  \end{tabular}\par
  \vspace{48bp}%
  \endgroup\clearpage
}
\newcommand\ysu@englishtitle{%
  \thispagestyle{empty}%
  \begingroup\centering\parindent=0pt
  \ysu@englishpunctuation
  \vspace*{22bp}%
  {\bfseries\ysu@font{18}{21}\YSUInfo{title-en}\par}
  \vfill
  {\ysu@font{15}{34}%
    A dissertation submitted to\par
    Yanshan University\par
    in partial fulfillment of the requirement for the degree of\par
    Master of Electronic and Information Engineering\par
    in Control Engineering\par
    By\par
    \AuthorEn\par
    Supervisor: \YSUInfo{supervisor-en}\par
    \ysu@ifinfo{co-supervisor-en}{Assistant Supervisor: \YSUInfo{co-supervisor-en}\par}}
  \vfill
  {\bfseries\ysu@font{15}{34}%
    School of Electrical Engineering, Yanshan University\par
    \ysu@submissiondateen\par}
  \vspace{20bp}%
  \endgroup\clearpage
}
\NewDocumentCommand\MakeTitle{}{\clearpage\ysu@chinesetitle\ysu@englishtitle}

\newcommand\ysu@statementheading[1]{%
  {\centering\heiti\ysu@font{16}{22}#1\par}\vspace{22bp}}
\newcommand\ysu@signature[1]{%
  \par\noindent\hspace{.19\textwidth}#1\hspace{5em}日期：\quad 年\quad 月\quad 日\par}
\NewDocumentCommand\MakeOriginality{}{%
  \clearpage\thispagestyle{empty}%
  \ysu@statementheading{燕山大学硕士学位论文原创性声明}%
  本人郑重声明：此处所提交的硕士学位论文《\YSUInfo{title}》，是本人在导师指导下，在燕山大学攻读硕士学位期间独立进行研究工作所取得的成果。论文中除已注明部分外不包含他人已发表或撰写过的研究成果。对本文的研究工作作出重要贡献的个人和集体，均已在文中以明确方式注明。本声明的法律结果将完全由本人承担。\par
  \vspace{22bp}\ysu@signature{作者签字：}
  \vspace{60bp}%
  \ysu@statementheading{燕山大学硕士学位论文使用授权书}%
  《\YSUInfo{title}》系本人在燕山大学攻读硕士学位期间在导师指导下完成的硕士学位论文。本论文的研究成果归燕山大学所有，本论文的研究内容不得以其他单位的名义发表。本人完全了解燕山大学关于保存、使用学位论文的规定，同意学校保留并向有关部门送交论文的复印件和电子版本，允许论文被查阅和借阅。本人授权燕山大学，可以采用影印、缩印或其他复制手段保存论文，可以公布论文的全部或部分内容。\par
  \vspace{14bp}%
  \noindent\hspace{10\ccwd}保密\(\square\)，在\quad 年解密后适用本授权书。\par
  本学位论文属于\par
  \noindent\hspace{10\ccwd}不保密\(\square\)。\par
  （请在以上相应方框内打“√”）\par
  \vspace{22bp}\ysu@signature{作者签名：}
  \vspace{22bp}\ysu@signature{导师签名：}
  \clearpage
}

\newcommand\ysu@abstractstart[2]{%
  \clearpage\phantomsection\addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{}%
  \vspace*{10bp}%
  {\centering\ysu@font{18}{22}#2\par}\nobreak\vspace{22bp}}
\newcommand\ysu@abstractfield[2]{%
  \par\noindent\settowidth{\@tempdima}{#1}%
  \hangindent=\@tempdima\hangafter=1 #1#2\par}
\NewDocumentEnvironment{abstract}{}{%
  \ysu@abstractstart{摘要}{\heiti\YSUInfo{title}}%
  \markboth{摘\quad 要}{}%
  \noindent{\heiti 摘要}：\ignorespaces
}{%
  \ysu@abstractfield{{\heiti 关键词：}}{\YSUInfo{keywords}}%
  \ysu@abstractfield{{\heiti 分类号}：}{\YSUInfo{classification}}%
  \clearpage
}
\NewDocumentEnvironment{abstractEn}{}{%
  \ysu@englishpunctuation
  \ysu@abstractstart{Abstract}{\bfseries\YSUInfo{title-en}}%
  \noindent\textbf{Abstract: }\ignorespaces
}{%
  \ysu@abstractfield{\textbf{Keywords: }}{\YSUInfo{keywords-en}}%
  \ysu@abstractfield{\textbf{Classification: }}{\YSUInfo{udc}}%
  \clearpage
}

\newcommand\ysu@unnumberedchapter[2]{%
  \chapter*{#1}\markboth{#1}{}\addcontentsline{toc}{chapter}{#2}}
\NewDocumentEnvironment{conclusion}{}{\chapter{结论}}{}
\NewDocumentEnvironment{bibprint}{}{%
  \ysu@unnumberedchapter{参考文献}{参考文献}}{}
\renewcommand\bibfont{\normalfont\songti\ysu@font{10.5}{22}}
\setlength\bibitemsep{0pt}
\NewDocumentEnvironment{appendices}{}{\appendix}{}
\NewDocumentEnvironment{symbols}{}{%
  \ysu@unnumberedchapter{物理量名称及符号表}{物理量名称及符号表}%
  \begin{description}}{\end{description}}
\NewDocumentEnvironment{publications}{}{%
  \ysu@unnumberedchapter{攻读硕士学位期间取得的成果}{攻读硕士学位期间取得的成果}%
  \begin{refsection}[reference/pub.bib]}{\end{refsection}}
\NewDocumentCommand\pubsection{m}{\par\noindent\textbf{#1}\par\nobreak\vspace{6bp}}
\NewDocumentEnvironment{thesisindex}{}{%
  \ysu@unnumberedchapter{索引}{索引}%
  \begin{multicols}{2}\begin{description}}{%
  \end{description}\end{multicols}}
\NewDocumentEnvironment{acknowledgements}{}{%
  \ysu@unnumberedchapter{致\quad 谢}{致谢}}{}

