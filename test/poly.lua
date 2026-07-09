function class()
    local obj = {}

    obj.__index = obj

    function obj:new(...)
        local instance = setmetatable({}, self)

        instance:init(...)

        return instance
    end

    function obj:init(...)
        
    end

    return obj
end

function print_table(root)
    local visited = {}

    local function serialize(value, depth)
        local indent = string.rep("    ", depth)

        if type(value) == "string" then
            return string.format("%q", value)
        elseif type(value) ~= "table" then
            return tostring(value)
        end

        if visited[value] then
            return "<cycle>"
        end

        visited[value] = true

        local result = "{\n"

        for k, v in pairs(value) do
            local key

            if type(k) == "string" and k:match("^[_%a][_%w]*$") then
                key = k
            else
                key = "[" .. serialize(k, 0) .. "]"
            end

            result = result
                .. indent
                .. "    "
                .. key
                .. " = "
                .. serialize(v, depth + 1)
                .. ",\n"
        end

        result = result .. indent .. "}"

        visited[value] = nil

        return result
    end

    print(serialize(root, 0))
end