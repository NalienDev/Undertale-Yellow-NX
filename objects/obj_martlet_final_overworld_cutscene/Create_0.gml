if (live_call())
    return global.live_result;

scene = 0;
cutscene_timer = 0;
cutscene_music = 0;
draw_alpha = 1;
global.cutscene = true;
obj_pl.image_alpha = 0;
var chujin = instance_create_depth(277, 149, -100, obj_chujin_npc);

with (chujin)
{
    up_sprite = 3090;
    right_sprite = 3090;
    down_sprite = 3090;
    left_sprite = 3090;
    up_sprite_idle = 3090;
    right_sprite_idle = 3090;
    down_sprite_idle = 3090;
    left_sprite_idle = 3090;
    action_sprite = false;
}

var martlet = instance_create_depth(246, -15, -100, obj_martlet_npc);

with (martlet)
{
    up_sprite = 3714;
    right_sprite = 3714;
    down_sprite = 3714;
    left_sprite = 3714;
    up_sprite_idle = 3714;
    right_sprite_idle = 3714;
    down_sprite_idle = 3714;
    left_sprite_idle = 3714;
    action_sprite = true;
    sprite_index = spr_martlet_landing;
    image_index = 0;
    image_speed = 0;
}
