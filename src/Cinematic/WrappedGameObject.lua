if not WrappedGameObject then
    ---@class WrappedGameObject
    WrappedGameObject = {}

    function WrappedGameObject.set_property(object, key, value)
        -- NOT WHAT WE DO IN GAME
        object[key] = value
    end

    function WrappedGameObject.run_event(object, event_name, args)

    end

    function WrappedGameObject.set_visible(object, visible)
        
    end
end