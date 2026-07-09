if not Timeline then
    ---@class Timeline
    ---@field new fun(self: Timeline, ...): Timeline
    Timeline = class()

    function Timeline:init()
        ---@type Track[]
        self.tracks = {}

        ---@type number
        self.previous_time = -1

        ---@type number
        self.time = 0
    end

    ---@param track Track
    function Timeline:add_track(track)
        table.insert(self.tracks, track)
    end

    function Timeline:get_length()
        local t = 0
        for _, track in ipairs(self.tracks) do
            t = t + track:get_length()
        end
        return t
    end

    function Timeline:evaluate(time)
        local previous_time = self.time
        self.time = time

        for _, track in ipairs(self.tracks) do
            track:evaluate(previous_time, time)
        end
    end
end
