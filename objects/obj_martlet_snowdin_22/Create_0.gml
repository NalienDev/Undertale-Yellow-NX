event_inherited();

if (live_call())
    return global.live_result;

if (global.snowdin_flag[14] >= 5)
{
    instance_destroy();
    exit;
}

if (global.snowdin_flag[13] >= 2)
    instance_destroy();

up_sprite = 273;
right_sprite = 270;
down_sprite = 274;
left_sprite = 272;
up_sprite_idle = 262;
right_sprite_idle = 263;
down_sprite_idle = 265;
left_sprite_idle = 268;
action_sprite = false;
scene = 0;
x_dest[0] = 327;
y_dest[0] = 45;
actor_speed = 2;
axis_override = "x";
end_direction = "right";
walk_collider = -4;
