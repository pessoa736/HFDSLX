

local utils = {}

local function isArray(t)
    if type(t) ~= "table" then return false end
    local i = 0
    for _ in pairs(t) do
        i = i + 1
        if t[i] == nil then return false end
    end
    return i > 0
end

function utils:_matches(value, contract)
    local ctype = type(contract)
    
    if ctype == "table" and contract.__IsInterface then
        return self:verifyTypes(value, contract)
    end
    
    if ctype == "table" and isArray(contract) then
        for _, option in ipairs(contract) do
            if self:_matches(value, option) then
                return true
            end
        end
        return false
    end
    
    if ctype == "string" then
        if contract == "any" then
            return true
        end
        return type(value) == contract
    end
    
    if ctype == "table" and not contract.__IsInterface and not isArray(contract) then
        local inline = { __IsInterface = true, __fields = contract }
        return self:verifyTypes(value, inline)
    end

    return false
end


---@type fun(self: table, value: any, contract: any, printFunction?: function, _break?: boolean): boolean, string?
function utils:verifyTypes(value, contract, printerFunction, _break)
    if type(contract) ~= "table" or not contract.__IsInterface then
        if self:_matches(value, contract) then
            return true
        end

        local msg = "Value not satisface the contract"
        if not printerFunction then
            return false, msg
        else
            printerFunction(msg)
            if _break then os.exit(false, true) end
            return false
        end
    end

    if type(value) ~= "table" then
         local msg = "expected object, get "..type(value)
        if not printerFunction then
            return false, msg
        else
            printerFunction(msg)
            if _break then os.exit(false, true) end
            return false
        end
    end

    local wildcardContract = contract.__fields["..."]

    for field, expected in pairs(contract.__fields) do
        if field ~= "..." then
            local val = value[field]
            if val == nil then
                if not self:_matches(nil, expected) then
                    return false, "'"..field.."' absent"
                end
            elseif not self:_matches(val, expected) then
                local msg = 
                    "'"..field.."' invalid. expected:"..tostring(expected)..
                    ", get "..type(val)

                if not printerFunction then
                    return false, msg
                else
                    printerFunction(msg)
                    if _break then os.exit(false, true) end
                    return false
                end
            end
        end
    end

    if wildcardContract then
        for field, val in pairs(value) do
            if contract.__fields[field] == nil then
                if not self:_matches(val, wildcardContract) then
                    local msg = 
                        "extra field '"..field.."' invalid. expected:"..tostring(wildcardContract)..
                        ", get "..type(val)

                    if not printerFunction then
                        return false, msg
                    else
                        printerFunction(msg)
                        if _break then os.exit(false, true) end
                        return false
                    end
                end
            end
        end
    end

    return true
end


function utils:createInterface(fields, extends)
    local int = {
        __IsInterface = true,
        __fields = {}
    }

    if extends and extends.__IsInterface then
        for k, v in pairs(extends.__fields) do
            int.__fields[k] = v
        end
    end

    for k, v in pairs(fields) do
        int.__fields[k] = v
    end
    return int
end

return utils