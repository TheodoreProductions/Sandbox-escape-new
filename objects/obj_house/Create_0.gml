if sprite_index == spr_map_room_temp {
	array_push(global.house_places, [x / 64, y / 64])
	sprite_index = spr_map_room_background;
	instance_copy(false);
	instance_destroy();
}