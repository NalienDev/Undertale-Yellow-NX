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
global.player_can_run = false;
