if (live_call())
    return global.live_result;

global.player_can_run = false;

if (global.route != 2 || global.hotland_flag[1] >= 1)
{
    instance_destroy();
    exit;
}

if (global.hotland_flag[3] > 0 && route == 2)
{
    instance_destroy();
    exit;
}

with (instance_create_depth(205, 300, 0, obj_martlet_npc))
{
    can_walk = false;
    up_sprite = 3622;
    right_sprite = 3144;
    down_sprite = 2483;
    left_sprite = 3627;
    up_sprite_idle = 2321;
    right_sprite_idle = 3295;
    down_sprite_idle = 3568;
    left_sprite_idle = 1470;
    npc_direction = "up";
}

scene = 0;
cutscene_timer = 0;
cutscene_music = 0;
draw_alpha = 0;
draw_alpha_white = 0;
draw_clover_yellow_alpha = 0;
