if not Event then
    ---@class Event
    Event = class()

    function Event:init(time, event_name, args)
        ---@type number
        self.time = time
        ---@type string
        self.event_name = event_name
        ---@type any
        self.args = args
    end

    ---@param target any
    function Event:fire(target)
        WrappedGameObject.run_event(target, self.event_name, self.args)
    end
end