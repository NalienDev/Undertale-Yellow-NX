if (live_call())
    return global.live_result;

draw_set_color(c_black);
draw_rectangle(0, 0, 640, 480, false);
draw_set_font(fnt_main);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_text(room_width / 2, 30, "Difficulty Select");
var yy = 90;

if (p[1] == true)
{
    draw_text(room_width / 2, yy + 70, "The original challenge.\nRecommended for UNDERTALE veterans.");
    draw_set_color(c_yellow);
}

draw_text_outline(85, yy, string_hash_to_newline("Normal"));
draw_set_color(c_white);

if (p[2] == true)
{
    draw_text(room_width / 2, yy + 70, "Take less damage during encounters.\nRecommended for newcomers.");
    draw_set_color(c_yellow);
}

draw_text_outline(room_width - 85, yy, string_hash_to_newline("Easy"));
draw_set_color(c_white);
draw_set_halign(fa_left);
