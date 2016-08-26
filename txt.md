<script type="text/javascript" src='http://haghish.com/statax/Statax.js'></script>

#### Description

__MarkDoc__ has a very convenient way for writing text in the dynamic document, using a special 
comment signs that are distinguished from regular comment. However, using comments for documentation 
comes with a limit, namely, dynamic text - text that includes scalars and macros - cannot be displayed
in the document. The __`txt`__ command provides a solution to this problem by displaying values of 
scalar expressions or macros with text, allowing the users to write dynamic text. 

You might wonder what is the benefit of writing dynamic text? The main benefit is reducing 
human errors when returned values are meant to be used in the documentation. For example, 
you want to mention the mean of a variable in a text paragraph. The mean, however, can change 
if you drop an observation. Writing dynamic text will ensure that anytime there is a change 
in the data, the values in the text will be automatically updated. There is another advantage 
for using the __`txt`__ command. Namely, you can produce dynamic text from a loop or a 
program. For example, imagine you are looping over many `varlists` and you wish to include 
the results in separate sections. You could: 

<pre class="sh_stata">
foreach lname of varlist  var1 var2 ...    {
  txt "### Analyzing Variable `lname` 
  ...
}
</pre>

The __`txt`__ command belongs to [Weaver package](https://github.com/haghish/Weaver), but it was 
updated to support __MarkDoc__. The reason was to have a single command for writing dynamic text in
 both packages, instead of introducing another command. You can only use the __`txt`__ command in 
__MarkDoc__, when Weaver is not in use, i.e. your "Weaver log" is off. You can always check the 
status of the Weaver log by typing:

<pre class="sh_stata">
. weave query
</pre>

The __`txt`__ command is to some extent similar to [`display`](http://www.stata.com/manuals14/pdisplay.pdf) command 
in Stata. For example, it can be used to carry out a mathematical calculation by typing:

    . txt 1+1
    > 2



#### Features
The __`txt`__ command can:

- Write dynamic text, i.e. text that can interpret `scalar` and `macros` 
- It can be used to use the values returned from Stata commands in the interpretation to 
minimize human errors and make them traceable
- It can also be used to write `mono-space font` in the document
- It can style text using the same markup language that the document is written with 
(Markdown, LaTeX, HTML)
- It supports several display directives, similar to the [`display`](http://www.stata.com/manuals14/pdisplay.pdf) command in Stata
- It can be included inside loops or programs to produce dynamic text

#### Syntax

The __`txt`__ command prints dynamic text on the smcl log

    txt [code] [display_directive [display_directive [...]]]

where the `display_directive` can be:

        "double-quoted string"
        `"compound double-quoted string"'
        [%fmt] [=]exp
        _skip(#)
        _column(#)
        _newline[(#)]
        _dup(#)
        ,
        ,,

The `code` argument changes the behavior of the __`txt`__ command to display the text as code, using a mono-space font. 

##### Display directives

The supported `display_directives` are used in do-files and programs to produce formatted output. The directives are:


| __Display directive__             | __Description__                                                     |
|-----------------------------------|---------------------------------------------------------------------|
| "double-quoted string"            | displays the string without the quotes                              |
| `"compound double-quoted string"' | display the string without the outer quotes; allows embedded quotes |
| [_%fmt_] [=] _exp_                | allows results to be formatted                                      |
| _skip(#)                          | skips # columns                                                     |
| _column(#)                        | skips to the #th column                                             |
| _newline                          | goes to a new line                                                  |
| _newline(#)                       | skips # lines                                                       |
| _dup(#)                           | repeats the next directive # times                                  |
| ,                                 | displays one blank between two directives                           |
| ,,                                | places no blanks between two directives                             |


#### Styling dynamic text

By default, the __`txt`__ command writes a text paragraph. However, 
the text can be displayed differently in the dynamic document using the same markup language that is 
used in the document. For example, if you are writing your document in Markdown, you can write 
a "Heading 3" dynamic text as follows:

    . txt "### some text ... "

or if you are writing your documentation in LaTeX:

    . txt "\subsubsection{some text ...} "

#### Remarks

In contrast to the [`display`](http://www.stata.com/manuals14/pdisplay.pdf) command that prints 
the scalar unformatted, the txt command uses the default `%10.2f` format for displaying the scalar. 
This feature helps the users avoid specifying the format for every scalar, due to popularity of this 
format. 

    . scalar num = 10.123
    . txt "The value of the scalar is " num
    > The value of the scalar is 10.12

However, specifying the format expression can overrule the default format. For example, to 
display the value of the scalar with only 1 decimal place I can change the default format of the __`txt`__ command:

    . txt "The value of the scalar is " %5.1f num
    > The value of the scalar is 10.1
        
The example above will print the scalar with only 1 decimal number. This feature only supports scalar 
interpretation and does not affect the macro contents.



