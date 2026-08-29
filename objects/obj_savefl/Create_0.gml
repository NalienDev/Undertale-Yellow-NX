obj_pl.state = scr_frozen_state;
image_speed = 0.2;
waiter = 0;
upsprite = 247;
downsprite = 243;
leftsprite = 250;
rightsprite = 251;
risesprite = 242;
leavesprite = 245;

if (room == rm_dunes_37)
{
    upsprite = 261;
    downsprite = 260;
    leftsprite = 257;
    rightsprite = 259;
    risesprite = 255;
    leavesprite = 256;
}

sprite_index = risesprite;
depth = -y;
