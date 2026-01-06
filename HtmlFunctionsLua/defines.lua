---@meta

-- Anotações de tipo para HtmlFunctionsLua
-- Este arquivo ajuda o Lua Language Server a reconhecer as funções globais

---@class HtmlProps
---@field id string|nil
---@field class string|nil
---@field style string|nil
---@field title string|nil
---@field lang string|nil
---@field dir string|nil
---@field hidden boolean|nil
---@field tabindex number|nil
---@field accesskey string|nil
---@field contenteditable boolean|nil
---@field draggable boolean|nil
---@field spellcheck boolean|nil
---@field translate string|nil
---@field role string|nil
---@field childrens table|string|nil

-- Document metadata
---@type fun(props?: HtmlProps): string
function html(props) end

---@type fun(props?: HtmlProps): string
function head(props) end

---@type fun(props?: HtmlProps): string
function title(props) end

---@type fun(props?: HtmlProps): string
function base(props) end

---@type fun(props?: HtmlProps): string
function link(props) end

---@type fun(props?: HtmlProps): string
function meta(props) end

---@type fun(props?: HtmlProps): string
function style(props) end

-- Sections
---@type fun(props?: HtmlProps): string
function body(props) end

---@type fun(props?: HtmlProps): string
function article(props) end

---@type fun(props?: HtmlProps): string
function section(props) end

---@type fun(props?: HtmlProps): string
function nav(props) end

---@type fun(props?: HtmlProps): string
function aside(props) end

---@type fun(props?: HtmlProps): string
function header(props) end

---@type fun(props?: HtmlProps): string
function footer(props) end

---@type fun(props?: HtmlProps): string
function main(props) end

---@type fun(props?: HtmlProps): string
function address(props) end

-- Headings
---@type fun(props?: HtmlProps): string
function h1(props) end

---@type fun(props?: HtmlProps): string
function h2(props) end

---@type fun(props?: HtmlProps): string
function h3(props) end

---@type fun(props?: HtmlProps): string
function h4(props) end

---@type fun(props?: HtmlProps): string
function h5(props) end

---@type fun(props?: HtmlProps): string
function h6(props) end

---@type fun(props?: HtmlProps): string
function hgroup(props) end

-- Grouping content
---@type fun(props?: HtmlProps): string
function p(props) end

---@type fun(props?: HtmlProps): string
function hr(props) end

---@type fun(props?: HtmlProps): string
function pre(props) end

---@type fun(props?: HtmlProps): string
function blockquote(props) end

---@type fun(props?: HtmlProps): string
function ol(props) end

---@type fun(props?: HtmlProps): string
function ul(props) end

---@type fun(props?: HtmlProps): string
function menu(props) end

---@type fun(props?: HtmlProps): string
function li(props) end

---@type fun(props?: HtmlProps): string
function dl(props) end

---@type fun(props?: HtmlProps): string
function dt(props) end

---@type fun(props?: HtmlProps): string
function dd(props) end

---@type fun(props?: HtmlProps): string
function figure(props) end

---@type fun(props?: HtmlProps): string
function figcaption(props) end

---@type fun(props?: HtmlProps): string
function div(props) end

-- Text-level semantics
---@type fun(props?: HtmlProps): string
function a(props) end

---@type fun(props?: HtmlProps): string
function em(props) end

---@type fun(props?: HtmlProps): string
function strong(props) end

---@type fun(props?: HtmlProps): string
function small(props) end

---@type fun(props?: HtmlProps): string
function s(props) end

---@type fun(props?: HtmlProps): string
function cite(props) end

---@type fun(props?: HtmlProps): string
function q(props) end

---@type fun(props?: HtmlProps): string
function dfn(props) end

---@type fun(props?: HtmlProps): string
function abbr(props) end

---@type fun(props?: HtmlProps): string
function ruby(props) end

---@type fun(props?: HtmlProps): string
function rt(props) end

---@type fun(props?: HtmlProps): string
function rp(props) end

---@type fun(props?: HtmlProps): string
function data(props) end

---@type fun(props?: HtmlProps): string
function time(props) end

