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
graph from Stata and include it in the dynamic document. The __`img`__ command adds the required markup syntax for importing a graph to the log that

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

#### Remarks

`img` is a command that __MarkDoc__ borrows from the [Weaver package](http://www.haghish.com/statistics/stata-blog/reproducible-research/weaver.php). The command can be used to:

- capture a graph from Stata and include it in the dynamic document automatically
- load an image from the disk and include it in the dynamic document

See the [Examples](https://github.com/haghish/MarkDoc/tree/master/Examples) for further demonstrations.