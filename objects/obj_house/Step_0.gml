neighbours = [false, false, false, false, false, false, false, false]; // 1-1, 1-2, 1-3, 2-1, 2-3, 3-1, 3-2, 3-3
borders = [true, true, true, true, true, true, true, true]; // tl t tr l r bl b br

if sprite_index == spr_map_room_background {
	for (i = 0; i < array_length(global.house_places); i++) {
		otherx = global.house_places[i][0];
		othery = global.house_places[i][1];
	
		if x / 64 - 1 == otherx && y / 64 - 1 == othery {
			neighbours[0] = true;
		}
		if x / 64 == otherx && y / 64 - 1 == othery {
			neighbours[1] = true;
		}
		if x / 64 + 1 == otherx && y / 64 - 1 == othery {
			neighbours[2] = true;
		}
		if x / 64 - 1 == otherx && y / 64 == othery {
			neighbours[3] = true;
		}
		if x / 64 + 1 == otherx && y / 64 == othery {
			neighbours[4] = true;
		}
		if x / 64 - 1 == otherx && y / 64 + 1 == othery {
			neighbours[5] = true;
		}
		if x / 64 == otherx && y / 64 + 1 == othery {
			neighbours[6] = true;
		}
		if x / 64 + 1 = otherx && y / 64 + 1 == othery {
			neighbours[7] = true
		}
	}

	if neighbours[1] {
		borders[1] = false;
	}
	if neighbours[3] {
		borders[3] = false;
	}
	if neighbours[4] {
		borders[4] = false;
	}
	if neighbours[6] {
		borders[6] = false;
	}
	
	if neighbours[0] && neighbours[1] && neighbours[3] {
		borders[0] = false
	}
	if neighbours[1] && neighbours[2] && neighbours[4] {
		borders[2] = false
	}
	if neighbours[3] && neighbours[5] && neighbours[6] {
		borders[5] = false
	}
	if neighbours[6] && neighbours[7] && neighbours[4] {
		borders[7] = false
	}

	if borders[0] {
		sprite_index = spr_map_room_tl_corner;
		instance_copy(false);
	}
	if borders[1] {
		sprite_index = spr_map_room_upper_border;
		instance_copy(false);
	}
	if borders[2] {
		sprite_index = spr_map_room_tr_corner;
		instance_copy(false);
	}
	if borders[3] {
		sprite_index = spr_map_room_left_border;
		instance_copy(false);
	}
	if borders[4] {
		sprite_index = spr_map_room_right_border;
		instance_copy(false);
	}
	if borders[5] {
		sprite_index = spr_map_room_bl_corner;
		instance_copy(false);
	}
	if borders[6] {
		sprite_index = spr_map_room_bottom_border;
		instance_copy(false);
	}
	if borders[7] {
		sprite_index = spr_map_room_br_corner;
		instance_copy(false);
	}
	
	instance_create_layer(x, y, "Instances", obj_collision);
}

x -= global.player_values.player_x_velocity + global.player_values.player_special_x_velocity;
y -= global.player_values.player_y_velocity + global.player_values.player_special_y_velocity;
move_wrap(true, true, 64)

global.finished_loading.obj_house_done = true;