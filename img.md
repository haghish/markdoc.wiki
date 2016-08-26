#### Description
All markup languages supported by __MarkDoc__ can include images from the disk or internet in the dynamic document. For example, if you are writing with Markdown:

    ![image description](path/to/the/image)

if you are writing with LaTeX:

    \includegraphics{path/to/the/image}

and if you are writing with HTML:

    <img src="oath/to/the/image" >

And to add an image dynamically, you can use the [__`txt`__](https://github.com/haghish/MarkDoc/wiki/txt) command to 
write the markup syntax:

    txt ![image description](path/to/the/image)

Using a markup language for importing the an image requires two steps:

1. saving a graph from Stata to the disk
2. including the graph to the dynamic document

This procedure can be further simplified, using the __`img`__ command which can automatically capture the current 
graph from Stata and include it in the dynamic document. This command is borrowed from the 
[Weaver package](http://www.haghish.com/statistics/stata-blog/reproducible-research/weaver.php). 

#### Features

To make __MarkDoc__ a suitable literate programming package for teaching statistics, 
even in introductory courses, the __`img`__ command was written to eliminate the 
need of learning a markup language for importing and styling images in the dynamic document. 
The command can:

1. Automatically capture the current graph from Stata and include it in the dynamic document
2. Include a figure from the disk/internet in the dynamic document
3. Resize the width and the height of the image in the dynamic document
4. Align the image to the left (default) or center of the document
5. Add a graph description 

#### Syntax

Import graphical files in the dynamic document

    img [using filename] [, markup(str) title(str) width(int) height(int) left center ]

Automatically include the current graph from Stata in the dynamic document
        
    img [, markup(str) title(str) width(int) height(int) left center ]


##### Options

| __Options__ | __Description__                                                      |
|-------------|----------------------------------------------------------------------|
| markup(str) | specify the markup language that should be added to the smcl log     |
| tittle(str) | specify a header string (title) for the figure                       |
| width(int)  | define the width of the figure                                       |
| hight(int)  | define the hight of the figure                                       |
| left        | aligns the figure to the left-side of the dynamic document (default) |
| center      | aligns the figure to the center of the dynamic document              |

#### Examples

The __`img`__ command prints the required markup language in the smcl log to import a figure in the 
dynamic document. If the `filename` is not specified, __`img`__ automatically captures the current graph 
from Stata and includes it in the dynamic document. For example:

    . sysuse auto
    . histogram price
    . img
    >![](Weaver-figure/figure_2.png)

In this example, __`img`__ has stored the current graph in a directory called __Weaver-figure__ and then 
prints a markup syntax for importing the image in the dynamic document. If you are writing the documentation 
using LaTeX, you have to change the markup language using the `markup()` option:

    . img, markup(latex)
    >\begin{figure}[h]
    >\centering
    >\includegraphics[width=350px, height=250px]{Weaver-figure/f
    > igure_3.png}
    >\end{figure}

So instead of writing this LaTeX code for including the image, you just have used a simple command. As you 
see by default, the image is imported with `width=350` and `height=250` pixels. You can also resize the 
figure using the `width` and `height` options. This time, I use the HTML markup as example:

    . img, markup(html) width(400) height(300)
    ><img src="Weaver-figure/figure_4.png" class="center" width="400" height="300" >

Unfortunately, markdown is a vey simplified markup language and it does not allow you to resize the image. Therefore, 
if you want an image with a particular size you should use the second approach, namely, saving exporting 
your figure with a particular size and then importing it in the dynamic document. However, 
__this is only necessary in the html__ format. So if you are intending to produce __pdf__. __slide__, 
__tex__, __docx__, or __odt__ from a markdown file, you don't have to worry about an oversized file. 
__MarkDoc__ takes care of that. 

Finally, if you want to add a _description_ to the graph or `center` the graph in the document, you can use the 
`title()` and `center` options respectively. These options will add the required markup to style your figure 
respectively. See the [Examples](https://github.com/haghish/MarkDoc/tree/master/Examples) for further demonstrations.

#### Remarks

The __`img`__ command adds the required markup syntax for importing a graph to the log. The default markup language is [Markdown](http://daringfireball.net/). Therefore, if you are using a different markup language such as HTML or LaTeX, you should specify that using the `markup()` option. 

