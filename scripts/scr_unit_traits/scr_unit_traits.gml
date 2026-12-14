function initialize_marine_traits() {
    global.trait_list = json_to_gamemaker(working_directory + "/data/traits.json", json_parse);
}

//TODO Jsonify
global.astartes_trait_dist = [
    [
        "beast_slayer",
        [
            499,
            498,
        ],
        {
            recruit_world_type: [
                [
                    "Ice",
                    -2,
                ],
                [
                    "Lava",
                    -1,
                ],
                [
                    "Death",
                    -10,
                ],
                [
                    "Forge",
                    1,
                ],
                [
                    "Shrine",
                    2,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.EXPOSURE,
                    -1,
                ],
                [
                    eTRIALS.HUNTING,
                    -3,
                ],
                [
                    eTRIALS.APPRENTICESHIP,
                    1,
                ],
                [
                    eTRIALS.KNOWLEDGE,
                    1,
                ],
            ],
        },
    ],
    [
        "very_hard_to_kill",
        [
            399,
            396,
        ],
        {
            recruit_world_type: [
                [
                    "Ice",
                    -1,
                ],
                [
                    "Lava",
                    -4,
                ],
                [
                    "Death",
                    -4,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.EXPOSURE,
                    -3,
                ],
                [
                    eTRIALS.SURVIVAL,
                    -2,
                ],
                [
                    eTRIALS.APPRENTICESHIP,
                    1,
                ],
            ],
        },
    ],
    [
        "harshborn",
        [
            149,
            147,
        ],
        {
            recruit_world_type: [
                [
                    "Ice",
                    -2,
                ],
                [
                    "Lava",
                    -1,
                ],
                [
                    "Death",
                    -3,
                ],
                [
                    "Forge",
                    1,
                ],
                [
                    "Shrine",
                    2,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.EXPOSURE,
                    -1,
                ],
            ],
        },
    ],
    [
        "scholar",
        [
            149,
            147,
        ],
        {
            recruit_world_type: [
                [
                    "Feudal",
                    -1,
                ],
                [
                    "Shrine",
                    -4,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.KNOWLEDGE,
                    -2,
                ],
                [
                    eTRIALS.APPRENTICESHIP,
                    -1,
                ],
                [
                    eTRIALS.BLOODDUEL,
                    1,
                ],
            ],
        },
    ],
    [
        "feral",
        [
            299,
            296,
        ],
        {
            recruit_world_type: [
                [
                    "Ice",
                    -2,
                ],
                [
                    "Lava",
                    -1,
                ],
                [
                    "Death",
                    -3,
                ],
                [
                    "Forge",
                    50,
                ],
                [
                    "Shrine",
                    2,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.KNOWLEDGE,
                    3,
                ],
                [
                    eTRIALS.APPRENTICESHIP,
                    10,
                ],
                [
                    eTRIALS.BLOODDUEL,
                    -1,
                ],
                [
                    eTRIALS.SURVIVAL,
                    -1,
                ],
            ],
        },
    ],
    [
        "brawler",
        [
            99,
            98,
        ],
        {
            chapter_name: [
                "Space Wolves",
                [
                    199,
                    189,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.BLOODDUEL,
                    -2,
                ],
            ],
        },
    ],
    [
        "brute",
        [
            199,
            197,
        ],
        {
            recruit_world_type: [
                [
                    "Ice",
                    -1,
                ],
                [
                    "Lava",
                    -1,
                ],
                [
                    "Death",
                    -1,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.BLOODDUEL,
                    -1,
                ],
                [
                    eTRIALS.APPRENTICESHIP,
                    1,
                ],
            ],
        },
    ],
    [
        "charismatic",
        [
            99,
            98,
        ],
        {
            recruit_world_type: [
                [
                    "Shrine",
                    -3,
                ],
                [
                    "Temperate",
                    -2,
                ],
                [
                    "Agri",
                    -2,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.KNOWLEDGE,
                    -1,
                ],
            ],
        },
    ],
    [
        "skeptic",
        [
            99,
            98,
        ],
    ],
    [
        "blunt",
        [
            99,
            98,
        ],
    ],
    [
        "nimble",
        [
            99,
            98,
        ],
        {
            recruit_trial: [
                [
                    eTRIALS.HUNTING,
                    -1,
                ],
            ],
        },
    ],
    [
        "recluse",
        [
            199,
            198,
        ],
        {
            recruit_trial: [
                [
                    eTRIALS.HUNTING,
                    -1,
                ],
                [
                    eTRIALS.EXPOSURE,
                    -1,
                ],
            ],
        },
    ],
    [
        "perfectionist",
        [
            99,
            98,
        ],
        {
            recruit_trial: [
                [
                    eTRIALS.KNOWLEDGE,
                    -3,
                ],
                [
                    eTRIALS.HUNTING,
                    -1,
                ],
            ],
        },
    ],
    [
        "observant",
        [
            99,
            98,
        ],
        {
            recruit_trial: [
                [
                    eTRIALS.KNOWLEDGE,
                    -1,
                ],
                [
                    eTRIALS.HUNTING,
                    -1,
                ],
            ],
        },
    ],
    [
        "cunning",
        [
            99,
            98,
        ],
        {
            recruit_world_type: [
                [
                    "Hive",
                    -4,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.HUNTING,
                    -3,
                ],
            ],
        },
    ],
    [
        "guardian",
        [
            99,
            98,
        ],
    ],
    [
        "technophobe",
        [
            99,
            98,
        ],
        {
            "progenitor": [
                ePROGENITOR.IRON_HANDS,
                [
                    999,
                    998,
                ],
            ],
            recruit_world_type: [
                [
                    "Ice",
                    -5,
                ],
                [
                    "Death",
                    -2,
                ],
                [
                    "Forge",
                    50,
                ],
            ],
        },
    ],
    [
        "jaded",
        [
            99,
            98,
        ],
    ],
    [
        "strong",
        [
            99,
            98,
        ],
        {
            recruit_trial: [
                [
                    eTRIALS.CHALLENGE,
                    -1,
                ],
            ],
        },
    ],
    [
        "fast_learner",
        [
            149,
            148,
        ],
    ],
    [
        "feet_floor",
        [
            199,
            198,
        ],
        {
            chapter_name: [
                "Space Wolves",
                [
                    99,
                    69,
                ],
            ],
        },
    ],
    [
        "paragon",
        [
            999,
            998,
        ],
    ],
    [
        "favoured_by_the_warp",
        [
            299,
            298,
        ],
        {
            "disadvantage": [
                "Favoured By The Warp",
                [
                    10,
                    9,
                ],
            ],
        },
    ],
    [
        "warp_tainted",
        [
            299,
            298,
        ],
        {
            "disadvantage": [
                "Warp Tainted",
                [
                    20,
                    1,
                ],
            ],
        },
    ],
    [
        "shitty_luck",
        [
            99,
            98,
        ],
        {
            "disadvantage": [
                "Shitty Luck",
                [
                    3,
                    2,
                ],
            ],
        },
    ],
    [
        "lucky",
        [
            99,
            98,
        ],
        {
            "advantage": [
                "Great Luck",
                [
                    3,
                    2,
                ],
            ],
        },
    ],
    [
        "natural_leader",
        [
            199,
            198,
        ],
        {
            recruit_world_type: [
                [
                    "Temperate",
                    -2,
                ],
                [
                    "Shrine",
                    -4,
                ],
            ],
        },
    ],
    [
        "slow_and_purposeful",
        [
            99,
            98,
        ],
        {
            "advantage": [
                "Devastator Doctrine",
                [
                    299,
                    99,
                ],
            ],
        },
    ],
    [
        "melee_enthusiast",
        [
            99,
            98,
        ],
        {
            "advantage": [
                "Assault Doctrine",
                [
                    299,
                    99,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.BLOODDUEL,
                    -1,
                ],
                [
                    eTRIALS.CHALLENGE,
                    -1,
                ],
            ],
        },
    ],
    [
        "lightning_warriors",
        [
            99,
            98,
        ],
        {
            "advantage": [
                "Lightning Warriors",
                [
                    299,
                    99,
                ],
            ],
        },
    ],
    [
        "zealous_faith",
        [
            99,
            98,
        ],
        {
            "disadvantage": [
                "Psyker Intolerant",
                [
                    299,
                    199,
                ],
            ],
            recruit_world_type: [
                [
                    "Shrine",
                    -15,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.KNOWLEDGE,
                    -2,
                ],
            ],
        },
    ],
    [
        "faithless",
        [
            999,
            979,
        ],
        {
            "disadvantage": [
                "Small Reclusiam",
                [
                    999,
                    49,
                ],
                "required",
            ],
        },
    ],
    [
        "flesh_is_weak",
        [
            999,
            998,
        ],
        {
            "advantage": [
                "Tech-Cult Religion",
                [
                    999,
                    599,
                ],
                "required",
            ],
            progenitor: [
                ePROGENITOR.IRON_HANDS,
                [
                    999,
                    799,
                ],
                "required",
            ],
            recruit_world_type: [
                [
                    "Forge",
                    -300,
                ],
                [
                    "Lava",
                    -15,
                ],
            ],
        },
    ],
    [
        "tinkerer",
        [
            199,
            198,
        ],
        {
            chapter_name: [
                "Iron Hands",
                [
                    49,
                    47,
                ],
            ],
            recruit_world_type: [
                [
                    "Forge",
                    -15,
                ],
                [
                    "Hive",
                    -7,
                ],
            ],
        },
    ],
    [
        "crafter",
        [
            299,
            298,
        ],
        {
            advantage: [
                "Crafters",
                [
                    299,
                    297,
                ],
            ],
            recruit_world_type: [
                [
                    "Forge",
                    -2,
                ],
                [
                    "Lava",
                    -2,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.APPRENTICESHIP,
                    -1,
                ],
            ],
        },
    ],
    [
        "honorable",
        [
            299,
            297,
        ],
        {
            recruit_world_type: [
                [
                    "Feudal",
                    -9,
                ],
                [
                    "Temperate",
                    -3,
                ],
                [
                    "Desert",
                    -9,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.BLOODDUEL,
                    1,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.CHALLENGE,
                    -1,
                ],
            ],
        },
    ],
    [
        "duelist",
        [
            299,
            298,
        ],
        {
            chapter_name: [
                "Black Templars",
                [
                    199,
                    197,
                ],
            ],
            recruit_world_type: [
                [
                    "Feudal",
                    -9,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.CHALLENGE,
                    -2,
                ],
            ],
        },
    ],
    [
        "siege_master",
        [
            299,
            297,
        ],
        {
            recruit_world_type: [
                [
                    "Feudal",
                    -6,
                ],
                [
                    "hive",
                    -2,
                ],
                [
                    "ice",
                    1,
                ],
            ],
            recruit_trial: [
                [
                    eTRIALS.APPRENTICESHIP,
                    -2,
                ],
            ],
        },
    ],
    [
        "secretive_knights",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Dark Angels",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "warriors_of_the_wind",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "White Scars",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "wolf_prince",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Space Wolves",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "obstinate_defenders",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Imperial Fists",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "host_of_angels",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Blood Angels",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "will_of_iron",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Iron Hands",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "students_of_war",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Ultramarines",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "keepers_of_the_flame",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Salamanders",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
    [
        "shadow_masters",
        [
            1,
            1,
        ],
        {
            chapter_name: [
                "Raven Guard",
                [
                    499,
                    -1,
                ],
            ],
        },
    ],
];

function scr_marine_trait_spawning(distribution_set) {
    // A modifier entry may carry a third element "required". Conditions flagged this way are
    // OR-ed: the trait can only spawn if at least one of them is met. Other modifiers
    // (e.g. recruit_world_type) never lift this block.
    function is_state_required(mod_area) {
        return array_length(mod_area) > 2 && mod_area[2] == "required";
    }
    for (var i = 0; i < array_length(distribution_set); i++) {
        //standard distribution for trait
        if (array_length(distribution_set[i]) == 2) {
            if (irandom(distribution_set[i][1][0]) > distribution_set[i][1][1]) {
                add_trait(distribution_set[i][0]);
            }
        } else if (array_length(distribution_set[i]) == 3) {
            //trait has conditions
            var dist_modifiers = variable_clone(distribution_set[i][2]);
            var dist_rate = [];
            array_copy(dist_rate, 0, distribution_set[i][1], 0, array_length(distribution_set[i][1]));
            var has_required = false;
            var required_met = false;
            var condition_keys = ["disadvantage", "advantage", "progenitor", "chapter_name"];
            for (var k = 0; k < array_length(condition_keys); k++) {
                var key = condition_keys[k];
                if (!struct_exists(dist_modifiers, key)) {
                    continue;
                }
                var condition = dist_modifiers[$ key];
                var is_met = false;
                switch (key) {
                    case "disadvantage":
                        is_met = scr_has_disadv(condition[0]);
                        break;
                    case "advantage":
                        is_met = scr_has_adv(condition[0]);
                        break;
                    case "progenitor":
                        is_met = obj_ini.progenitor == condition[0];
                        break;
                    case "chapter_name":
                        is_met = global.chapter_name == condition[0];
                        break;
                }
                if (is_met) {
                    dist_rate = condition[1]; //apply new modifier rate
                }
                if (is_state_required(condition)) {
                    has_required = true;
                    if (is_met) {
                        required_met = true;
                    }
                }
            }
            if (has_required && !required_met) {
                continue;
            }
            if (struct_exists(spawn_data, "recruit_data")) {
                var recruit_world_data = spawn_data.recruit_data;
                if (struct_exists(dist_modifiers, "recruit_world_type")) {
                    var type_data = dist_modifiers.recruit_world_type;
                    for (var t = 0; t < array_length(type_data); t++) {
                        if (type_data[t][0] == recruit_world_data.recruit_world) {
                            dist_rate[1] += type_data[t][1];
                        }
                    }
                }
                if (struct_exists(dist_modifiers, "recruit_trial")) {
                    var trial_data = dist_modifiers.recruit_trial;
                    for (var t = 0; t < array_length(trial_data); t++) {
                        if (trial_data[t][0] == recruit_world_data.aspirant_trial) {
                            dist_rate[1] += trial_data[t][1];
                        }
                    }
                }
            }
            if (irandom(dist_rate[0]) > dist_rate[1]) {
                add_trait(distribution_set[i][0]);
            }
        }
    }
}
