if (live_call())
    return global.live_result;

if (waiter == 1)
    exit;

if (keyboard_multicheck_pressed(1))
{
    instance_destroy();
    obj_mainmenu.waiter = 0;
}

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

if (keyboard_multicheck_pressed(0))
{
    if (p[1] == true)
        global.option_easymode = false;
    else
        global.option_easymode = true;
    
    with (obj_mainmenu)
        event_user(0);
    
    scr_savecontrols();
    waiter = 1;
}
