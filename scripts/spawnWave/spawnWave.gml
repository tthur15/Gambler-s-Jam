function spawnWave(qtd_melee, qtd_ranged, qtd_radial){
	repeat(qtd_melee){
		var _x = irandom_range(64, room_width - 64);
		var _y = irandom_range(64, room_height - 64);
		instance_create_layer(_x, _y, "Instances", obj_MeleeEnemy);
	}
	repeat(qtd_ranged){
		var _x = irandom_range(64, room_width - 64);
		var _y = irandom_range(64, room_height - 64);
		instance_create_layer(_x, _y, "Instances", obj_RangedEnemy);
	}
	repeat(qtd_radial){
		var _x = irandom_range(64, room_width - 64);
		var _y = irandom_range(64, room_height - 64);
		instance_create_layer(_x, _y, "Instances", obj_Radial_enemy);
	}
}
