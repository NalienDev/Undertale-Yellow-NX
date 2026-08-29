if (live_call())
    return global.live_result;

var battle_box = 3156;
var side = choose(1, 2);
var xx = battle_box.bbox_left + 16;
var xx2 = battle_box.bbox_right - 16;
var yy = battle_box.bbox_top - 16;
var obstacle1 = 3122;
var obstacle2 = 248;
var obstacle_speed = 5;

if (side == 2)
{
    obstacle1 = 248;
    obstacle2 = 3122;
}

instance_create_depth(xx, yy, -50, obstacle1);
instance_create_depth(xx2, yy, -50, obstacle2);
instance_destroy();

with (obstacle1)
{
    direction = 270;
    speed = obstacle_speed;
}

with (obstacle2)
{
    direction = 270;
    speed = obstacle_speed;
}
