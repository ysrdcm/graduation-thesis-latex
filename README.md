# 燕山大学控制工程专业硕士学位论文 LaTeX 模板

适用于燕山大学电气工程学院 085406 控制工程专业，申请学位为电子信息硕士。版式以学院 Word 模板为准，学院模板未明确之处采用《燕山大学研究生学位论文撰写规范（2024 版）》。

## 编译

在模板目录中使用 XeLaTeX 和 Biber。系统需安装宋体（SimSun）、黑体（SimHei）、楷体（KaiTi）和 Times New Roman。Windows 下可用 PowerShell 执行：

~~~powershell
latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
~~~

手动编译顺序：

~~~powershell
xelatex -interaction=nonstopmode -halt-on-error main.tex
biber main
xelatex -interaction=nonstopmode -halt-on-error main.tex
xelatex -interaction=nonstopmode -halt-on-error main.tex
~~~

涉及目录、脚注分页或交叉引用变化时，继续运行 XeLaTeX 至日志稳定，或由 latexmk 自动处理。

## 填写

- 在 main.tex 的 \YSUSetup 填写中英文题名、作者、导师、论文类型、分类号、日期及关键词。没有副导师时将两个副导师字段留空。论文类型填写实际类型，例如应用研究、产品研发或工程设计。中文题名页的 defense-date 填答辩日期，英文题名页的 submission-date-en 填英文提交日期。旧配置中的 defense-date-en 可继续作为英文日期的后备值。
- 在 chapters/abstract.tex 填写内容对应的中英文摘要。中文摘要一般为 500～650 字，关键词 3～8 个。两个摘要的标签、关键词及分类号由文档类生成。
- 在 chapters 中编写正文。按 LaTeX 语义使用 \chapter、\section、\subsection 和 \subsubsection。结论自动计入章编号。很长的章标题可用 \chapter[短标题]{完整标题} 为目次和页眉指定短标题。
- 中文正文中的英文片段若含弯引号、撇号或省略号，可用 \EnglishText{...} 按英文标点排版。例如控制器的英文别称可写为 \EnglishText{“observer’s controller”}。
- 将图题放在图下，表题放在表上。表格可用 booktabs 的三线表。跨页表可用 longtable，在 \endfirsthead 和 \endhead 之间使用 \ContinuedTableCaption 并重复表头。公式用 equation 和 \eqref 编号及引用。
- 在 reference/main.bib 中录入参考文献，正文用 \cite 生成顺序编码上标，用 \cite[101--108]{文献键} 标注引文页码，直接提及文献时用 \parencite{文献键} 生成与正文排齐的编号。在 reference/pub.bib 和 misc/4_pub.tex 中填写成果。按需启用 main.tex 中的附录、物理量名称及符号表和索引，最后填写致谢。启用索引时，条目依次按中文拼音和英文字母排列，页码用 \pageref 引用正文位置。
- 胶装时，封面、中英文题名页和声明页单面打印，中文摘要起双面打印。中文摘要、目次和正文第 1 章从右页开始。若单独打印前后两段，分段位置以中文摘要的起页为准。签名前核对声明和授权内容。硕士论文无需印制书脊。

文档类入口为 ysuthesis.cls，校名图样 images/ysu-logo.jpg 来自学院 Word 模板。
