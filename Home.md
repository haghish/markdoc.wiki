**MarkDoc** is a general-purpose literate programming package for Stata. **MarkDoc** is very simple and intuitive to use and it supports creating dynamic documents interactively. The software has a considerable focus on making literate programming easy and intuitive for newbies. Moreover, it greatly values the readability of the source code and thus provide several options to keep the source code as plain as possible. Therefore, __MarkDoc__ can be taught to undergraduate students in introductory statistics courses to boost active learning, document code, and practice statistical reporting. Based on my personal experiences in teaching statistics students enjoy taking notes in their script files and writing dynamic documents.

Not only students, but also lecturers can get benefit from __MarkDoc__ for creating dynamic presentation slides, directly from Stata, which makes their slides to be easily updatable, reusable, and easy to create. Finally, advanced Stata programmers, can get benefit from __MarkDoc__ for creating Stata help files in (_sthlp_) or pdf package vignette from their source code.

Resources
---------

<a href="https://github.com/haghish/markdoc/raw/master/Help/Help.pdf"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/help4.png" width="14px" height="14px"  align="left">MarkDoc package vignette (PDF)</a>


<a href="http://www.stata-journal.com/article.html?article=pr0064"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/pdf.png" width="14px" height="14px"  align="left" >Journal Article</a>

<a href="https://github.com/haghish/MarkDoc/tree/master/Examples"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/walk.png" width="14px" height="14px"  align="left">Examples</a>


<a href="https://github.com/haghish/markdoc/tree/master/Torture_test"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/test.png" width="14px" height="14px"  align="left" >Torture tests</a>

<a href="https://github.com/haghish/MarkDoc/releases"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/list.png" width="14px" height="14px"  align="left" >Release notes</a>

<a href="https://github.com/haghish/markdoc/wiki/Package-Structure"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/work.png" width="14px" height="14px"  align="left" >MarkDoc engine structure</a>

<a href="http://www.statalist.org"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/help2.png" width="14px" height="14px"  align="left">Need help? Ask your questions on statalist.org</a>

<a href="http://www.haghish.com/contact.php"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/professor.png" width="14px" height="14px"  align="left" ><b>Need more help</b>? Contact the author to plan a workshop in your department or company</a>

<br>

Features
--------

__MarkDoc__ has several unique features which makes it an ideal package for practicing literate programming at any level, from a complete newbie to an advanced programmer. In brief, it can:

- highlight the syntax of Stata commands in HTML and PDF
- Produce dynamic documents in several formats by:
    - converting _smcl_ log file to any format
    - actively reproducing a dynamic document from a _do-file_
- Produce presentation slides in PDF or HTML
- Produce Stata package help files (sthlp) or package vignette (pdf, html, latex, docx, ...) from the source code
- Render LaTeX mathematical notations in Microsoft Word docx, OpenOffice odt, html, and pdf
- Capture a graph automatically from Stata and include it in the dynamic document or slides
- Include a stored image in the dynamic document
- Create dynamic tables
- Write dynamic text for interpreting the results
- Specify what commands or results should be included in the dynamic document
- Include external text files (markdown, LateX, html, smcl, etc.) in the dynamic document
- Provide a "standard" template with descriptions for creating template help files


Formats
--------

