__MarkDoc__ supports writing __LaTeX__ mathematical notations in various formats such as _docx_, _odt_, _pdf_, _slide_, _html_, and _latex_. Although you might be writing your document with Markdown or HTML, you can always integrate LaTeX mathematical notations in your document. 

Since Stata uses the `$` sign for global macros, avoid using this for writing inline notations. Instead, use `\(` and  `\)` signs for writing inline mathematical notions. For example:

```latex
/***
The population regression line is $ Y_i = \beta_0 + \beta_1 X_i + \epsilon_i $
***/ 
```


```js
/***
\section{something}

```