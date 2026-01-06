
local scriptDir = debug.getinfo(1, "S").source:match("@(.*/)") or "./"

package.path = 
  scriptDir .. "../?.lua;" ..
  scriptDir .. "../init.lua;" ..
  scriptDir .. "../?/init.lua;" ..
  package.path

-- Mock loglua if not present
_G.log = _G.log or require("loglua")

require("HtmlFunctionsLua")


local header = h1{}
local link = a{childrens={header}}
print(link)