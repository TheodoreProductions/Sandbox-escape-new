global.appearance_settings = {
	draw_hitboxes : false,
	draw_player : false,
	draw_area_label : false,
	draw_title_screen_text : true,
	draw_loading : false
}

global.finished_loading = {
	obj_collision_done : false,
	obj_house_done : false,
	all_done : false
}

global.player_values = {
	player_can_move : false,
	player_speed : 0.2,
	player_max_speed : 12,
	player_friction : 0.24,
	player_x_velocity : 0,
	player_y_velocity : 0,
	player_special_x_velocity : 0, // special velocities are one time use
	player_special_y_velocity : 0
}

global.house_places = [];
global.house_label_indexes = []; // Index. order left to right then top to bottom
global.house_label_places = [];

font_1_value = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.,:;+-!?'\"()[]${}#%/\\<>&*^_@`~|"
global.fonts = {
	font_1 : font_add_sprite_ext(font_spr_1, font_1_value, true, 5)
}