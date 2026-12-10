draw_self()
#macro UPGRADE_AMOUNT 5
#macro UPGRADE_OFFSET 150

#region MASK
	gpu_set_blendenable(false)
	gpu_set_colourwriteenable(false,false,false,true)
	draw_set_alpha(0)
	draw_rectangle(0,0,room_width,room_height,false)
	draw_set_alpha(1)
	draw_sprite(spr_mask,0,x,y)
	gpu_set_blendenable(true)
	gpu_set_colourwriteenable(true,true,true,true)
#endregion


//Draw the sprite
gpu_set_blendmode_ext(bm_dest_alpha,bm_inv_dest_alpha)
gpu_set_alphatestenable(true)

/*
draw_sprite(spr_upgrade,0,-150+x-obj_crank.total,y)
draw_sprite(spr_upgrade,0,x-obj_crank.total,y)
draw_sprite(spr_upgrade,0,150+x-obj_crank.total,y)
*/

var _crank = -obj_crank.total / 360

for (var i = 0; i < UPGRADE_AMOUNT; i++) {
	var _x = x + (_crank*UPGRADE_OFFSET) + ((i-1)*UPGRADE_OFFSET)
    draw_sprite(spr_upgrade,0,_x,y)
}

gpu_set_alphatestenable(false)
gpu_set_blendmode(bm_normal)