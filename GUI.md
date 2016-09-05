MarkDoc includes a dialog box (GUI), which not only makes working with the package easier, but also shows all of the potential of the package for writing dynamic documents, dynamic presentation slides, and Stata help files and package vignette. To begin using the GUI, type:

    . db markdoc

The command will open the following window:

<center>
<a href="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_markdoc.png"><img src="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_markdoc.png"  width="400" hspace="10" vspace="6"></a>
</center>

You can select a smcl log-file or a do-file to produce your dynamic document. The default markup is __Markdown__ but you can change that to HTML or LaTeX. The GUI also includes tips. By holding your mouse pointer on an object in the GUI, the tip will appear. For example, if you hold your pointer on the "Markup language", the following box will appear: 

<center>
<a href="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_help.png"><img src="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_help.png"  width="400" hspace="10" vspace="6"></a>
</center>

MarkDoc GUI is divided into three main tabs, which also demonstrates the three separate engines of the package. The second tab is for creating PDF or HTML-based presentation slides. 

<center>
<a href="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_slide.png"><img src="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_slide.png"  width="400" hspace="10" vspace="6"></a>
</center>

The presentation slide also has a [YAML generator](http://yaml.org/) GUI, which allows detailed styling of the PDF presentation slides. 

<center>
<a href="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_yaml.png"><img src="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/gui_yaml.png"  width="400" hspace="10" vspace="6"></a>
</center>

When you generate the YAML, you should save to a text file, which looks like the image below:

<center>
<a href="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/yaml.png"><img src="https://raw.githubusercontent.com/wiki/haghish/MarkDoc/images/yaml.png"  width="400" hspace="10" vspace="6"></a>
</center>

Next, you can use the text file as a layout template or simply, copy-paste the code within the special MarkDoc notation (i.e. "__/***__" and "___***/__") in the source code: