
qui log using "MarkDoc Manual", replace smcl


//IMPORT ../MarkDoc.wiki/Home.md

/***
Help
====
***/

//IMPORT ../MarkDoc.wiki/Help.md

qui log c
markdoc "MarkDoc Manual" , markup(markdown) export(html) replace statax 		///
style("stata") title("MarkDoc Manual ") author("E. F. Haghish ") 				///
affiliation("Department of Mathematics and Computer Science") 					///
address("University of Southern Denmark") toc
