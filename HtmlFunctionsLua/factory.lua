_G.log = log or require("loglua")
local utils = require("HtmlFunctionsLua.utils")

---@type table|function
local Factory = {}
Factory.__tag = {}

---@class props:table
---@field childrens table

---@class tag
---@field name string
---@field props props|nil
---@field selfClosed boolean|nil


Factory.__tag.type = utils:createInterface{
    name = "string",
    props = {
        childrens = {"table", "nil"},
        ["..."] = {"any"}
    },
    selfClosed = {"boolean", "nil"}
}


---@type fun(self: table, tag: tag): string
function Factory.__tag:encode(tag)
    utils:verifyTypes(tag, self.type, log.error)

    local props, children = "", ""
    local name = tostring(tag.name)

    if tag.props then
        for idx, value in pairs(tag.props) do
            if idx ~= "childrens" then
                props = props .. (" %s='%s'"):format(idx, value)
            end
        end
    end

    if tag.selfClosed then
        return ("<%s%s />"):format(name, props)
    end

    if tag.props and tag.props.childrens then
        if type(tag.props.childrens) == "table" then
            for _, child in ipairs(tag.props.childrens) do
                if type(child) == "table" and child.name then
                    children = children .. self:encode(child)
                else
                    children = children .. tostring(child)
                end
            end
        else
            children = tostring(tag.props.childrens)
        end
    end

    return ("<%s%s>%s</%s>"):format(name, props, children, name)
end




---@type fun(self: table, tagName: string, selfClosed: boolean, interfaceTag: table)
function Factory.__tag:create(tagName, selfClosed, interfaceTag)
    local type_ = self.type
    if interfaceTag then
        if interfaceTag.__IsInterface then
            type_ = utils:createInterface(
                interfaceTag.__fields,
                self.type
            )
        else
            type_ = utils:createInterface(
                interfaceTag,
                self.type
            )
        end
    end

    ---@type fun(props: table): string
    Factory[tagName] = function (props)
        local tag = {
            name = tagName,
            props = props or {},
            selfClosed = selfClosed or false
        }

        local valid, err = utils:verifyTypes(tag, type_)
        if not valid then
            error(("Invalid tag '%s': %s"):format(tagName, err or "unknown error"))
        end

        return Factory.__tag:encode(tag)
    end
end

function Factory:create(...)
    return self.__tag:create(...)
end

---@type table|fun(name: string, SelfClosed?: boolean, InterfaceTag?: table)
Factory = setmetatable(Factory, {
    __call = function(s, ...)
        return s.__tag:create(...)
    end
})


return Factory