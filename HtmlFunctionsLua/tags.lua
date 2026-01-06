

if not factory then _G.factory = require"HtmlFunctionsLua.factory"; end
local utils = require "HtmlFunctionsLua.utils"

local str = "string"
local num = "number"
local bool = "boolean"
local optStr = {str, "nil"}
local optNum = {num, "nil"}
local optBool = {bool, "nil"}

local htmlGlobalAttrs = utils:createInterface{
    id = optStr,
    class = optStr,
    style = optStr,
    title = optStr,
    lang = optStr,
    dir = optStr,
    hidden = optBool,
    tabindex = optNum,
    accesskey = optStr,
    contenteditable = optBool,
    draggable = optBool,
    spellcheck = optBool,
    translate = optStr,
    role = optStr,
    ["aria-label"] = optStr,
    ["aria-hidden"] = optBool,
    ["aria-describedby"] = optStr,
    ["aria-labelledby"] = optStr,
    ["data-*"] = optStr,
}



-- Document metadata
factory("html", false, utils:createInterface({ xmlns = optStr }, htmlGlobalAttrs))
factory("head", false, utils:createInterface({}, htmlGlobalAttrs))
factory("title", false, utils:createInterface({}, htmlGlobalAttrs))
factory("base", true, utils:createInterface({ href = optStr, target = optStr }, htmlGlobalAttrs))

factory("link", true, utils:createInterface({ 
    href = optStr, rel = optStr, type = optStr, media = optStr, 
    sizes = optStr, crossorigin = optStr, integrity = optStr,
    hreflang = optStr, as = optStr
}, htmlGlobalAttrs))


factory("meta", true, utils:createInterface({ 
    name = optStr, content = optStr, charset = optStr, 
    ["http-equiv"] = optStr, property = optStr 
}, htmlGlobalAttrs))



factory("style", false, utils:createInterface({ type = optStr, media = optStr, scoped = optBool }, htmlGlobalAttrs))




-- Sections
factory("body", false, utils:createInterface({ onload = optStr, onunload = optStr }, htmlGlobalAttrs))
factory("article", false, utils:createInterface({}, htmlGlobalAttrs))
factory("section", false, utils:createInterface({}, htmlGlobalAttrs))
factory("nav", false, utils:createInterface({}, htmlGlobalAttrs))
factory("aside", false, utils:createInterface({}, htmlGlobalAttrs))
factory("header", false, utils:createInterface({}, htmlGlobalAttrs))
factory("footer", false, utils:createInterface({}, htmlGlobalAttrs))
factory("main", false, utils:createInterface({}, htmlGlobalAttrs))
factory("address", false, utils:createInterface({}, htmlGlobalAttrs))





-- Headings
factory("h1", false, utils:createInterface({}, htmlGlobalAttrs))
factory("h2", false, utils:createInterface({}, htmlGlobalAttrs))
factory("h3", false, utils:createInterface({}, htmlGlobalAttrs))
factory("h4", false, utils:createInterface({}, htmlGlobalAttrs))
factory("h5", false, utils:createInterface({}, htmlGlobalAttrs))
factory("h6", false, utils:createInterface({}, htmlGlobalAttrs))
factory("hgroup", false, utils:createInterface({}, htmlGlobalAttrs))




-- Grouping content
factory("p", false, utils:createInterface({}, htmlGlobalAttrs))
factory("hr", true, utils:createInterface({}, htmlGlobalAttrs))
factory("pre", false, utils:createInterface({}, htmlGlobalAttrs))
factory("blockquote", false, utils:createInterface({ cite = optStr }, htmlGlobalAttrs))
factory("ol", false, utils:createInterface({ reversed = optBool, start = optNum, type = optStr }, htmlGlobalAttrs))
factory("ul", false, utils:createInterface({}, htmlGlobalAttrs))
factory("menu", false, utils:createInterface({}, htmlGlobalAttrs))
factory("li", false, utils:createInterface({ value = optNum }, htmlGlobalAttrs))
factory("dl", false, utils:createInterface({}, htmlGlobalAttrs))
factory("dt", false, utils:createInterface({}, htmlGlobalAttrs))
factory("dd", false, utils:createInterface({}, htmlGlobalAttrs))
factory("figure", false, utils:createInterface({}, htmlGlobalAttrs))
factory("figcaption", false, utils:createInterface({}, htmlGlobalAttrs))
factory("div", false, utils:createInterface({}, htmlGlobalAttrs))




-- Text-level semantics
factory("a", false, utils:createInterface({ 
    href = optStr, target = optStr, rel = optStr, download = optStr,
    hreflang = optStr, type = optStr, referrerpolicy = optStr
}, htmlGlobalAttrs))

