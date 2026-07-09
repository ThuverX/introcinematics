require("test.poly")
require("src.Cinematic.Timeline")
require("src.Cinematic.Track")
require("src.Cinematic.Clip")
require("src.Cinematic.Channel")
require("src.Cinematic.Keyframe")
require("src.Cinematic.WrappedGameObject")

local camera_object = {
    pos = { x = 0, y = 0, z = 0}
}


local tm = Timeline:new()

local cam_track = Track:new("Camera 1")

local clip = Clip:new(0, 2)

local position_channel = PropertyChannel.make(camera_object, "pos", {
    {
        time = 0,
        value = { x = 0, y = 0, z = 0}
    },
    {
        time = 1,
        value = { x = 0, y = 10, z = 0}
    },
    {
        time = 2,
        value = { x = 0, y = 10, z = 10}
    }
})

clip:add_channel(position_channel)

cam_track:add_clip(clip)

tm:add_track(cam_track)

tm:evaluate(0)
print("t0")
print_table(camera_object)

tm:evaluate(1)
print("t1")
print_table(camera_object)

tm:evaluate(2)
print("t2")
print_table(camera_object)