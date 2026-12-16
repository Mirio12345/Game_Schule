if (hp <= 0 && state != "dead") {
    state = "dead";
    current_sprite = death_sprite;
    anim_frame = 0;
}

if (state == "dead") {
    anim_frame = min(anim_frame + 0.15, frames_death - 1);
    image_index = floor(anim_frame);
    if (anim_frame >= frames_death - 1) {
        image_alpha -= 0.01;
        if (image_alpha <= 0) instance_destroy();
    }
    exit;
}

if (attack_cooldown > 0) attack_cooldown--;
var _player = instance_nearest(x, y, new_Gamecharacter_1);
if (_player == noone) exit;

var _distance = point_distance(x, y, _player.x, _player.y);
var _direction = point_direction(x, y, _player.x, _player.y);

switch (state) {
    case "idle":
        current_sprite = idle_sprite;
        anim_frame = (anim_frame + 0.15) mod frames_idle;
        if (_distance <= aggro_range) {
            facing = (round(_direction / 90)) mod 4;
            state = "chase";
            current_sprite = walk_sprite;
            anim_frame = 0;
        }
        break;

    case "chase":
        facing = (round(_direction / 90)) mod 4;
        current_sprite = walk_sprite;
        anim_frame = (anim_frame + 0.3) mod frames_walk;
        if (_distance > attack_range) {
            mp_potential_step(_player.x, _player.y, move_speed, false);
        } else if (attack_cooldown <= 0) {
            state = "attack";
            hit_done = false;
            current_sprite = attack_sprite;
            anim_frame = 0;
        }
        if (_distance > aggro_range * 1.5) {
            state = "idle";
            current_sprite = idle_sprite;
            anim_frame = 0;
        }
        break;

    case "attack":
        current_sprite = attack_sprite;
        anim_frame += 0.25;
        if (!hit_done && floor(anim_frame) >= hit_frame) {
            hit_done = true;
            if (point_distance(x, y, _player.x, _player.y) <= attack_range + 8
                && variable_global_exists("player_hp")) {
                global.player_hp = max(0, global.player_hp - attack_damage);
            }
        }
        if (anim_frame >= frames_attack) {
            state = "chase";
            attack_cooldown = 60;
            current_sprite = walk_sprite;
            anim_frame = 0;
        }
        break;
}

image_index = floor(anim_frame);
