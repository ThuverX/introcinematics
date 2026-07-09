if not PropertyChannel then
    ---@class PropertyChannel
    ---@field new fun(self: PropertyChannel, ...): PropertyChannel
    PropertyChannel = class()

    function PropertyChannel:init(target, property)
        ---@type Keyframe[]
        self.keyframes = {}

        ---@type string
        self.property = property

        self.target = target
    end

    ---@param previous_time number
    ---@param current_time number
    function PropertyChannel:evaluate(previous_time, current_time)
        local value = self:sample(current_time)

        WrappedGameObject.set_property(self.target, self.property, value)
    end

    ---@param a number
    ---@param b number
    ---@param t number
    local function lerp(a,b,t)
        return a * (1 - t) + b * t
    end

    function PropertyChannel:sample(time)

        local prev_item
        local next_item

        for i, keyframe in ipairs(self.keyframes) do
            if keyframe.time > time then
                next_item = keyframe
                prev_item = self.keyframes[i - 1]
                break
            end
        end

        prev_item = prev_item or self.keyframes[#self.keyframes]
        next_item = next_item or prev_item

        local prev_time = prev_item.time
        local next_time = next_item.time

        local progress = 0

        if next_time ~= prev_time then
            progress = (time - prev_time) / (next_time - prev_time)
        end

        progress = math.max(0, math.min(1, progress))

        if self.property == "pos" then
            local a = prev_item.value
            local b = next_item.value

            return {
                x = lerp(a.x, b.x, progress),
                y = lerp(a.y, b.y, progress),
                z = lerp(a.z, b.z, progress),
            }
        end
    end

    ---@param keyframe Keyframe
    function PropertyChannel:add_keyframe(keyframe)
        table.insert(self.keyframes, keyframe)
    end

    ---@param target any
    ---@param property string
    ---@param keys { time: number, value: any }[]
    function PropertyChannel.make(target, property, keys)
        local pt = PropertyChannel:new(target, property)

        for _, keyframe in ipairs(keys) do
            pt:add_keyframe(Keyframe:new(keyframe.time, keyframe.value))
        end

        return pt
    end
end

if not EventChannel then
    ---@class EventChannel
    ---@field new fun(self: EventChannel, ...): EventChannel
    EventChannel = class()

    function EventChannel:init(target)
        ---@type Event[]
        self.events = {}

        self.target = target
    end

    ---@param previous_time number
    ---@param current_time number
    function EventChannel:evaluate(previous_time, current_time)
        for _, event in ipairs(self.events) do
            if event.time > previous_time and event.time <= current_time then
                event:fire(self.target)
            end
        end
    end
end