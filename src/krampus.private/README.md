# krampus

A Luau implementation of the [Kramdown](http://kramdown.gettalong.org/) spec.

Krampus provides two separable halves of a Kramdown parser:
- Parse a Kramdown string into a machine-friendly AST
- Transform AST nodes into HTML that's compatible with the Kramdown spec

Krampus' AST format is specifically designed to be broken open and interoperated
with; in particular, Krampus is designed to be compatible with a modern
component-based workflow in any UI or document framework, not just a HTML DOM.

## Testing

Test cases are stored in the `kramdown-tests` folder, which directly correlates
to `test/testcases` in the Kramdown repo.

To update the tests, copy the contents of `testcases` into `kramdown-tests`.
There isn't a fancy script to do this (yet!)

To run the test suite:

```
lune run scripts/run-kramdown-tests
```