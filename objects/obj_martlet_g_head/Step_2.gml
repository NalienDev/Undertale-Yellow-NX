if (live_call())
    return global.live_result;

if (!instance_exists(obj_martlet_g_body))
{
    instance_destroy();
    exit;
}

if (obj_martlet_g_body.animating == true)
{
    if (obj_martlet_g_body.fight_mode == false)
    {
        x = obj_martlet_g_body.x - 5;
        y = obj_martlet_g_body.head_displacement_y;
    }
    else
    {
        x = obj_martlet_g_body.x - 6;
        y = obj_martlet_g_body.head_displacement_y - 1;
    }
}
else
{
    x = obj_martlet_g_body.x - 5;
    y = obj_martlet_g_body.og_bbox_top;
}

var text_parent;

if (instance_exists(obj_quote_defeat_parent))
    text_parent = 2963;
else
    text_parent = 2623;

if (instance_exists(text_parent) && instance_exists(obj_quote_bubble_battle))
{
    if (sprite_index != text_parent.portrait_head[text_parent.message_current])
        sprite_index = text_parent.portrait_head[text_parent.message_current];
}
else
{
    sprite_index = head_sprite;
}

if (instance_exists(text_parent) && instance_exists(obj_quote_bubble_battle))
{
    if (text_parent.can_talk == true)
    {
        if (can_talk_no_loop == false)
        {
            image_index = 1;
            can_talk_no_loop = true;
        }
        
        image_speed = global.text_speed * global.talk_speed_martlet * text_parent.hold;
    }
    else
    {
        can_talk_no_loop = false;
        image_speed = 0;
        image_index = 0;
    }
}
else
{
    can_talk_no_loop = false;
    image_speed = 0;
    image_index = 0;
}

with (obj_martlet_g_head_shadow)
    event_user(0);
