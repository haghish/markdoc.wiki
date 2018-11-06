* ----------------------------------------------------------
*
* 
* https://github.com/haghish/markdoc.wiki.git 
* and then execute the file after setting your working 
* directory to the "markdoc.wiki"
* ----------------------------------------------------------

qui log using "MarkDoc Manual", replace smcl

/***
---

>  This manual is created from GitHub Wiki documentations
automatically. GitHub Wiki is a very convenient way to 
document a software. Using 
[`markdoc`]("https://github.com/haghish/markdoc/"), you 
can convert the documentation to PDF, HTML, or even Stata 
help files (`sthlp`). Read more about `markdoc` on 
<https://github.com/haghish/markdoc/>

---
***/


//IMPORT ./Home.md   

/***
# Installation

---
***/ 

//IMPORT ./installation.md  

/***
### `weave setup` command

---
***/ 

//IMPORT ./weave-setup.md  

/***
# GUI

---
***/

//IMPORT ./GUI.md  

/***
# Dynaic Text

---
***/

//IMPORT ./Dynamic-text.md


/***
# Additional Commands

---
***/

//IMPORT ./Additional-Commands.md


/***
### `img` Commands

---
***/

//IMPORT ./img.md

/***
### `tbl` Commands

---
***/

//IMPORT ./tbl.md

/***
### `txt` Commands

---
***/

//IMPORT ./txt.md

/***
### `pandoc` Commands

---
***/

//IMPORT ./pandoc.md

/***
### `wkhtmltopdf` Commands

---
***/

//IMPORT ./wkhtmltopdf.md


/***
# Tutorials

---
***/

//IMPORT ./Tutorials.md

/***
### Markdown tutorial

---
***/

//IMPORT ./Markdown-tutorial.md

/***
### Creating tables

---
***/

//IMPORT ./Creating-tables.md

/***
# Package structure

---
***/

//IMPORT ./Package-Structure.md


qui log c

markdoc "MarkDoc Manual" , markup(markdown) export(html) replace statax         ///
style("stata") title("MarkDoc Wiki Manual (v. 4.0.0) ") author("E. F. Haghish ") 			///
affiliation("Department of Mathematics and Computer Science") 					///
address("University of Southern Denmark") toc





