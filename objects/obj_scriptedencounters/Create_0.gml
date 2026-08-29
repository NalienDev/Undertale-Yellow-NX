npc_id = room_get_name(room) + object_get_name(object_index);

if (is_undefined(global.npc_map[? npc_id]))
    ds_map_add(global.npc_map, npc_id, 0);

enc_name[0] = "flier solo";
enc_flag = global.npc_map[? npc_id];

if (enc_flag == true)
    instance_destroy();

if (instance_exists(obj_martlet_follower))
    instance_destroy();

var world_current = scr_determine_world_value_yellow();

if (global.geno_complete[world_current] == true)
{
    enc_flag = true;
    instance_destroy();
    
    if (global.npc_map[? npc_id] != enc_flag)
        global.npc_map[? npc_id] = enc_flag;
}
