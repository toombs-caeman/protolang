
# design
## must
* start from a packrat parser
* allow partial re-parsing of changing files (to support LSP)
* load parser expressions from either text or binary grammar spec.
* AST retains debug symbols (copy span structure from LSP spec)


## should
* detect mutual left recursion in a grammar and raise an error
* raise an error if not all input is consumed
