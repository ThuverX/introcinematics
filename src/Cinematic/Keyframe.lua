if not Keyframe then
    ---@class Keyframe
    ---@field new fun(self: Keyframe, ...): Keyframe
    Keyframe = class()

    function Keyframe:init(time, value)
        ---@type any
        self.value = value
        ---@type number
        self.time = time
    end
end