factory("em", false, utils:createInterface({}, htmlGlobalAttrs))
factory("strong", false, utils:createInterface({}, htmlGlobalAttrs))
factory("small", false, utils:createInterface({}, htmlGlobalAttrs))
factory("s", false, utils:createInterface({}, htmlGlobalAttrs))
factory("cite", false, utils:createInterface({}, htmlGlobalAttrs))
factory("q", false, utils:createInterface({ cite = optStr }, htmlGlobalAttrs))
factory("dfn", false, utils:createInterface({}, htmlGlobalAttrs))
factory("abbr", false, utils:createInterface({}, htmlGlobalAttrs))
factory("ruby", false, utils:createInterface({}, htmlGlobalAttrs))
factory("rt", false, utils:createInterface({}, htmlGlobalAttrs))
factory("rp", false, utils:createInterface({}, htmlGlobalAttrs))
factory("data", false, utils:createInterface({ value = optStr }, htmlGlobalAttrs))
factory("time", false, utils:createInterface({ datetime = optStr }, htmlGlobalAttrs))
factory("code", false, utils:createInterface({}, htmlGlobalAttrs))
factory("var", false, utils:createInterface({}, htmlGlobalAttrs))
factory("samp", false, utils:createInterface({}, htmlGlobalAttrs))
factory("kbd", false, utils:createInterface({}, htmlGlobalAttrs))
factory("sub", false, utils:createInterface({}, htmlGlobalAttrs))
factory("sup", false, utils:createInterface({}, htmlGlobalAttrs))
factory("i", false, utils:createInterface({}, htmlGlobalAttrs))
factory("b", false, utils:createInterface({}, htmlGlobalAttrs))
factory("u", false, utils:createInterface({}, htmlGlobalAttrs))
factory("mark", false, utils:createInterface({}, htmlGlobalAttrs))
factory("bdi", false, utils:createInterface({}, htmlGlobalAttrs))
factory("bdo", false, utils:createInterface({ dir = optStr }, htmlGlobalAttrs))
factory("span", false, utils:createInterface({}, htmlGlobalAttrs))
factory("br", true, utils:createInterface({}, htmlGlobalAttrs))
factory("wbr", true, utils:createInterface({}, htmlGlobalAttrs))




-- Edits
factory("ins", false, utils:createInterface({ cite = optStr, datetime = optStr }, htmlGlobalAttrs))
factory("del", false, utils:createInterface({ cite = optStr, datetime = optStr }, htmlGlobalAttrs))




-- Embedded content
factory("picture", false, utils:createInterface({}, htmlGlobalAttrs))

factory("source", true, utils:createInterface({ 
    src = optStr, srcset = optStr, sizes = optStr, type = optStr, media = optStr 
}, htmlGlobalAttrs))

factory("img", true, utils:createInterface({ 
    src = optStr, alt = optStr, width = optNum, height = optNum,
    srcset = optStr, sizes = optStr, crossorigin = optStr, 
    usemap = optStr, ismap = optBool, loading = optStr, decoding = optStr,
    referrerpolicy = optStr
}, htmlGlobalAttrs))

factory("iframe", false, utils:createInterface({ 
    src = optStr, srcdoc = optStr, name = optStr, sandbox = optStr,
    allow = optStr, allowfullscreen = optBool, width = optNum, height = optNum,
    referrerpolicy = optStr, loading = optStr
}, htmlGlobalAttrs))

factory("embed", true, utils:createInterface({ 
    src = optStr, type = optStr, width = optNum, height = optNum 
}, htmlGlobalAttrs))

factory("object", false, utils:createInterface({ 
    data = optStr, type = optStr, name = optStr, usemap = optStr,
    width = optNum, height = optNum, form = optStr
}, htmlGlobalAttrs))

factory("param", true, utils:createInterface({ name = optStr, value = optStr }, htmlGlobalAttrs))



-- Media
factory("video", false, utils:createInterface({ 
    src = optStr, poster = optStr, preload = optStr, autoplay = optBool,
    controls = optBool, loop = optBool, muted = optBool, playsinline = optBool,
    width = optNum, height = optNum, crossorigin = optStr
}, htmlGlobalAttrs))
factory("audio", false, utils:createInterface({ 
    src = optStr, preload = optStr, autoplay = optBool, controls = optBool,
    loop = optBool, muted = optBool, crossorigin = optStr
}, htmlGlobalAttrs))
factory("track", true, utils:createInterface({ 
    src = optStr, kind = optStr, srclang = optStr, label = optStr, default = optBool 
}, htmlGlobalAttrs))

-- Canvas & SVG
factory("canvas", false, utils:createInterface({ width = optNum, height = optNum }, htmlGlobalAttrs))
factory("svg", false, utils:createInterface({ 
    width = optNum, height = optNum, viewBox = optStr, xmlns = optStr,
    fill = optStr, stroke = optStr
}, htmlGlobalAttrs))
factory("math", false, utils:createInterface({ xmlns = optStr }, htmlGlobalAttrs))

