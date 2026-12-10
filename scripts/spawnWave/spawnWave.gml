function spawnWave(_number){
	var _wave = global.waves[_number-1]
	var dist_min = 300;

	for (var i = 0; i < array_length(_wave.enemies); i+=2) {
		var _enemy = asset_get_index($"obj_{_wave.enemies[i]}")
	    if (object_exists(_enemy)) {
			repeat (_wave.enemies[i+1]) {
				var _x = irandom_range(64, room_width - 64);
				var _y = irandom_range(64, room_height - 64);
		
				while(point_distance(_x, _y, obj_player.x, obj_player.y) < dist_min){
					_x = irandom_range(64, room_width - 64);
					_y = irandom_range(64, room_height - 64);
				}
				
				instance_create_layer(_x, _y, "Instances", _enemy);
			}
		} else {
			show_debug_message($"Couldn't find obj_{_wave.enemies[i]}!")
		}
	}
}