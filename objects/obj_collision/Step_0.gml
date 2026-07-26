global.finished_loading.obj_collision_done = true   

if sprite_index != spr_hitbox {
	if sprite_index == spr_collision_temp {
		sprite_index = spr_temp_1;
		instance_copy(true);
	} else if sprite_index == spr_temp_1 {
		sprite_index = spr_temp_2;
		instance_copy(true);
	} else if sprite_index == spr_temp_2 {
		sprite_index = spr_temp_3;
		instance_copy(true);
	} else if sprite_index == spr_temp_3 {
		sprite_index = spr_temp_4;
		instance_copy(true);
	} else if sprite_index == spr_temp_4 {
		sprite_index = spr_hitbox;
	}
}
x -= global.player_values.player_x_velocity + global.player_values.player_special_x_velocity;
y -= global.player_values.player_y_velocity + global.player_values.player_special_y_velocity;
move_wrap(true, true, 64)

if global.appearance_settings.draw_hitboxes = false {
	image_alpha = 0;
} else {
	image_alpha = 100;
}