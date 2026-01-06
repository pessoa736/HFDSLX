local factory = require("HtmlFunctionsLua.factory")

require("HtmlFunctionsLua.tags")

---@cast factory table
for idx, value in pairs(factory) do
    if idx ~= "__tag" then
        _G[idx] = value
    end
end
