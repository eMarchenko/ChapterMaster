/// @self Id.Instance.obj_enunit|Id.Instance.obj_pnunit
/// @param {Real} weapon_index_position Weapon number
/// @param {Id.Instance.obj_enunit|Id.Instance.obj_pnunit} target_object Target object
/// @param {Real} target_type Target dudes
/// @param {String} damage_data "att" or "arp" or "highest"
/// @param {String} melee_or_ranged melee or ranged
function scr_shoot(weapon_index_position, target_object, target_type, damage_data, melee_or_ranged) {
    try {
        // This massive clusterfuck of a script uses the newly determined weapon and target data to attack and assign damage
        for (var j = 1; j <= 100; j++) {
            obj_ncombat.dead_ene[j] = "";
            obj_ncombat.dead_ene_n[j] = 0;
        }
        obj_ncombat.dead_enemies = 0;

        var hostile_type;
        var hostile_damage;
        var hostile_weapon;
        var hostile_range;
        var hostile_splash;
        var aggregate_damage = att[weapon_index_position];
        var armour_pierce = apa[weapon_index_position];
        if (obj_ncombat.wall_destroyed == 1) {
            exit;
        }

        if ((weapon_index_position >= 0) && instance_exists(target_object) && (owner == 2)) {
            var shots_fired = wep_num[weapon_index_position];
            if (shots_fired == 0 || ammo[weapon_index_position] == 0) {
                exit;
            }
            var doom = 0;
            if ((shots_fired != 1) && (melee_or_ranged != "melee")) {
                switch (obj_ncombat.enemy) {
                    case eFACTION.ECCLESIARCHY:
                        doom = 0.3;
                        break;
                    case eFACTION.ELDAR:
                        doom = 0.4;
                        break;
                    case eFACTION.ORK:
                        doom = 0.2;
                        break;
                    case eFACTION.TAU:
                        doom = 0.4;
                        break;
                    case eFACTION.TYRANIDS:
                        doom = 0.4;
                        break;
                }
            }
            if (obj_ncombat.enemy == eFACTION.HERETICS) {
                aggregate_damage = round(aggregate_damage * 1.15);
            }
            if ((obj_ncombat.enemy == eFACTION.CHAOS) && (obj_ncombat.threat == 7)) {
                doom = 1;
            }

            var damage_type = "";
            var stop = 0;

            if (ammo[weapon_index_position] > 0) {
                ammo[weapon_index_position] -= 1;
            }

            if (damage_data == "medi") {
                damage_type = "att";
                if (aggregate_damage < armour_pierce) {
                    damage_type = "arp";
                }
            } else {
                damage_type = damage_data;
            }
            if (wep[weapon_index_position] == "Web Spinner") {
                damage_type = "status";
            }

            var attack_count_mod = max(1, splash[weapon_index_position]);

            if ((damage_type == "status") && (stop == 0) && (shots_fired > 0)) {
                var damage_per_weapon = 0, hit_number = shots_fired;
                if (melee_or_ranged != "wall") {
                    shots_fired *= attack_count_mod;
                }
                if ((hit_number > 0) && (melee_or_ranged != "wall") && instance_exists(target_object)) {
                    if (wep_owner[weapon_index_position] == "assorted") {
                        target_object.hostile_shooters = 999;
                    } else if (wep_owner[weapon_index_position] != "assorted") {
                        target_object.hostile_shooters = 1;
                    }
                    hostile_damage = 0;
                    hostile_weapon = wep[weapon_index_position];
                    hostile_type = 1;
                    hostile_range = range[weapon_index_position];
                    hostile_splash = attack_count_mod;

                    scr_clean(target_object, hostile_type, hit_number, hostile_damage, hostile_weapon, hostile_range, hostile_splash, armour_pierce);
                }
            } else if ((damage_type == "att") && (aggregate_damage > 0) && (stop == 0) && (shots_fired > 0)) {
                var damage_per_weapon, hit_number;

                damage_per_weapon = aggregate_damage;

                if (melee_or_ranged == "melee") {
                    if (shots_fired > (target_object.men - target_object.dreads) * 2) {
                        doom = ((target_object.men - target_object.dreads) * 2) / shots_fired;
                    }
                }

                hit_number = shots_fired;

                if ((doom != 0) && (shots_fired > 1)) {
                    damage_per_weapon = floor((doom * damage_per_weapon));
                    hit_number = floor(hit_number * doom);
                }
                if (melee_or_ranged != "wall") {
                    shots_fired *= attack_count_mod;
                }

                if ((hit_number > 0) && (melee_or_ranged != "wall") && instance_exists(target_object)) {
                    if (wep_owner[weapon_index_position] == "assorted") {
                        target_object.hostile_shooters = 999;
                    }
                    if (wep_owner[weapon_index_position] != "assorted") {
                        target_object.hostile_shooters = 1;
                    }
                    hostile_damage = damage_per_weapon / hit_number;
                    hostile_weapon = wep[weapon_index_position];
                    hostile_type = 1;
                    hostile_range = range[weapon_index_position];
                    hostile_splash = attack_count_mod;

                    scr_clean(target_object, hostile_type, hit_number, hostile_damage, hostile_weapon, hostile_range, hostile_splash, armour_pierce);
                }
            } else if (((damage_type == "arp") || (damage_type == "dread")) && (armour_pierce > 0) && (stop == 0) && (shots_fired > 0)) {
                var damage_per_weapon, hit_number;
                damage_per_weapon = aggregate_damage;
                if (aggregate_damage == 0) {
                    damage_per_weapon = shots_fired;
                }
                if (melee_or_ranged != "wall") {
                    shots_fired *= attack_count_mod;
                }
                if (melee_or_ranged == "melee") {
                    if (shots_fired > ((target_object.veh + target_object.dreads) * 5)) {
                        doom = ((target_object.veh + target_object.dreads) * 5) / shots_fired;
                    }
                }
                hit_number = shots_fired;

                if ((doom != 0) && (shots_fired > 1)) {
                    damage_per_weapon = floor((doom * damage_per_weapon));
                    hit_number = floor(hit_number * doom);
                }

                if (damage_per_weapon == 0) {
                    damage_per_weapon = shots_fired * doom;
                }

                if (hit_number > 0 && instance_exists(target_object)) {
                    hostile_weapon = wep[weapon_index_position];
                    hostile_range = range[weapon_index_position];
                    hostile_splash = attack_count_mod;
                    hostile_damage = damage_per_weapon / hit_number;
                    if (melee_or_ranged == "wall") {
                        var dest = 0;

                        hostile_damage -= target_object.ac;
                        hostile_damage = max(0, hostile_damage);
                        hostile_damage = round(hostile_damage) * hit_number;
                        target_object.hp -= hostile_damage;
                        if (target_object.hp <= 0) {
                            dest = 1;
                        }
                        obj_nfort.hostile_weapons = hostile_weapon;
                        obj_nfort.hostile_shots = hit_number;
                        obj_nfort.hostile_damage = hostile_damage;

                        scr_flavor2(dest, "wall", hostile_range, hostile_weapon, hit_number, hostile_splash);
                    } else {
                        target_object.hostile_shooters = (wep_owner[weapon_index_position] == "assorted") ? 999 : 1;
                        hostile_type = 0;

                        scr_clean(target_object, hostile_type, hit_number, hostile_damage, hostile_weapon, hostile_range, hostile_splash, armour_pierce);
                    }
                }
            }
        }

        if (instance_exists(target_object) && (owner == eFACTION.PLAYER)) {
            var shots_fired = 0;
            var stop = 0;
            var damage_type = "";

            if (weapon_index_position >= 0) {
                shots_fired = wep_num[weapon_index_position];
            }

            if (shots_fired == 0) {
                exit;
            }

            while (target_type < array_length(target_object.dudes_hp)) {
                if (target_object.dudes_hp[target_type] == 0) {
                    target_type++;
                    stop = 1;
                } else {
                    stop = 0;
                    break;
                }
            }

            if (weapon_index_position >= 0) {
                if (ammo[weapon_index_position] == 0) {
                    stop = 1;
                }
                if (ammo[weapon_index_position] > 0) {
                    ammo[weapon_index_position] -= 1;
                }
            }
            if (wep[weapon_index_position] == "Missile Silo") {
                obj_ncombat.player_silos -= min(obj_ncombat.player_silos, 30);
            }

            if (damage_data != "highest") {
                damage_type = damage_data;
            }
            if ((damage_data == "highest") && (weapon_index_position >= 0)) {
                damage_type = "att";
                if ((aggregate_damage >= 100) && (armour_pierce > 0)) {
                    damage_type = "arp";
                }
            }
            if (damage_data == "highest") {
                if (weapon_index_position == -51 || weapon_index_position == -52 || weapon_index_position == -53) {
                    damage_type = "att";
                }
            }

            if ((weapon_index_position >= 0) || (weapon_index_position < -40)) {
                // Normal shooting
                var shots_remaining = 0;

                var that_works = false;

                if (weapon_index_position >= 0) {
                    if ((aggregate_damage > 0) && (stop == 0)) {
                        that_works = true;
                    }
                }
                if ((weapon_index_position < -40) && (stop == 0)) {
                    that_works = true;
                }

                if (that_works == true) {
                    var damage_per_weapon = 0, c = 0, ap = 0, wii = "";
                    var attack_count_mod = 0;

                    if (weapon_index_position >= 0) {
                        damage_per_weapon = aggregate_damage / wep_num[weapon_index_position];
                        ap = armour_pierce;
                    } // Average damage
                    if (weapon_index_position < -40) {
                        wii = "";
                        attack_count_mod = 3;

                        if (weapon_index_position == -51) {
                            wii = "Heavy Bolter Emplacement";
                            at = 160;
                            armour_pierce = 0;
                        }
                        if (weapon_index_position == -52) {
                            wii = "Missile Launcher Emplacement";
                            at = 200;
                            armour_pierce = -1;
                        }
                        if (weapon_index_position == -53) {
                            wii = "Missile Silo";
                            at = 250;
                            armour_pierce = 0;
                        }
                    }

                    attack_count_mod = max(1, splash[weapon_index_position]);

                    // The first group and every overflow group are resolved by the same helper.
                    var _hits = resolve_group_hits(damage_per_weapon, armour_pierce, target_object, target_type, shots_fired, attack_count_mod);
                    final_hit_damage_value = _hits.hit_damage;
                    c = _hits.total_damage; // New damage

                    var casualties = _hits.casualties;
                    var ponies = target_object.dudes_num[target_type];

                    if (_hits.shots_to_clear < shots_fired) {
                        // The whole group is wiped out; the shots it did not need carry over to the next group.
                        shots_remaining = shots_fired - _hits.shots_to_clear;
                    }

                    if (target_object.dudes_num[target_type] - casualties < 0) {
                        casualties = ponies;
                    }
                    if (casualties < 0) {
                        casualties = 0;
                    }

                    if (casualties >= 1) {
                        var iii = 0, found = 0, openz = 0;
                        for (iii = 0; iii <= 40; iii++) {
                            iii += 1;
                            if (found == 0) {
                                if ((obj_ncombat.dead_ene[iii] == "") && (openz == 0)) {
                                    openz = iii;
                                }
                                if ((obj_ncombat.dead_ene[iii] == target_object.dudes[target_type]) && (found == 0)) {
                                    found = iii;
                                    obj_ncombat.dead_ene_n[obj_ncombat.dead_enemies] += casualties;
                                }
                            }
                        }
                        if (found == 0) {
                            obj_ncombat.dead_enemies += 1;
                            obj_ncombat.dead_ene[openz] = string(target_object.dudes[target_type]);
                            obj_ncombat.dead_ene_n[openz] = casualties;
                        }
                    }

                    var k = 0;
                    if (shots_remaining > 0) {
                        repeat (10) {
                            if (shots_remaining > 0) {
                                var godd;
                                godd = 0;
                                k = target_type;

                                // Find similar target in this same group
                                repeat (10) {
                                    k += 1;
                                    if (godd == 0) {
                                        if ((target_object.dudes_num[k] > 0) && (target_object.dudes_vehicle[k] == target_object.dudes_vehicle[target_type])) {
                                            godd = k;
                                        }
                                    }
                                }
                                k = target_type;
                                if (godd == 0) {
                                    repeat (10) {
                                        k -= 1;
                                        if ((godd == 0) && (k >= 1)) {
                                            if ((target_object.dudes_num[k] > 0) && (target_object.dudes_vehicle[k] == target_object.dudes_vehicle[target_type])) {
                                                godd = k;
                                            }
                                        }
                                    }
                                }

                                // Found damage_per_weapon similar target to get the damage
                                if ((godd > 0) && (shots_remaining > 0)) {
                                    var _hits2 = resolve_group_hits(damage_per_weapon, armour_pierce, target_object, godd, shots_remaining, attack_count_mod);
                                    var casualties2 = min(_hits2.casualties, target_object.dudes_num[godd]);

                                    if (casualties2 < 1) {
                                        casualties2 = 0;
                                        shots_remaining = 0;
                                    } else if (casualties2 >= target_object.dudes_num[godd]) {
                                        // Group wiped out: spend only the shots it needed.
                                        shots_remaining = max(0, shots_remaining - _hits2.shots_to_clear);
                                    } else {
                                        // The budget ran out inside this group.
                                        shots_remaining = 0;
                                    }

                                    if ((casualties2 >= 1) && (shots_fired > 0)) {
                                        var iii = 0;
                                        var found = 0;
                                        var openz = 0;
                                        repeat (40) {
                                            iii += 1;
                                            if (found == 0) {
                                                if ((obj_ncombat.dead_ene[iii] == "") && (openz == 0)) {
                                                    openz = iii;
                                                }
                                                if ((obj_ncombat.dead_ene[iii] == target_object.dudes[godd]) && (found == 0)) {
                                                    found = iii;
                                                    obj_ncombat.dead_ene_n[found] += casualties2;
                                                }
                                            }
                                        }
                                        if (found == 0) {
                                            obj_ncombat.dead_enemies += 1;
                                            obj_ncombat.dead_ene[openz] = string(target_object.dudes[godd]);
                                            obj_ncombat.dead_ene_n[openz] = casualties2;
                                        }

                                        target_object.dudes_num[godd] -= casualties2;
                                        obj_ncombat.enemy_forces -= casualties2;
                                    }
                                }
                            }
                        }
                    } // End repeat 10
                    scr_flavor(weapon_index_position, target_object, target_type, shots_fired - wep_rnum[weapon_index_position], casualties);

                    if ((target_object.dudes_num[target_type] == 1) && (c > 0)) {
                        target_object.dudes_hp[target_type] -= c;
                    } // Need special flavor here for just damaging

                    if (casualties >= 1) {
                        target_object.dudes_num[target_type] -= casualties;
                        obj_ncombat.enemy_forces -= casualties;
                    }

                    obj_ncombat.register_kills_to_missions({number: casualties, target: target_object, target_type, weapon: weapon_index_position < 0 ? "defences" : wep_title[weapon_index_position]});
                }
            }

            if (stop == 0) {
                compress_enemy_array(target_object);
                destroy_empty_column(target_object);
            }
        }
    } catch (_exception) {
        ERROR_HANDLER.handle_exception(_exception);
    }
}

