if (live_call())
    return global.live_result;

var battle_box = 3156;

if (event_data[? "event_type"] == "sprite event")
{
    switch (event_data[? "message"])
    {
        case "conductor_left":
            instance_create_depth(battle_box.bbox_left + 30, battle_box.bbox_bottom + 20, -100, obj_battle_enemy_attack_macro_choir_note);
            break;
        
        case "conductor_mid":
            instance_create_depth(battle_box.x, battle_box.bbox_bottom + 20, -100, obj_battle_enemy_attack_macro_choir_note);
            break;
        
        case "conductor_right":
            instance_create_depth(battle_box.bbox_right - 30, battle_box.bbox_bottom + 20, -100, obj_battle_enemy_attack_macro_choir_note);
            break;
    }
}
