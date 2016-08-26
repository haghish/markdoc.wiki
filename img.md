#### Description

#### Features

#### Syntax

Import graphical files in the dynamic document

    img [using filename] [, markup(str) title(str) width(int) height(int) left center ]

Automatically include the current graph from Stata in the dynamic document
        
    img [, markup(str) title(str) width(int) height(int) left center ]


#### Examples

#### Remarks

`img` is a command that __MarkDoc__ borrows from the [Weaver package](http://www.haghish.com/statistics/stata-blog/reproducible-research/weaver.php). The command can be used to:

- capture a graph from Stata and include it in the dynamic document automatically
- load an image from the disk and include it in the dynamic document

See the [Examples](https://github.com/haghish/MarkDoc/tree/master/Examples) for further demonstrations.