/// @description Resolves a volley of identical shots against one enemy group, applying armour piercing,
/// armour, damage resistance and splash. Used for the targeted group and for every overkill overflow group.
/// @param {real} _damage_per_weapon Raw damage of one shot
/// @param {real} _armour_pierce Weapon AP rating
/// @param {Id.Instance} _target_object The enemy column
/// @param {real} _group The group index inside that column
/// @param {real} _shots Number of shots available
/// @param {real} _splash Targets one shot can hit (at least 1)
/// @returns {struct} hit_damage (per shot after armour/resistance), total_damage, casualties (not capped by group size),
///     shots_to_clear (shots needed to wipe the whole group; _shots + 1 when it cannot be wiped)
function resolve_group_hits(_damage_per_weapon, _armour_pierce, _target_object, _group, _shots, _splash) {
    var _armour = _target_object.dudes_ac[_group];
    if (_target_object.dudes_vehicle[_group]) {
        if (_armour_pierce == 4) {
            _armour = 0;
        } else if (_armour_pierce == 3) {
            _armour *= 2;
        } else if (_armour_pierce == 2) {
            _armour *= 4;
        } else if (_armour_pierce == 1) {
            _armour *= 6;
        }
    } else {
        if (_armour_pierce == 4) {
            _armour = 0;
        } else if (_armour_pierce == 3) {
            _armour *= 1.5;
        } else if (_armour_pierce == 2) {
            _armour *= 2;
        } else if (_armour_pierce == 1) {
            _armour *= 3;
        }
    }

    var _hit_damage = max(0, _damage_per_weapon - _armour) * _target_object.dudes_dr[_group];
    var _total_damage = _shots * _hit_damage;
    var _hp = _target_object.dudes_hp[_group];
    var _num = _target_object.dudes_num[_group];

    var _casualties = min(floor(_total_damage / _hp), _shots * _splash);
    if ((_num == 1) && ((_hp - _total_damage) <= 0)) {
        _casualties = 1;
    }

    var _shots_to_clear = _shots + 1;
    if (_hit_damage > 0) {
        _shots_to_clear = max(ceil((_num * _hp) / _hit_damage), ceil(_num / _splash));
    }

    return {
        hit_damage: _hit_damage,
        total_damage: _total_damage,
        casualties: _casualties,
        shots_to_clear: _shots_to_clear,
    };
}