---@type fun(props?: HtmlProps): string
function code(props) end

---@type fun(props?: HtmlProps): string
function var(props) end

---@type fun(props?: HtmlProps): string
function samp(props) end

---@type fun(props?: HtmlProps): string
function kbd(props) end

---@type fun(props?: HtmlProps): string
function sub(props) end

---@type fun(props?: HtmlProps): string
function sup(props) end

---@type fun(props?: HtmlProps): string
function i(props) end

---@type fun(props?: HtmlProps): string
function b(props) end

---@type fun(props?: HtmlProps): string
function u(props) end

---@type fun(props?: HtmlProps): string
function mark(props) end

---@type fun(props?: HtmlProps): string
function bdi(props) end

---@type fun(props?: HtmlProps): string
function bdo(props) end

---@type fun(props?: HtmlProps): string
function span(props) end

---@type fun(props?: HtmlProps): string
function br(props) end

---@type fun(props?: HtmlProps): string
function wbr(props) end

-- Edits
---@type fun(props?: HtmlProps): string
function ins(props) end

---@type fun(props?: HtmlProps): string
function del(props) end

-- Embedded content
---@type fun(props?: HtmlProps): string
function picture(props) end

---@type fun(props?: HtmlProps): string
function source(props) end

---@type fun(props?: HtmlProps): string
function img(props) end

---@type fun(props?: HtmlProps): string
function iframe(props) end

---@type fun(props?: HtmlProps): string
function embed(props) end

---@type fun(props?: HtmlProps): string
function object(props) end

---@type fun(props?: HtmlProps): string
function param(props) end

-- Media
---@type fun(props?: HtmlProps): string
function video(props) end

---@type fun(props?: HtmlProps): string
function audio(props) end

---@type fun(props?: HtmlProps): string
function track(props) end

-- Canvas & SVG
---@type fun(props?: HtmlProps): string
function canvas(props) end

---@type fun(props?: HtmlProps): string
function svg(props) end

---@type fun(props?: HtmlProps): string
function math(props) end

-- Tables
---@type fun(props?: HtmlProps): string
function table(props) end

---@type fun(props?: HtmlProps): string
function caption(props) end

---@type fun(props?: HtmlProps): string
function colgroup(props) end

---@type fun(props?: HtmlProps): string
function col(props) end

---@type fun(props?: HtmlProps): string
function tbody(props) end

---@type fun(props?: HtmlProps): string
function thead(props) end

---@type fun(props?: HtmlProps): string
function tfoot(props) end

---@type fun(props?: HtmlProps): string
function tr(props) end

---@type fun(props?: HtmlProps): string
function td(props) end

---@type fun(props?: HtmlProps): string
function th(props) end

-- Forms
---@type fun(props?: HtmlProps): string
function form(props) end

---@type fun(props?: HtmlProps): string
function label(props) end

---@type fun(props?: HtmlProps): string
function input(props) end

---@type fun(props?: HtmlProps): string
function button(props) end

---@type fun(props?: HtmlProps): string
function select(props) end

---@type fun(props?: HtmlProps): string
function datalist(props) end

---@type fun(props?: HtmlProps): string
function optgroup(props) end

---@type fun(props?: HtmlProps): string
function option(props) end

---@type fun(props?: HtmlProps): string
function textarea(props) end

---@type fun(props?: HtmlProps): string
function output(props) end

---@type fun(props?: HtmlProps): string
function progress(props) end

---@type fun(props?: HtmlProps): string
function meter(props) end

---@type fun(props?: HtmlProps): string
function fieldset(props) end

---@type fun(props?: HtmlProps): string
function legend(props) end

-- Interactive elements
---@type fun(props?: HtmlProps): string
function details(props) end

---@type fun(props?: HtmlProps): string
function summary(props) end

---@type fun(props?: HtmlProps): string
function dialog(props) end

-- Scripting
---@type fun(props?: HtmlProps): string
function script(props) end

---@type fun(props?: HtmlProps): string
function noscript(props) end

---@type fun(props?: HtmlProps): string
function template(props) end

---@type fun(props?: HtmlProps): string
function slot(props) end
