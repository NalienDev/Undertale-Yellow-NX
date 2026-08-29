if (live_call())
    return global.live_result;

draw_set_alpha(hint_alpha);
draw_set_font(fnt_battle);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_text(50, 200, $"{global.action_key} - Shoot");

if (global.option_autoshoot)
{
    draw_set_halign(fa_center);
    draw_text(160, 180, $"{global.pause_key} - Autofire");
}

draw_set_halign(fa_right);
draw_text(270, 200, $"{global.cancel_key} - Dash");
draw_set_alpha(1);
