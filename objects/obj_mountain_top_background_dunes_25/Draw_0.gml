var yy = (__view_get(e__VW.YView, 0) / 1.2) - 100;
var i = 0;

while (i <= room_width)
{
    draw_background(2506, __view_get(e__VW.XView, 0) + i, yy);
    i += background_get_width(2506);
}

i = -200;

while (i <= room_width)
{
    draw_background(2507, (__view_get(e__VW.XView, 0) + i) / 1.05, 120 + yy);
    i += background_get_width(2507);
}

var mountain_offset = -200;
i = mountain_offset;

while (i <= room_width)
{
    draw_background(2501, (__view_get(e__VW.XView, 0) / 1.3) + i, 150 + yy);
    i += background_get_width(2501);
}

i = 0;

while (i <= room_width)
{
    draw_background(2508, (__view_get(e__VW.XView, 0) / 1.07) + i, 118 + yy);
    i += background_get_width(2508);
}

i = 0;

while (i <= room_width)
{
    draw_background(2510, (__view_get(e__VW.XView, 0) / 1.1) + i, 114 + yy);
    i += background_get_width(2510);
}

i = 0;

while (i <= room_width)
{
    draw_sprite(spr_mountain_bg_layer7, -1, (__view_get(e__VW.XView, 0) / 1.1) + i, 68 + yy);
    i += sprite_get_width(spr_mountain_bg_layer7);
}
