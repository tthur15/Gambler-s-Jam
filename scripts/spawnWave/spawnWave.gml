function spawnWave(qtd_melee){
	repeat(qtd_melee){
		var _x = irandom_range(64, room_width - 64);
		var _y = irandom_range(64, room_height - 64);
		instance_create_layer(_x, _y, "Instances", obj_MeleeEnemy);
	}
}
