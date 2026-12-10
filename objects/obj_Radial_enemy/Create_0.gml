event_inherited();

cooldown = 2;
offset = 0;
can_shoot = true;

radialAttack = function (bulletAmount, _offset=0) {
	var _step = 360 / bulletAmount
	for (var i = 1; i <= bulletAmount; i++) {
		var _ang = _step*i + _offset
		var _bullet = instance_create_layer(x, y, "Instances", obj_EnemyBullet,{
			image_angle: _ang,
			direction: _ang,
			speed: 3,
			image_xscale: 1.8,
			image_yscale: 1.8
		});
	}
}