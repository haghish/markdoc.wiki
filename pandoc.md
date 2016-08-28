__MarkDoc__ relies on [Pandoc](http://pandoc.org/installing.html) software for converting the Markdown 
document to several formats. However, many of the functionalities of this software are not included 
in __MarkDoc__, simply because there is no obvious use for them for the majority of the users. However, 
since the software is needed, the __`pandoc`__ command was added to allow the users use Pandoc interactively 
within Stata. The only advantage of this command is that it simplifies calling Pandoc and eliminates the 
need of memorizing Pandoc path. See [Pandoc Examples](http://pandoc.org/demos.html) to get an idea of what you 
can do with this command.

#### Syntax

The syntax of the command is as follows:

    pandoc [anything] [, install pandoc(str) ]

The `install` option automatically installs a portable version of Pandoc and the `pandoc(str)` option 
specifies the path to Pandoc. 

#### Examples

executing Pandoc command

    . pandoc filename -o filename

adding more Pandoc arguments

    . pandoc -s -S filename -o filename


#### Remarks

Users can permanently define the path to Pandoc software using the `weave setup` command. 