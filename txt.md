<script type="text/javascript" src='http://haghish.com/statax/Statax.js'></script>

#### Description
The __`txt`__ command Prints string and values of scalar expressions or macros in dynamic document, allowing the users to write dynamic text. By default, the command writes a text paragraph. However, you can style your text using the same markup language that is used in the document. 

The __`txt`__ command belongs to [Weaver package](https://github.com/haghish/Weaver), but it was updated to support __MarkDoc__, when Weaver is not in use, i.e. your "Weaver log" is off. You can always check the status of the Weaver log by typing:

<pre class="sh_stata">
. weave query
</pre>

The reason was to have a single command for writing dynamic text in both packages, instead of introducing another command. This document only describes the use of the __`txt`__ command in __MarkDoc__ package.  

#### Features
The __`txt`__ command can:

- Write dynamic text, i.e. text that can interpret `scalar` and `macros` 
- It can be used to use the values returned from Stata commands in the interpretation to minimize human errors and make them traceable
- It can also be used to write `mono-space font` in the document
- It can style text using the same markup language that the document is written with (Markdown, LaTeX, HTML)
- It supports several display directives, similar to the __`display`__ command in Stata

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
