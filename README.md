# HFDSLX

> **Status: will be rewritten.** This is a first draft from January 2026. The code below works for simple cases but has design problems (listed at the end), and I plan to redo it. Don't depend on it.
>
> **Note:** I'm now building another web framework, [Action-Chainsaw](https://github.com/pessoa736/Action-Chainsaw) (DSLX + [Pegasus](https://github.com/EvandroLG/pegasus.lua)), which has its own HTML tag functions. Whether this library is rewritten or folded into it is still open.

**HTML functions for [DSLX](https://github.com/pessoa736/DLuaXML)** (Davi System: Lua XML): one Lua function per HTML tag, each returning an HTML string, meant to be used as the tag functions behind DSLX markup (and in [PudimWeb](https://github.com/pessoa736/PudimWeb)).

Formerly named `HFLua`. The module directory is still `HtmlFunctionsLua/`.

## How it works

`require("HtmlFunctionsLua")` registers **112 tag functions as globals** (`div`, `h1`, `a`, `img`, ...). Each one takes a props table, checks it against a per-tag interface (allowed attributes and their types), and returns the rendered HTML. Children go in `childrens`.

```lua
require("HtmlFunctionsLua")

print(div{ class = "box", childrens = { h1{ childrens = { "Hi" } } } })
--> <div class='box'><h1>Hi</h1></div>

print(img{ src = "a.png" })
--> <img src='a.png' />
```

- `factory.lua`: creates tag functions and encodes a tag to a string (self-closing tags supported).
- `tags.lua`: the tag list with global attributes and per-tag attributes.
- `utils.lua`: interface/type-contract helpers (`createInterface`, `verifyTypes`).
- `defines.lua`: `---@meta` annotations so the Lua Language Server knows the globals.
- `test.lua`: a tiny smoke test.

Requires Lua 5.4 and [loglua](https://github.com/pessoa736/loglua).

## Known problems (why it will be redone)

Verified by running it:

- **It overwrites Lua built-ins.** HTML has tags named `table`, `math`, `select` and others, so loading the module replaces the global `table`, `math` and `select` with tag functions. Any code that uses `table.insert` afterwards breaks.
- **No HTML escaping.** Text and attribute values are inserted as-is: `p{childrens={"<script>...</script>"}}` outputs a real `<script>` tag, and a `'` in an attribute value can inject new attributes. Unsafe with any user input.
- **Type checks are loose.** `div{class = 1}` is accepted; a plain string in `childrens` (instead of a table) is rejected even though the encoder supports it.
- Everything is global, and the output is a string, not a node tree, so it can't be diffed or post-processed.

## License

MIT. See [LICENSE](LICENSE).
