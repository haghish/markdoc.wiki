__MarkDoc__ receives constant updates on GitHub and users are recommended to follow the updates from GitHub. To install __MarkDoc__ from GitHub on Stata, type:

```js
net install markdoc, replace from("https://raw.githubusercontent.com/haghish/markdoc/master/")
```

Stata users are used to install packages from SSC server instead of GitHub. The "major releases" of __MarkDoc__ are also hosted on SSC server which can be installed as follows:

    ssc install markdoc

#### Required Stata packages
__MarkDoc__ requires two other packages for highlighting the syntax of Stata commands in the documents and providing additional functionalities to the package for creating dynamic tables and writing dynamic text. These packages can be installed from GitHub:

```js
net install weaver, replace from("https://raw.githubusercontent.com/haghish/weaver/master/")
net install statax, replace from("https://raw.githubusercontent.com/haghish/statax/master/")
```

or alternatively, from SSC:

```js
ssc install weaver
ssc install statax
```

### Required third-party software

__MarkDoc__ requires 2 third-party software which are [Pandoc](http://pandoc.org/installing.html) and [wkhtmltopdf](http://wkhtmltopdf.org/downloads.html). These software can be installed automatically by using the `install` option in both `markdoc` and `rundoc` commands. However, the users can also download and install these software manually and define the paths to executable software in __MarkDoc__. 

The users can also permanently define the paths to these software using the `weave setup` command which memorizes the paths to the executable [Pandoc](http://pandoc.org/installing.html) and [wkhtmltopdf](http://wkhtmltopdf.org/downloads.html) permanently, even if __MarkDoc__ package gets updated. The path information is stored in an _ado_ file named _weaversetup.ado_, which can be found in `/PLUS/w/weaversetup.ado`. 
