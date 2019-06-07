__markdoc__ also introduces a few handy markers for annotating the document, regardless of the markup language 
you use to write the document (Markdown, Tex, HTML). These markers can be used to specify what parts of the 
code should or should not appear in the dynamic document. The table below provides a brief summary of these 
annotating markers. in general, comments - unless they appear after a command - will be ignored in the dynamic document. However, the markers mentioned below are __"special comments"__ that will influence the markdoc process.


| Marker                  | Description                                                                  |
|-------------------------|------------------------------------------------------------------------------|
| __/***__                | on a separate line; start a documentation block                              |
| __***/__                | on a separate line; ends a documentation block                               |
| __/**/__                | only include the output in the dynamic document and hide the comment         |
| __/***/__               | only include the command in the dynamic document and hide the output         |
| __//OFF__               | Exclude everything that follows from the document                            |
| __//ON__                | Include everything that follows in the document                              |
| __//IMPORT__ _filename_ | Appending external text file (Markdown, HTML, LaTeX) to the dynamic document |


Examples
========

Example of writing a documentation block

       /***
       Text heading
       ============
     
       subheading
       ---------- 
     
       When you write a dynamic document in markdoc, place text between
       the "/***" and "***/" signs. But they should be placed on separate lines,
       as shown in this example.
       ***/

Using the __//OFF__ and __//ON__, you can exclude anything in between. In the example below, none of the commands and outputs will appear in the document, although it will be executed by Stata.

~~~
. //OFF
. clear
. sysuse auto
. summarize price
. //ON
~~~
