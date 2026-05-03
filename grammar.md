# grammar spec

# design parameters
## must be/have
* version marker
* custom parse time error messages
* make a distinction between a parse tree and a trimmed syntax tree
* marking nodes for LSP 'jump to ...' functions
* documentation / debug nodes - support comments-as-documentation
* flags to ignore whitespace for tokenizer pass
    * if tokenizer directives are given, then the resulting parser should do a tokenizing pass, otherwise, rules implicitly operate on characters-as-tokens
* error recovery / syncronization points - better support for LSP hints

## should be/have
* short/expressive
* easy to read/write
* somewhat straightforward to implement the parser for a given grammar by hand, direct translation to a packrat parser
* crib good ideas from existing work
    * [antlr](https://github.com/antlr/antlr4/blob/master/doc/lexicon.md)

# TODO
* lay out the design parameters / goals
* write what it should look like formally using PEG
* write what it should look like formally using itself
* write code to implement the parser
* verify fixed point in tests

# example
not a complete grammar
```
# this is a comment

# rules are in the form `rule <- definition`
# 'start' is a special name that indicates the initial rule of the grammar
# '%' by the rule name indicates that the rule defines an AST node, not just a parse node
# '%' in the definition marks a rule as a child of the AST node
%start <- Spacing %Definition+ {error 'msg'}EOF
%Definition <-  %(Label/Node) LEFTARROW %ParseExpr
ParseExpr  <- %Choice / %Sequence / (%Lookahead / %NotLookahead / %Argument) / (%ZeroOrOne / %ZeroOrMore / %OneOrMore) / %Primary
```
