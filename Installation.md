MarkDoc package can <strong>ONLY</strong> be installed from Github and is not hosted on SSC any longer. The Stata <a href="https://github.com/haghish/github"><code>github</code></a> package can be used to install MarkDoc or any other Stata package hosted on Github. If you don't have the <a href="https://github.com/haghish/github"><code>github</code></a> command installed, type:

```js
net install github, from("https://haghish.github.io/github/")
````

Next, to install __MarkDoc__ along with its dependencies from GitHub, type:

```js
github install haghish/markdoc
````

The command above installs MarkDoc and its dependencies (other Stata packages), which are <a href="http://www.haghish.com/statistics/stata-blog/reproducible-research/weaver.php"><b>Weaver</b></a>,  <a href="http://www.haghish.com/statax/statax_package.php"><b>Statax</b></a>, and <a href="https://github.com/haghish/md2smcl"><b>md2smcl</b></a> (see the <a href="https://github.com/haghish/markdoc/blob/master/dependency.do"><code>dependency.do</code></a> file in the Github repository which is executed after installing MarkDoc). 



### Required third-party software

MarkDoc also requires 3 third-party software, which are:

- [__Pandoc__](http://pandoc.org/installing.html)
- [__pdfLaTeX__](https://www.latex-project.org/get/)
- [__wkhtmltopdf__](http://wkhtmltopdf.org/downloads.html)


Having __Pandoc__ installed on your system is rather necessary because many features of MarkDoc rely on __Pandoc__. The __pdfLaTeX__ is optional, but required for generating PDF slides and typesetting documents written in LaTeX. If you write your document using Markdown and do not intend to generate dynamic PDF slides within Stata, you don't need to install 
__pdfLaTeX__. The __wkhtmltopdf__ is only required for generating PDF documents from Markdown. Luckily, __Pandoc__ and __wkhtmltopdf__ can be installed automatically (see below).

### Automatic installation

MarkDoc provides optional automatic installation of __pandoc__ and __wkhtmltopdf__ if the `install` argument is specified.

### Manual installation

Users can also download and install these software manually and define the paths to executable software in MarkDoc. For example, if you wish to create a dynamic document 

The users can also permanently define the paths to these software using the `weave setup` command which memorizes the paths to the executable [Pandoc](http://pandoc.org/installing.html) and [wkhtmltopdf](http://wkhtmltopdf.org/downloads.html) permanently, even if MarkDoc package gets updated. The path information is stored in an _ado_ file named _weaversetup.ado_, which can be found in `/PLUS/w/weaversetup.ado`. 
