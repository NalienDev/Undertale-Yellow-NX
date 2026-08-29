if (waiter > 0)
    exit;

scr_get_input();

if (room == rm_mainmenu)
{
    if (global.left_keyp && p[2] == true)
    {
        p[2] = false;
        p[1] = true;
    }
    
    if (global.right_keyp && p[1] == true)
    {
        p[2] = true;
        p[1] = false;
    }
    
    if (global.down_keyp)
    {
        p[1] = false;
        p[2] = false;
        p[3] = true;
    }
    
    if (global.up_keyp && p[3] == true)
    {
        p[3] = false;
        p[1] = true;
    }
}
else
{
    if (global.down_keyp)
    {
        p[1] = false;
        p[2] = true;
    }
    
    if (global.up_keyp)
    {
        p[1] = true;
        p[2] = false;
    }
}

if (keyboard_multicheck_pressed(0) == true)
{
    if (room == rm_mainmenu)
    {
        if (p[1] == true)
        {
            scr_loadgame();
            audio_stop_sound(mus);
        }
        
        if (p[2] == true)
        {
            waiter = 2;
            instance_create_depth(x, y, depth - 1, obj_difficulty_select);
        }
        
        if (p[3] == true)
        {
            audio_stop_sound(mus);
            room_goto(rm_config);
        }
    }
    else
    {
        if (p[1] == true && !instance_exists(obj_transition_white))
        {
            waiter = 2;
            instance_create_depth(x, y, depth - 1, obj_difficulty_select);
        }
        
        if (p[2] == true)
        {
            audio_stop_sound(mus);
            room = rm_config;
        }
    }
}
