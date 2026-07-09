if not Track then
    ---@class Track
    ---@field new fun(self: Track, ...): Track
    Track = class()

    function Track:init(label)
        ---@type Clip[]
        self.clips = {}

        ---@type string
        self.label = label
    end

    function Track:add_clip(clip)
        table.insert(self.clips, clip)
    end

    function Track:get_length()
        local t = 0
        for _, clip in ipairs(self.clips) do
            t = t + clip.duration
        end
        return t
    end

    function Track:evaluate(previous_time, current_time)
        for _, clip in ipairs(self.clips) do
            clip:evaluate(previous_time, current_time)
        end
    end
end