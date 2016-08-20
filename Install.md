Install
----------

__MarkDoc__ receives constant updates on GitHub and users are recommended to follow the updates from GitHub. To install __MarkDoc__ from GitHub on Stata, type:

```js
net install markdoc, replace  from("https://raw.githubusercontent.com/haghish/markdoc/master/")
```

The major releases of __MarkDoc__ are also hosted on SSC server. However, installing from SSC is not recommended because the SSC package is only updated occasionally on SSC. 

### Required Stata packages

__MarkDoc__ requires two other packages for highlighting the syntax of Stata commands in the documents and providing additional functionalities to the package for creating dynamic tables and writing dynamic text. These packages can be installed from GitHub:

```js
net install weaver, replace  from("https://raw.githubusercontent.com/haghish/weaver/master/")
net install statax, replace  from("https://raw.githubusercontent.com/haghish/statax/master/")
```

or alternatively, from SSC:

```js
ssc install weaver
ssc install statax
```