-- Tables
factory("table", false, utils:createInterface({}, htmlGlobalAttrs))
factory("caption", false, utils:createInterface({}, htmlGlobalAttrs))
factory("colgroup", false, utils:createInterface({ span = optNum }, htmlGlobalAttrs))
factory("col", true, utils:createInterface({ span = optNum }, htmlGlobalAttrs))
factory("tbody", false, utils:createInterface({}, htmlGlobalAttrs))
factory("thead", false, utils:createInterface({}, htmlGlobalAttrs))
factory("tfoot", false, utils:createInterface({}, htmlGlobalAttrs))
factory("tr", false, utils:createInterface({}, htmlGlobalAttrs))
factory("td", false, utils:createInterface({ 
    colspan = optNum, rowspan = optNum, headers = optStr 
}, htmlGlobalAttrs))
factory("th", false, utils:createInterface({ 
    colspan = optNum, rowspan = optNum, headers = optStr, scope = optStr, abbr = optStr 
}, htmlGlobalAttrs))

-- Forms
factory("form", false, utils:createInterface({ 
    action = optStr, method = optStr, enctype = optStr, name = optStr,
    target = optStr, autocomplete = optStr, novalidate = optBool,
    ["accept-charset"] = optStr, rel = optStr
}, htmlGlobalAttrs))
factory("label", false, utils:createInterface({ ["for"] = optStr, form = optStr }, htmlGlobalAttrs))
factory("input", true, utils:createInterface({ 
    type = optStr, name = optStr, value = optStr, placeholder = optStr,
    required = optBool, disabled = optBool, readonly = optBool,
    checked = optBool, autofocus = optBool, autocomplete = optStr,
    min = optStr, max = optStr, step = optStr, minlength = optNum, maxlength = optNum,
    pattern = optStr, size = optNum, src = optStr, alt = optStr,
    width = optNum, height = optNum, list = optStr, multiple = optBool,
    form = optStr, formaction = optStr, formmethod = optStr, formenctype = optStr,
    formnovalidate = optBool, formtarget = optStr, accept = optStr, capture = optStr
}, htmlGlobalAttrs))
factory("button", false, utils:createInterface({ 
    type = optStr, name = optStr, value = optStr, disabled = optBool,
    autofocus = optBool, form = optStr, formaction = optStr, formmethod = optStr,
    formenctype = optStr, formnovalidate = optBool, formtarget = optStr
}, htmlGlobalAttrs))
factory("select", false, utils:createInterface({ 
    name = optStr, required = optBool, disabled = optBool, autofocus = optBool,
    multiple = optBool, size = optNum, form = optStr, autocomplete = optStr
}, htmlGlobalAttrs))
factory("datalist", false, utils:createInterface({}, htmlGlobalAttrs))
factory("optgroup", false, utils:createInterface({ label = optStr, disabled = optBool }, htmlGlobalAttrs))
factory("option", false, utils:createInterface({ 
    value = optStr, selected = optBool, disabled = optBool, label = optStr 
}, htmlGlobalAttrs))
factory("textarea", false, utils:createInterface({ 
    name = optStr, rows = optNum, cols = optNum, placeholder = optStr,
    required = optBool, disabled = optBool, readonly = optBool,
    autofocus = optBool, maxlength = optNum, minlength = optNum,
    wrap = optStr, form = optStr, autocomplete = optStr, spellcheck = optBool
}, htmlGlobalAttrs))
factory("output", false, utils:createInterface({ name = optStr, ["for"] = optStr, form = optStr }, htmlGlobalAttrs))
factory("progress", false, utils:createInterface({ value = optNum, max = optNum }, htmlGlobalAttrs))
factory("meter", false, utils:createInterface({ 
    value = optNum, min = optNum, max = optNum, low = optNum, high = optNum, optimum = optNum 
}, htmlGlobalAttrs))
factory("fieldset", false, utils:createInterface({ name = optStr, disabled = optBool, form = optStr }, htmlGlobalAttrs))
factory("legend", false, utils:createInterface({}, htmlGlobalAttrs))

-- Interactive elements
factory("details", false, utils:createInterface({ open = optBool }, htmlGlobalAttrs))
factory("summary", false, utils:createInterface({}, htmlGlobalAttrs))
factory("dialog", false, utils:createInterface({ open = optBool }, htmlGlobalAttrs))

-- Scripting
factory("script", false, utils:createInterface({ 
    src = optStr, type = optStr, async = optBool, defer = optBool,
    crossorigin = optStr, integrity = optStr, nomodule = optBool,
    referrerpolicy = optStr, nonce = optStr
}, htmlGlobalAttrs))
factory("noscript", false, utils:createInterface({}, htmlGlobalAttrs))
factory("template", false, utils:createInterface({}, htmlGlobalAttrs))
factory("slot", false, utils:createInterface({ name = optStr }, htmlGlobalAttrs))

return factory