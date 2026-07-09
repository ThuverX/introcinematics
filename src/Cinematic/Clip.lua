if not Clip then
    ---@class Clip
    ---@field new fun(self: Clip, ...): Clip
    Clip = class()

    function Clip:init(start_time, duration)
        ---@type (EventChannel | PropertyChannel)[]
        self.channels = {}
        ---@type number
        self.start_time = start_time
        ---@type number
        self.duration = duration
    end

    function Clip:add_channel(channel)
        table.insert(self.channels, channel)
    end

    ---@param previous_time number
    ---@param current_time number
    function Clip:evaluate(previous_time, current_time)
        if not self:is_active(current_time) then
            return
        end

        local previous_local = previous_time - self.start_time
        local current_local = current_time - self.start_time

        for _, channel in ipairs(self.channels) do
            channel:evaluate(previous_local, current_local)
        end
    end

    function Clip:is_active(time)
        return time >= self.start_time and time <= self.start_time + self.duration
    end
end