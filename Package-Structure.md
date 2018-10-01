For those who wish to contribute to __MarkDoc__, this document can behave as a quick reference to different source files included in the package. 

The main engine of MarkDoc is __markdoc.ado__. This program calls many other programs as well to keep the syntax coherent. Here, these commands are explained. 

### Dynamic document and dynamic slides

The programs involved with making dynamic documents and slides are the same. __markdoc.ado__ takes care of translating SMCL log files and generating these documents. However, if a do-file is specified as a source, `markdoc` will call `rundoc` program, defined in __rundoc.ado__. `rundoc` is called for executing Stata commands in a particular way to allow _passive dynamic text_. 

### Dynamic Stata help files (sthlp)

For producing Stata help files and SMCL files, you should read __sthlp.ado__, 
__markup.ado__, and __md2smcl.ado__. Here is a description of other script files:

Other files
-----------

- _markdocversion.ado_ checks the new updates available for MarkDoc, if there is any  
- _markdoccheck.ado_ checks the required third-party software on the machine and if the __install__ option is specified, 
it install the required software  
- _markdocpandoc.ado_ installs [Pandoc](http://pandoc.org/) automatically, if the __install__ option is specified and the software is not found
- _markdocwkhtmltopdf.ado_ installs [wkhtmltopdf](http://wkhtmltopdf.org/) automatically, if the __install__ option is specified and the software is not found
