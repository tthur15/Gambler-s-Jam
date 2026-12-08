draw_self()

//Draw the mask only in the alpha channel
gpu_set_blendenable(false)
gpu_set_colourwriteenable(false,false,false,true)
draw_set_alpha(0)
draw_rectangle(0,0,room_width,room_height,false)
draw_set_alpha(1)
draw_sprite(spr_mask,0,x,y)
gpu_set_blendenable(true)
gpu_set_colourwriteenable(true,true,true,true)

//Draw the sprite
gpu_set_blendmode_ext(bm_dest_alpha,bm_inv_dest_alpha)
gpu_set_alphatestenable(true)
draw_sprite(spr_upgrade,0,mouse_x,y+86)
gpu_set_alphatestenable(false)
gpu_set_blendmode(bm_normal)