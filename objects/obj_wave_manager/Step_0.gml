if(!instance_exists(obj_Enemy)){
	wave_timer -= 1;
	
	if(wave_timer <= 0){
		wave_atual+=1;
		wave_timer = 120;
		if(wave_atual < array_length(waves)){
			var _dados = waves[wave_atual];
			spawnWave(_dados[0], _dados[1], _dados[2])
		}
		else{
			var _extra = wave_atual - array_length(waves) + 1;
			spawnWave(10 + _extra, 8 + _extra, 4 + _extra/2);
		}
	}
}