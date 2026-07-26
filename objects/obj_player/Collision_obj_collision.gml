if global.player_values.player_x_velocity > 0 && other.sprite_index == spr_coll_left {
	global.player_values.player_special_x_velocity = other.x - (room_width / 2) - (24 / 2);
	global.player_values.player_x_velocity = 0;
} else if global.player_values.player_x_velocity < 0 && other.sprite_index == spr_coll_right {
	global.player_values.player_special_x_velocity = -((room_width / 2) - (24 / 2) - other.x - other.sprite_width);
	global.player_values.player_x_velocity = 0;
}
if global.player_values.player_y_velocity > 0 && other.sprite_index == spr_coll_upper {
	global.player_values.player_special_y_velocity = other.y - (room_height / 2) - (sprite_height / 2);
	global.player_values.player_y_velocity = 0;
} else if global.player_values.player_y_velocity < 0 && other.sprite_index == spr_coll_bottom {
	global.player_values.player_special_y_velocity = -((room_height / 2) - (sprite_height / 2) - other.y - other.sprite_height);
	global.player_values.player_y_velocity = 0;
}