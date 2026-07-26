// Sort the list.
// [1]    [2]
//
// [3]    [4]

function array_max(array) {
	_max = 0;
	for (i = 0; i < array_length(array); i++) {
		_max = max(_max, array[i]);
	}
	return _max
}

function array_min(array) {
	_min = 0;
	for (i = 0; i < array_length(array); i++) {
		_min = min(_min, array[i]);
	}
	return _min
}

house_label_xs = [];
house_label_ys = [];

for (i = 0; i < array_length(global.house_label_places); i++) {
	array_push(house_label_xs, global.house_label_places[i][0]);
	array_push(house_label_ys, global.house_label_places[i][1]);
}