The main idea of __MarkDoc__ is that a single documentation format and a markup language should be able to produce a variety of document formats from the same source. For example, a graduate student should be able to produce an HTML output from a source code written with [Markdown](https://daringfireball.net/projects/markdown/syntax) and also, use the same source to create a PDF analysis report, presentation slides, a LaTeX document, or a Microsoft Word document. This range of supported document formats makes "reusing" the documentation easy because a single format can be used for creating a variety of formats.

However, in addition to Markdown, __MarkDoc__ recognizes 3 other markup languages for documentation which are LaTeX, HTML, and SMCL. **MarkDoc** applies the same format for documentation and can produce:

1. dynamic analysis document (*pdf*, *docx*, *tex*, *html*, *odt*, *epub*, *markdown*)
2. Stata package vignette (*pdf*, *docx*, *tex*, *html*, *odt*, *epub*, *markdown*)
3. dynamic presentation slides (*pdf*, *slidy*)
4. Stata help files(*sthlp*, *smcl*).

__MarkDoc__ produces these document formats in several ways. Classically, __MarkDoc__ takes a Stata _smcl_ log file and converts it to any of the supported formats which are shown below.

<center>
<a href="https://github.com/haghish/MarkDoc/blob/master/Resources/images/markdoc_smcl.png"><img src="https://raw.githubusercontent.com/haghish/MarkDoc/master/Resources/images/markdoc_smcl.png"  width="200" hspace="10" vspace="6"></a>
</center>

In this case, __MarkDoc__ processes the smcl file, which has a **.smcl** suffix and produces the document. The smcl file can be written in any of the supported markup languages which are Markdown ()default), html, latex. A smcl log file that is written with Markdown can be converted to *pdf*, *docx*, *tex*, *html*, *odt*, *epub*, and *markdown*. If the smcl log file is written in html or latex, only a pdf and html or latex document can be exported respectively. Therefore, to get the maximum format compatibility from __MarkDoc__, [Writing with Markdown](http://www.haghish.com/statistics/stata-blog/reproducible-research/dynamic_documents/markdown.php) is recommended compared to [LaTeX](http://www.haghish.com/statistics/stata-blog/reproducible-research/dynamic_documents/latex.php) or html.

<br>

<center>
<a href="https://github.com/haghish/MarkDoc/blob/master/Resources/images/markdoc_do.png"><img src="https://raw.githubusercontent.com/haghish/MarkDoc/master/Resources/images/markdoc_do.png" width="200" hspace="10" vspace="6"></a>
</center>

To ensure the analysis is **really reproducible**, converting a smcl file to a document is not enough. Instead a very restricted procedure is required to ensure the do-file loads the dataset that it uses for the analysis. In other words, the literate programming package should imagine there is no dataset loaded in Stata and then executes the do-file in a cleared workspace. When __MarkDoc__ is given a Stata _do-file_, it executes the the script file in a new workspace and produces the dynamic document or presentation slides in any of the supported formats.

<br>

<center>
<a href="https://github.com/haghish/MarkDoc/blob/master/Resources/images/markdoc_source.png"><img src="https://raw.githubusercontent.com/haghish/MarkDoc/master/Resources/images/markdoc_source.png" width="200" hspace="10" vspace="6"></a>
</center>

In addition, __MarkDoc__ can also create a dynamic document, presentation slides, or package documentation from Stata script files which have the **.do**, **.ado**, and **.mata** suffix. Similarly, the documentations can be written in Markdown, html, or latex. However, for exporting Stata help files, only Markdown, smcl, or a combination of these two markup languages can be used to create **.sthlp** files. While html and latex can be used for creating package vignettes, it seems more plausible to write the documentation by combining smcl and Markdown, which on the one hand can greatly simplifies writing Stata help files and on the other, ensures that the help file can have the flexibility of the smcl language when it is needed.


Dialog box
----------

<center>
<a href="https://github.com/haghish/MarkDoc/wiki/GUI"><img src="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_markdoc.png"  width="300" hspace="10" vspace="6"></a>
</center>

To further facilitate using __MarkDoc__ in classrooms, a dialog box was written for Stata, which also shows the options and features of Stata. The dialog box is currently only supporting the _dynamic document_ engine of __MarkDoc__.

To use the dialog box, type:

    db markdoc

Recently, a new engine was developed for MarkDoc that runs independent of any third-party software. To lunch the GUI for the new engine, which is called `mini`, type:

    db mini

<center>
<a href="https://github.com/haghish/MarkDoc/wiki/GUI"><img src="https://github.com/haghish/markdoc/raw/master/Resources/images/mini.png"  width="300" hspace="10" vspace="6"></a>
</center>

You can read more about [the dialog box here](https://github.com/haghish/MarkDoc/wiki/GUI).

<br>
