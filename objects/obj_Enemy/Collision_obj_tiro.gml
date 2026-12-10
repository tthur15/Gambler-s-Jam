if(!array_contains(other.inimigos_atingidos, id)){
	hp-=2;
	flash = 4;
	
	array_push(other.inimigos_atingidos, id);
	
	if(!global.tiro_perfurante){
		instance_destroy(other);
	}
}