**MarkDoc** is a general-purpose literate programming package for Stata. **MarkDoc** is very simple and intuitive to use and it supports creating dynamic documents interactively. The software has a considerable focus on making literate programming easy and intuitive for newbies. Moreover, it greatly values the readability of the source code and thus provide several options to keep the source code as plain as possible. Therefore, __MarkDoc__ can be taught to undergraduate students in introductory statistics courses to boost active learning, document code, and practice statistical reporting. Based on my personal experiences in teaching statistics students enjoy taking notes in their script files and writing dynamic documents. 

Not only students, but also lecturers can get benefit from __MarkDoc__ for creating dynamic presentation slides, directly from Stata, which makes their slides to be easily updatable, reusable, and easy to create. Finally, advanced Stata programmers, can get benefit from __MarkDoc__ for creating Stata help files in (_sthlp_) or pdf package vignette from their source code. 

Resources
---------

* [Journal Article](http://haghish.com/resources/pdf/Haghish_MarkDoc.pdf)
* [Homepage](http://haghish.com/markdoc)
* [Release Notes](https://github.com/haghish/MarkDoc/releases)
* [Examples](https://github.com/haghish/MarkDoc/tree/master/Examples)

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
3. dynamic presentation slides (*pdf*, *slidy*, *dzslide*)
4. Stata help files(*sthlp*, *smcl*). 

__MarkDoc__ produces these document formats in several ways. Classically, __MarkDoc__ takes a Stata _smcl_ log file and converts it to any of the supported formats which are shown below. 

<a href="https://github.com/haghish/MarkDoc/blob/master/Resources/images/markdoc_smcl.png"><img src="https://github.com/haghish/MarkDoc/blob/master/Resources/images/markdoc_smcl.png" align="left" width="200" hspace="10" vspace="6"></a>

In this case, __MarkDoc__ processes the smcl file, which has a **.smcl** suffix and produces the document. The smcl file can be written in any of the supported markup languages which are Markdown ()default), html, latex. A smcl log file that is written with Markdown can be converted to *pdf*, *docx*, *tex*, *html*, *odt*, *epub*, and *markdown*. If the smcl log file is written in html or latex, only a pdf and html or latex document can be exported respectively. Therefore, to get the maximum format compatibility from __MarkDoc__, [Writing with Markdown](http://www.haghish.com/statistics/stata-blog/reproducible-research/dynamic_documents/markdown.php) is recommended compared to [LaTeX](http://www.haghish.com/statistics/stata-blog/reproducible-research/dynamic_documents/latex.php) or html.

<br>

<a href="https://github.com/haghish/MarkDoc/blob/master/Resources/images/markdoc_source.png"><img src="https://github.com/haghish/MarkDoc/blob/master/Resources/images/markdoc_source.png" align="left" width="200" hspace="10" vspace="6"></a>

In addition, __MarkDoc__ can also create a dynamic document, presentation slides, or package documentation from Stata script files which have the **.do**, **.ado**, and **.mata** suffix. Similarly, the documentations can be written in Markdown, html, or latex. However, for exporting Stata help files, only Markdown, smcl, or a combination of these two markup languages can be used to create **.sthlp** files. While html and latex can be used for creating package vignettes, it seems more plausible to write the documentation by combining smcl and Markdown, which on the one hand can greatly simplifies writing Stata help files and on the other, ensures that the help file can have the flexibility of the smcl language when it is needed. 

<br>

<a href="https://github.com/haghish/MarkDoc/blob/master/Resources/images/rundoc.png"><img src="https://github.com/haghish/MarkDoc/blob/master/Resources/images/rundoc.png" align="left" width="200" hspace="10" vspace="6"></a>

To make the dynamic document reproducible, it was required to begin the _do-file_ with opening a smcl log and optionally, closing the log file at the end of the do-file. Although, if the smcl log-file is open, __MarkDoc__ can also convert it to any format interactively, without requiring it to be closed or re-executed. This procedure was very convenient because `markdoc` command could be included in the _do-file_. However, the package also provides an alternative method for creating dynamic documents, which requires compiling the dynamic document in a way **to ensure that the script file defines all of the objects (dataset, variables, scalars, macros) that are used in the analysis**.  










        
Author
------
  **E. F. Haghish**  
  Center for Medical Biometry and Medical Informatics
  University of Freiburg, Germany      
  _haghish@imbi.uni-freiburg.de_     
  _http://www.haghish.com/markdoc_  
  _[@Haghish](https://twitter.com/Haghish)_   
  

Finally, in order to use a document conversion (i.e. exporting Microsoft Word, PDF, HTML, LaTeX, ePub, etc,...) __MarkDoc__ requires two additional third-party software which are [Pandoc](http://pandoc.org/) and [wkhtmltopdf](http://wkhtmltopdf.org/). Furthermore, for Typesetting LaTeX documents, a [complete distribution of LaTeX](https://latex-project.org/ftp.html) is required. The complete guide for installing them is provided in the MarkDoc help file and also, 
[__MarkDoc Homepage__ ](http://www.haghish.com/statistics/stata-blog/reproducible-research/markdoc.php)
    

Additional script files
-----------------------

__MarkDoc__ requires 3 other script files from Weaver package which are __`img`__, __`txt`__, and __`tbl`__. These files are 
required for dynamically inserting image, writing dynamic text/markup, and creating dynamic tables. For updating these
files see the Weaver package


Package Structure
-----------------

The main engine of MarkDoc is __markdoc.ado__. For producing Stata help files and SMCL files, you should read __sthlp.ado__, 
__markup.ado__, and __markdown.ado__. Here is a description of other script files:

_markdocversion.ado_ checks the new updates available for MarkDoc, if there is any  
_markdoccheck.ado_ checks the required third-party software on the machine and if the __install__ option is specified, 
it install the required software  
_markdocpandoc.ado_ installs [Pandoc](http://pandoc.org/) automatically, if the __install__ option is specified and the software is not found
_markdocwkhtmltopdf.ado_ installs [wkhtmltopdf](http://wkhtmltopdf.org/) automatically, if the __install__ option is specified and the software is not found

