local try_parse = require("@dogsite/markdown.private/try_parse")
local markdown_builtin_cfg = require("@dogsite/markdown.private/markdown_builtin.cfg")

local test_input = [[
# This is a test of kramdown
Hello world! _This_ is a test of **kramdown**, which does two things:

1. It interprets a superset of Markdown into an internal element tree
2. It provides a way to render that element tree into various output formats

Dogsite uses `kramdown` by default because it needs a way of outputting HTML
documentation pages from markdown source files.

-----

Here's what [Daniel P H Fox](https://phfox.net) had to say about it:

> I was going to implement a Luau Markdown parser, but when I saw how many test
> cases I would have to cover.... I decided to use kramdown instead.

Thank you for trying out kramdown today!
]]

local test_output = [[
<h1 id="this-is-a-test-of-kramdown">This is a test of kramdown</h1>
<p>Hello world! <em>This</em> is a test of <strong>kramdown</strong>, which does two things:</p>

<ol>
  <li>It interprets a superset of Markdown into an internal element tree</li>
  <li>It provides a way to render that element tree into various output formats</li>
</ol>

<p>Dogsite uses <code>kramdown</code> by default because it needs a way of outputting HTML
documentation pages from markdown source files.</p>

<hr />

<p>Here’s what <a href="https://phfox.net">Daniel P H Fox</a> had to say about it:</p>

<blockquote>
  <p>I was going to implement a Luau Markdown parser, but when I saw how many test
cases I would have to cover…. I decided to use kramdown instead.</p>
</blockquote>

<p>Thank you for trying out kramdown today!</p>
]]

local actual_output = try_parse(test_input, markdown_builtin_cfg)
local output_matches = actual_output:gsub("\r", "") == test_output:gsub("\r", "")

if output_matches then
	print("Looks like kramdown is working!")
else
	print("Kramdown ran successfully, but it output different HTML to what was expected.")
	print(string.format("\27[32mExpected output:\n%q\27[0m", test_output))
	print(string.format("\27[31mActual output:\n%q\27[0m", actual_output))
end
