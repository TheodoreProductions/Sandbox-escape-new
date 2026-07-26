if global.finished_loading.obj_collision_done && global.finished_loading.obj_house_done {
	global.finished_loading.all_done = true;
} else {
	global.finished_loading.all_done = false;
}

if room == room_title_screen {
	global.appearance_settings.draw_title_screen_text = true;
	global.house_label_indexes = [];
	global.player_values.player_can_move = false;
} else {
	global.appearance_settings.draw_title_screen_text = false;
	if global.finished_loading.all_done == false {
		global.appearance_settings.draw_loading = true;
	} else {
		global.appearance_settings.draw_loading = false;
	}
	global.house_label_indexes = [];
}

if room == room_temp { 
	global.appearance_settings.draw_player = true;
	global.appearance_settings.draw_area_label = true;
	global.house_label_indexes = [1, 3, 2];
	if global.finished_loading.all_done {
		global.player_values.player_can_move = true;
	} else {
		global.player_values.player_can_move = false;
	}
} else {
	global.appearance_settings.draw_player = false;
	global.appearance_settings.draw_area_label = false;
	global.house_label_indexes = [];
	global.player_values.player_can_move = false;
}