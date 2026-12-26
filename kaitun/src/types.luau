-- Auto-generated; do not edit manually

-- src/core/config.luau
export type ConfigValue = boolean | number | string | { [string]: boolean? }

export type ActionCallback = (new: ConfigValue?, old: ConfigValue?) -> ()

export type ConfigEvents = {
	Update: ((value: ConfigValue) -> ())?,
	Listeners: { (value: ConfigValue) -> ()? },
	DropdownClose: (() -> ())?,
}

-- src/core/config.types.luau
export type StateConfig = {
	dev_draw_paths: boolean,
	field: string,
	autofarm: boolean,
	face_balloons: boolean,
	face_gballoons: boolean,
	face_bubbles: boolean,
	face_gbubbles: boolean,
	face_blooms: boolean,
	face_center: boolean,
	face_direction: boolean,
	face_direction_dir: "North" | "West" | "South" | "East",
	face_fires: boolean,
	face_refresh: boolean,
	face_method: "Shift Lock" | "BodyGyro",
	guiding: boolean,
	guidingfieldsbl: { [string]: boolean? },
	follow: string,
	follow_fields_bl: { [string]: boolean? },
	follow_sprinkler_only: boolean,
	badges: boolean,
	badges_bl: { [string]: boolean? },
	badges_prio: "Highest Level" | "Lowest Level" | "Lowest Pollen Needed",
	badges_claim: boolean,
	smiley: boolean,
	duped_tokens: boolean,
	honey_tokens: boolean,
	gummy_star: boolean,
	blooms: boolean,
	petals: boolean,
	fuzzbombs: boolean,
	leaves: boolean,
	marks: boolean,
	clouds: boolean,
	balloons: boolean,
	scorching: boolean,
	scorching_score: number,
	xflame: boolean,
	xflame_tokens: number,
	flames: boolean,
	precise: boolean,
	precise_mark: boolean,
	precise_mark_stand: boolean,
	pop_star: boolean,
	bubbles: boolean,
	combo: boolean,
	combo_field: boolean,
	combo_amount: number,
	coconuts: boolean,
	showers: boolean,
	convert_honey: boolean,
	convert_honey_at: number,
	convert_wait: boolean,
	convert_wait_time: number,
	convert_precise_stand: boolean,
	convert_precise_stand_at: number,
	convert_coconut_stand: boolean,
	convert_coconut_stand_at: number,
	convert_coconut_use: boolean,
	convert_coconut_use_at: number,
	convert_instant: boolean,
	convert_allowed_instants: { [string]: boolean? },
	convert_festive_gift: boolean,
	convert_field: boolean,
	convert_reset: boolean,
	convert_balloon: boolean,
	convert_balloon_at: number,
	convert_enzymes: boolean,
	convert_balloon_bag: boolean,
	convert_balloon_bloat: boolean,
	convert_honey_mask: boolean,
	convert_honey_mask_wreath: boolean,
	convert_default_mask: "Demon Mask" | "Diamond Mask" | "Gummy Mask" | "Bubble Mask" | "Fire Mask",
	convert_cool_breeze: boolean,
	convert_snowflake: boolean,
	convert_snowflake_at: number,
	sprouts_enabled: boolean,
	sprouts_fields_bl: { [string]: boolean? },
	sprouts_rarity_bl: { [string]: boolean? },
	sprouts_plant: boolean,
	sprouts_plant_day: boolean,
	sprouts_plant_night: boolean,
	sprouts_collect: boolean,
	puffs_enabled: boolean,
	puffs_high_lvl_priority: boolean,
	puffs_maintain: boolean,
	puffs_min_lvl: number,
	puffs_max_lvl: number,
	puffs_min_time: number,
	puffs_min_rarity: "Common" | "Rare" | "Epic",
	puffs_fields_bl: { [string]: boolean? },
	puffs_priority_fields: { [string]: boolean? },
	stingers: boolean,
	stingers_wl: { [string]: boolean? },
	starsaw: boolean,
	starsaw_wl: { [string]: boolean? },
	baby_love: boolean,
	baby_love_farm: boolean,
	tunnel_bear: boolean,
	king_beetle: boolean,
	amulet_kb: boolean,
	amulet_kb_old: boolean,
	avoid_mobs: boolean,
	aphid: boolean,
	ladybug: boolean,
	beetle: boolean,
	spider: boolean,
	mantis: boolean,
	scorpion: boolean,
	werewolf: boolean,
	vicious: boolean,
	vicious_daily: boolean,
	vicious_gifted: boolean,
	vicious_ignore: boolean,
	vicious_min: number,
	vicious_max: number,
	windy: boolean,
	windy_min: number,
	windy_max: number,
	windy_degrade: boolean,
	windy_max_kills: number,
	vials_donate: boolean,
	vials_min: number,
	crab: boolean,
	crab_oil: boolean,
	mondo: boolean,
	mondo_loot: boolean,
	mondo_time: number,
	mondo_prep: boolean,
	mondo_prep_time: number,
	snail: boolean,
	amulet_snail: boolean,
	amulet_snail_old: boolean,
	ant: boolean,
	ant_buy_pass: boolean,
	amulet_ant: boolean,
	amulet_ant_old: boolean,
	snowbear: boolean,
	roboparty: boolean,
	roboparty_spawn: boolean,
	roboparty_mobs_bl: { [string]: boolean? },
	quest_enabled: boolean,
	quest_claim: { [string]: boolean? },
	quest_best_blue_field: string,
	quest_best_red_field: string,
	quest_best_white_field: string,
	quest_goo_method: "Passive" | "Gumdrops",
	quest_xmas: boolean,
	quest_xmas_prio: boolean,
	quest_pollen: boolean,
	quest_goo: boolean,
	quest_mobs: boolean,
	quest_ants: boolean,
	quest_rage_tokens: boolean,
	quest_puffs: boolean,
	quest_petals: boolean,
	quest_near_blooms: boolean,
	quest_duped_tokens: boolean,
	quest_windshrine: boolean,
	quest_memory_match: boolean,
	quest_share_beans: boolean,
	quest_craft: boolean,
	quest_items: boolean,
	quest_toys: boolean,
	quest_tools: boolean,
	quest_planters: boolean,
	quest_allowed_planters: { [string]: boolean? },
	quest_bear_priority: boolean,
	quest_beebear: boolean,
	quest_gummybear: boolean,
	quest_blackbear: boolean,
	quest_motherbear: boolean,
	quest_pandabear: boolean,
	quest_sciencebear: boolean,
	quest_dapperbear: boolean,
	quest_onett: boolean,
	quest_spiritbear: boolean,
	quest_blackbear2: boolean,
	quest_brownbear: boolean,
	quest_buckobee: boolean,
	quest_rileybee: boolean,
	quest_honeybee: boolean,
	quest_polarbear: boolean,
	quest_feed_bees: boolean,
	quest_level_bees: boolean,
	quest_treats: boolean,
	quest_rj: boolean,
	quest_rj_bee_bl: { [string]: boolean? },
	planters_enabled: boolean,
	planters_method: "Manual" | "Nectar" | "Cycles",
	planters_nectar_farm_field: boolean,
	planters_nectar_ignore_smoking: boolean,
	planters_nectar_ignore_field_degradation: boolean,
	planters_nectar_preset: "Blue" | "Red" | "White" | "Custom",
	planters_nectar_allowed_planters: { [string]: boolean? },
	planters_nectar_fields_bl: { [string]: boolean? },
	planters_nectar_harvest_atpercentage: boolean,
	planters_nectar_harvest_at: number,
	planters_nectar_harvest_after_time: boolean,
	planters_nectar_time_to_harvest: number,
	planters_nectar_comforting: boolean,
	planters_nectar_comforting_p: number,
	planters_nectar_comforting_min: number,
	planters_nectar_motivating: boolean,
	planters_nectar_motivating_p: number,
	planters_nectar_motivating_min: number,
	planters_nectar_satisfying: boolean,
	planters_nectar_satisfying_p: number,
	planters_nectar_satisfying_min: number,
	planters_nectar_refreshing: boolean,
	planters_nectar_refreshing_p: number,
	planters_nectar_refreshing_min: number,
	planters_nectar_invigorating: boolean,
	planters_nectar_invigorating_p: number,
	planters_nectar_invigorating_min: number,
	planters_rewards_enabled: boolean,
	planters_rewards_swirled: boolean,
	planters_rewards_swirled_p: { [string]: boolean? },
	planters_rewards_caustic: boolean,
	planters_rewards_caustic_p: { [string]: boolean? },
	planters_manual_planter1_harvest: boolean,
	planters_manual_planter1_plant: boolean,
	planters_manual_farm_field: boolean,
	planters_manual_planter1_ignore_smoking: boolean,
	planters_manual_planter1_planter: "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_manual_planter1_field1: string,
	planters_manual_planter1_field2: string,
	planters_manual_planter1_field3: string,
	planters_manual_planter1_field4: string,
	planters_manual_planter1_harvest_at_percentage: boolean,
	planters_manual_planter1_harvest_at: number,
	planters_manual_planter1_harvest_after_time: boolean,
	planters_manual_planter1_time_to_harvest: number,
	planters_manual_planter2_harvest: boolean,
	planters_manual_planter2_plant: boolean,
	planters_manual_planter2_ignore_smoking: boolean,
	planters_manual_planter2_planter: "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_manual_planter2_field1: string,
	planters_manual_planter2_field2: string,
	planters_manual_planter2_field3: string,
	planters_manual_planter2_field4: string,
	planters_manual_planter2_harvest_at_percentage: boolean,
	planters_manual_planter2_harvest_at: number,
	planters_manual_planter2_harvest_after_time: boolean,
	planters_manual_planter2_time_to_harvest: number,
	planters_manual_planter3_harvest: boolean,
	planters_manual_planter3_plant: boolean,
	planters_manual_planter3_ignore_smoking: boolean,
	planters_manual_planter3_planter: "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_manual_planter3_field1: string,
	planters_manual_planter3_field2: string,
	planters_manual_planter3_field3: string,
	planters_manual_planter3_field4: string,
	planters_manual_planter3_harvest_at_percentage: boolean,
	planters_manual_planter3_harvest_at: number,
	planters_manual_planter3_harvest_after_time: boolean,
	planters_manual_planter3_time_to_harvest: number,
	planters_cycles_cycle1_harvest_at_percentage: boolean,
	planters_cycles_cycle1_harvest_at: number,
	planters_cycles_cycle1_harvest_after_time: boolean,
	planters_cycles_cycle1_time_to_harvest: number,
	planters_cycles_cycle1_ignore_smoking: boolean,
	planters_cycles_cycle1_planter1: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle1_field1: string,
	planters_cycles_cycle1_planter2: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle1_field2: string,
	planters_cycles_cycle1_planter3: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle1_field3: string,
	planters_cycles_cycle2_harvest_at_percentage: boolean,
	planters_cycles_cycle2_harvest_at: number,
	planters_cycles_cycle2_harvest_after_time: boolean,
	planters_cycles_cycle2_time_to_harvest: number,
	planters_cycles_cycle2_ignore_smoking: boolean,
	planters_cycles_cycle2_planter1: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle2_field1: string,
	planters_cycles_cycle2_planter2: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle2_field2: string,
	planters_cycles_cycle2_planter3: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle2_field3: string,
	planters_cycles_cycle3_harvest_at_percentage: boolean,
	planters_cycles_cycle3_harvest_at: number,
	planters_cycles_cycle3_harvest_after_time: boolean,
	planters_cycles_cycle3_time_to_harvest: number,
	planters_cycles_cycle3_ignore_smoking: boolean,
	planters_cycles_cycle3_planter1: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle3_field1: string,
	planters_cycles_cycle3_planter2: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle3_field2: string,
	planters_cycles_cycle3_planter3: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle3_field3: string,
	planters_cycles_cycle4_harvest_at_percentage: boolean,
	planters_cycles_cycle4_harvest_at: number,
	planters_cycles_cycle4_harvest_after_time: boolean,
	planters_cycles_cycle4_time_to_harvest: number,
	planters_cycles_cycle4_ignore_smoking: boolean,
	planters_cycles_cycle4_planter1: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle4_field1: string,
	planters_cycles_cycle4_planter2: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle4_field2: string,
	planters_cycles_cycle4_planter3: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle4_field3: string,
	planters_cycles_cycle5_harvest_at_percentage: boolean,
	planters_cycles_cycle5_harvest_at: number,
	planters_cycles_cycle5_harvest_after_time: boolean,
	planters_cycles_cycle5_time_to_harvest: number,
	planters_cycles_cycle5_ignore_smoking: boolean,
	planters_cycles_cycle5_planter1: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle5_field1: string,
	planters_cycles_cycle5_planter2: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle5_field2: string,
	planters_cycles_cycle5_planter3: "None" | "Paper Planter" | "Ticket Planter" | "Sticker Planter" | "Festive Planter" | "Plastic Planter" | "Candy Planter" | "Red Clay Planter" | "Blue Clay Planter" | "Tacky Planter" | "Pesticide Planter" | "Petal Planter" | "Heat-Treated Planter" | "Hydroponic Planter" | "The Planter Of Plenty",
	planters_cycles_cycle5_field3: string,
	toys_enabled: boolean,
	toys_interrupt: boolean,
	toys_int_wl: { [string]: boolean? },
	honeystorm: boolean,
	wealth_clock: boolean,
	sprout_summoner: boolean,
	meteor: boolean,
	boosters_enabled: boolean,
	boosters_required: boolean,
	boosters_fields_bl: { [string]: boolean? },
	boosters_allowed: { [string]: boolean? },
	boosters_min: number,
	boosters_wanted: number,
	boosters_dice_time: number,
	beesmas_feast: boolean,
	candles: boolean,
	gingerbread_house: boolean,
	onett_lid_art: boolean,
	samovar: boolean,
	stockings: boolean,
	snow_machine: boolean,
	gummy_beacon: boolean,
	gummy_beacon_activate: boolean,
	gummy_beacon_fields_bl: { [string]: boolean? },
	dispenser_blueberry: boolean,
	dispenser_honey: boolean,
	dispenser_strawberry: boolean,
	dispenser_treat: boolean,
	dispenser_coconut: boolean,
	dispenser_antpass: boolean,
	dispenser_robopass: boolean,
	dispenser_royaljelly: boolean,
	dispenser_glue: boolean,
	memorymatch_basic: boolean,
	memorymatch_mega: boolean,
	memorymatch_night: boolean,
	memorymatch_extreme: boolean,
	memorymatch_winter: boolean,
	windshrine: boolean,
	winds_farm: boolean,
	winds_fields_bl: { [string]: boolean? },
	windshrine_item: string,
	windshrine_amount: number,
	materials: boolean,
	stacker: boolean,
	stacker_tickets: boolean,
	stacker_discard: boolean,
	printer: boolean,
	printer_eggs: { [string]: boolean? },
	prog: boolean,
	dapper: boolean,
	dapper_slots: number,
	bq_del: boolean,
	bq_real_pot: boolean,
	bq_wax_predictor: boolean,
	condenser: boolean,
	condenser_nectars: { [string]: boolean? },
	star_amulet: boolean,
	star_amulet_double: boolean,
	hive_gifted_basic: boolean,
	hive_buy_eggs: boolean,
	hive_eggs_amount: number,
	hive_buy_rj: boolean,
	hive_rj_amount: number,
	hive_buy_all: boolean,
	hive_rj: boolean,
	hive_rj_stop_gifted: boolean,
	hive_rj_bee_types: { [string]: boolean? },
	hive_rj_rarity: { [string]: boolean? },
	hive_mutations: boolean,
	hive_neonberry: boolean,
	hive_feed_type: "Bitterberry" | "Royal Jelly",
	hive_feed_amount: number,
	hive_mutations_bee_types: { [string]: boolean? },
	hive_lvl_up: boolean,
	hive_buy_treats: boolean,
	hive_lvl_up_buy_all: boolean,
	hive_target_lvl: number,
	rbc_enabled: boolean,
	rbc_preset: "Blue" | "Red" | "White",
	rbc_buy_drives: { [string]: boolean? },
	rbc_quit_at_round: boolean,
	rbc_disable_at_round: boolean,
	rbc_disable_at_round_min: number,
	rbc_buy_pass: boolean,
	rbc_pass_cooldown: number,
	rbc_precise: boolean,
	rbc_precise_min: number,
	rbc_reroll_bees: boolean,
	rbc_reroll_bees_max: number,
	rbc_gold_cog: boolean,
	rbc_gold_cog_max: number,
	rbc_materials: boolean,
	rbc_boosters: boolean,
	rbc_booster_srbc: boolean,
	rbc_boosters_round: number,
	rbc_stacker: boolean,
	rbc_stacker_rbc: boolean,
	rbc_stacker_round: number,
	rbc_best_blue_field: string,
	rbc_best_red_field: string,
	rbc_best_white_field: string,
	rbc_goo_method: "Passive" | "Gumdrops",
	rbc_homepage: boolean,
	rbc_homepage_min: number,
	rbc_highest_cog: boolean,
	rbc_cog_convert: boolean,
	rbc_cog_max_round: number,
	rbc_reroll_quests: boolean,
	rbc_reroll_quests_min: number,
	rbc_cog_upgrades: boolean,
	rbc_reroll_upgrades: boolean,
	rbc_reroll_upgrades_max: number,
	rbc_upgrades: boolean,
	rbc_mask: boolean,
	rbc_mask_min_round: number,
	rbc_blue_mask: "Diamond Mask" | "Bubble Mask" | "Demon Mask" | "Fire Mask" | "Gummy Mask" | "Honey Mask",
	rbc_red_mask: "Diamond Mask" | "Bubble Mask" | "Demon Mask" | "Fire Mask" | "Gummy Mask" | "Honey Mask",
	rbc_white_mask: "Diamond Mask" | "Bubble Mask" | "Demon Mask" | "Fire Mask" | "Gummy Mask" | "Honey Mask",
	rbc_tool: boolean,
	rbc_tool_min_round: number,
	rbc_blue_tool: "Dark Scythe" | "Gummyballer" | "Tide Popper" | "Petal Wand",
	rbc_red_tool: "Dark Scythe" | "Gummyballer" | "Tide Popper" | "Petal Wand",
	rbc_white_tool: "Dark Scythe" | "Gummyballer" | "Tide Popper" | "Petal Wand",
	amulet_cog: boolean,
	amulet_cog_old: boolean,
	webhook: boolean,
	webhook_url: string,
	webhook_interval: number,
	webhook_balloon: boolean,
	webhook_nectars: boolean,
	webhook_planters: boolean,
	webhook_items: boolean,
	webhook_console: boolean,
	webhook_quest_done: boolean,
	webhook_stickers: boolean,
	webhook_beequips: boolean,
	webhook_drives: boolean,
	webhook_dappershop: boolean,
	webhook_disconnect: boolean,
	webhook_disconnect_id: string,
	webhook_graph: boolean,
	webhook_graph_url: string,
	dashboard: boolean,
	dashboard_key: string,
	cannon: boolean,
	jump_shortcuts: boolean,
	anonymous: boolean,
	auto_rejoin: boolean,
	enable_websocket: boolean,
	slider_text_boxes: boolean,
	mobile_toggle: boolean,
	start_minimized: boolean,
	window_title: string,
	window_background: string,
	color: string,
	hide_tokens: boolean,
	hide_honey_tokens: boolean,
	hide_particles: boolean,
	hide_particles_bl: { [string]: boolean? },
	hide_duped_tokens: boolean,
	hide_blooms: boolean,
	hide_marks: boolean,
	hide_bees: boolean,
	hide_flowers: boolean,
	hide_balloons: boolean,
	hide_textures: boolean,
	hide_decorations: boolean,
	hide_3d_rendering: boolean,
	hide_other_players: boolean,
	hide_bssui: boolean,
	hide_main: boolean,
	duped_tokens_wl: { [string]: boolean? },
	materials_gumdrops: boolean,
	materials_gumdrops_interval: number,
	materials_gumdrops_after_interval: boolean,
	materials_gumdrops_pop: boolean,
	materials_gumdrops_scorch: boolean,
	materials_gumdrops_gummy: boolean,
	materials_stinger: boolean,
	materials_stinger_interval: number,
	materials_stinger_after_interval: boolean,
	materials_stinger_star_saw: boolean,
	materials_enzymes: boolean,
	materials_enzymes_interval: number,
	materials_enzymes_after_interval: boolean,
	materials_enzymes_pop: boolean,
	materials_enzymes_scorch: boolean,
	materials_enzymes_gummy: boolean,
	materials_glue: boolean,
	materials_glue_interval: number,
	materials_glue_after_interval: boolean,
	materials_glue_pop: boolean,
	materials_glue_scorch: boolean,
	materials_glue_gummy: boolean,
	materials_oil: boolean,
	materials_oil_interval: number,
	materials_oil_after_interval: boolean,
	materials_oil_pop: boolean,
	materials_oil_scorch: boolean,
	materials_oil_gummy: boolean,
	materials_snowflake: boolean,
	materials_snowflake_interval: number,
	materials_snowflake_after_interval: boolean,
	materials_snowflake_pop: boolean,
	materials_snowflake_scorch: boolean,
	materials_snowflake_gummy: boolean,
	materials_blueextract: boolean,
	materials_blueextract_interval: number,
	materials_blueextract_after_interval: boolean,
	materials_blueextract_pop: boolean,
	materials_blueextract_scorch: boolean,
	materials_blueextract_gummy: boolean,
	materials_redextract: boolean,
	materials_redextract_interval: number,
	materials_redextract_after_interval: boolean,
	materials_redextract_pop: boolean,
	materials_redextract_scorch: boolean,
	materials_redextract_gummy: boolean,
	materials_jellybeans: boolean,
	materials_jellybeans_interval: number,
	materials_jellybeans_after_interval: boolean,
	materials_jellybeans_pop: boolean,
	materials_jellybeans_scorch: boolean,
	materials_jellybeans_gummy: boolean,
	materials_cloudvial: boolean,
	materials_cloudvial_interval: number,
	materials_cloudvial_after_interval: boolean,
	materials_cloudvial_pop: boolean,
	materials_cloudvial_scorch: boolean,
	materials_cloudvial_gummy: boolean,
	materials_tropicaldrink: boolean,
	materials_tropicaldrink_interval: number,
	materials_tropicaldrink_after_interval: boolean,
	materials_tropicaldrink_pop: boolean,
	materials_tropicaldrink_scorch: boolean,
	materials_tropicaldrink_gummy: boolean,
	materials_purplepotion: boolean,
	materials_purplepotion_interval: number,
	materials_purplepotion_after_interval: boolean,
	materials_purplepotion_pop: boolean,
	materials_purplepotion_scorch: boolean,
	materials_purplepotion_gummy: boolean,
	materials_supersmoothie: boolean,
	materials_supersmoothie_interval: number,
	materials_supersmoothie_after_interval: boolean,
	materials_supersmoothie_pop: boolean,
	materials_supersmoothie_scorch: boolean,
	materials_supersmoothie_gummy: boolean,
	smiley_morph: boolean,
	smiley_love: boolean,
	smiley_scorching: boolean,
	smiley_scorching_min: number,
	smiley_inspire: boolean,
	smiley_inspire_min: number,
	smiley_focus: boolean,
	smiley_focus_min: number,
	smiley_red: boolean,
	smiley_red_min: number,
	smiley_blue: boolean,
	smiley_blue_min: number,
	smiley_duped: boolean,
	smiley_duped_min: number,
	smiley_marks: boolean,
	smiley_marks_min: number,
	stacker_stickers: { [string]: boolean? },
	discard_stickers: { [string]: boolean? },
}

-- src/core/manager.luau
export type Task = {
	read Name: string,
	read SkipConditions: { TaskSkipCondition? }?,
	read Priority: number,
	read FN: (Context, ...any) -> boolean | string,
}

-- src/features/materials.luau
export type Material =
	"Gumdrops"
	| "Stinger"
	| "Enzymes"
	| "Glue"
	| "Oil"
	| "Snowflake"
	| "Blue Extract"
	| "Red Extract"
	| "Jelly Beans"
	| "Cloud Vial"
	| "Tropical Drink"
	| "Purple Potion"
	| "Super Smoothie"

-- src/features/memory_match.luau
export type MemoryMatchGame = MemoryMatch & {
	Finished: boolean?,
}

-- src/features/quests.luau
export type QuestData = {
	Title: string,
	Description: string,
	Theme: string?,

	Type: string,
	Progress: { number }?,
	Amount: number?,
	NPC: string?,
	Field: string?,
	Color: string?,
	Type2: string?,
	Tool: string?,
	MonsterType: string?,
	Toy: string?,
	Planter: string?,
	Item: string?,
	NectarType: string?,
}

export type StateQuests = {
	List: { QuestData },
	Priority: { QuestData },
	Planters: { QuestData },
	Puffshrooms: { QuestData },
}

-- src/features/toys.luau
export type Toy = {
	Instance: Instance,
	Position: Vector3,
}

-- src/library/elements/bar.luau
export type BarInstance = Frame & {
	read UICorner: UICorner,
	read UIDragDetector: UIDragDetector,
	read TextLabel: TextLabel,
	read ImageButton: ImageButton,
}

-- src/library/elements/folder.luau
export type Folder2 = {
		read Instance: Frame,
		read Box: Frame,
		read IsHidden: () -> boolean,
		read OnAvailabilityChanged: (callback: () -> ()) -> (),
		read SetFiltered: (is_filtered: boolean) -> (),
		read SetLayout: (desktop: boolean?) -> (),
		read SetOpen: (open: boolean) -> (),
		read SetChildHeight: (child: GuiObject, height: number) -> (),
	}

-- src/library/elements/tab.luau
export type NavGroup = {
	Button: TextButton,
	Folders: { Folder2 },
}

export type TabButtonInstance = TextButton & {
	read UICorner: UICorner,
	read ImageLabel: ImageLabel,
	read TextLabel: TextLabel,
}

export type TabPageInstance = ScrollingFrame & {
	read UIPadding: UIPadding,
	read Frame: Frame & {
		read UIListLayout: UIListLayout,
	},
}

export type Tab = {
		read Folders: { Folder2? },
		read Button: TabButtonInstance,
		read Left: TabPageInstance,
		read Right: TabPageInstance?,

		read AddNavGroup: (string, { Folder2 }) -> (),
		read SelectGroup: (Folder2) -> (),

		read SetVisible: (boolean) -> (),
		read SetLayout: (desktop: boolean?) -> (),
		read Select: (InputObject?, number?) -> (),
	}

-- src/library/features/console/init.luau
export type Console = {
	read Toggle: (InputObject?, number?) -> (),
	read Log: (...unknown) -> (),
	read Warn: (...unknown) -> (),
	read Error: (...unknown) -> (),
	read Table: (...unknown) -> (),
	read Status: (ignore: boolean?, ...unknown) -> (),
}

-- src/library/features/notification/init.luau
export type NotificationOptions = {
	read Type: string?,
	read Duration: number?,
	read Persistent: boolean?,
	read Actions: {
		read [number]: {
			read Text: string,
			read Callback: () -> (),
		},
	}?,
}

export type Notify = (
	title: string,
	description: string,
	options: NotificationOptions?
) -> () -> ()

-- src/library/features/search/init.luau
export type SearchKind = "Button" | "Switch" | "Dropdown" | "Slider" | "TextBox" | "ColorPicker"

export type SearchItem = {
	read Title: string,
	read Path: string,
	read Kind: SearchKind,
	read ID: string?,
	read SearchText: string,
	read IsAvailable: () -> boolean,
	read NavigateTo: () -> (),
}

export type Search = {
	read TextBox: TextBox,
	read IsOpen: () -> boolean,
	read Close: () -> (),
	read Toggle: (InputObject?, number?) -> (),
	read SetItems: (items: { SearchItem }) -> (),
}

-- src/library/init.luau
export type UIMainFrame = Frame & {
		read Bar: BarInstance,
	}

export type UI = {
		read Screen: ScreenGui,
		read Main: UIMainFrame,
		read TabButtons: ScrollingFrame,
		read Tabs: { Tab? },
		read SetTitle: (string?) -> (),
		read Load: (self: UI, schema: Schema) -> (),
	}

-- src/library/utils.luau
export type PaddingValues = {
	Top: number?,
	Bottom: number?,
	Left: number?,
	Right: number?,
}

-- src/listeners/events/sprouts.luau
export type SproutRarities = "Basic" | "Rare" | "Moon" | "Gummy" | "Epic+"

-- src/listeners/state/alerts.luau
export type AlertsState = {
	CorruptedField: string?,
	GummyBee: number?,
}

-- src/listeners/state/balloons.luau
export type BalloonData = {
	read Body: BasePart,
	Field: string?,
}

export type BalloonsState = {
	Balloon: { [Instance]: BalloonData? },
}

-- src/listeners/state/blooms.luau
export type BloomSpawnData = {
	read ID: number,
	read Pos: Vector3,
}

export type Bloom = {
	read Position: Vector3,
	Field: string?,
}

export type BloomsState = {
	Bloom: { [number]: Bloom? },
}

-- src/listeners/state/clouds.luau
export type CloudData = {
	read Plane: Part,
	Field: string?,
}

export type CloudsState = {
	Cloud: { [Instance]: CloudData? },
}

-- src/listeners/state/duped.luau
export type DupedSpawnData = {
	read ID: number,
	read Pos: Vector3,
	read Icon: string,
	read EndTime: number,
}

export type DupedBucket = {
	[number]: DupedToken?,
}

export type DupedToken = {
	read Bucket: DupedBucket,
	read Position: Vector3,
	read Icon: string,
	read IconId: string?,
	read Start: number,
	read End: number,

	ChargeStart: number?,
	Field: string?,
}

export type DupedState = {
	DupedIdMap: DupedBucket,
	DupedTokens: DupedBucket,
	DupedBear: DupedBucket,
	DupedSmiley: DupedBucket,
}

-- src/listeners/state/flowers.luau
export type FlowerEffectData = {
	Field: string?,
}

export type FlowersState = {
	Leaves: { [BasePart]: FlowerEffectData? },
	Sparkles: { [BasePart]: FlowerEffectData? },
	AntFire: { [Instance]: boolean? },
}

-- src/listeners/state/init.luau
export type ItemsState =
	AlertsState
	& BalloonsState
	& BloomsState
	& CloudsState
	& DupedState
	& FlowersState
	& MarksState
	& MonstersState
	& ParticlesState
	& PassivesState
	& RbcMobsState
	& SproutsState
	& TokensState

-- src/listeners/state/marks.luau
export type MarkSpawnData = {
	read Id: number,
	read Radius: number,
	read Targets: { Player }?,

	read Model: Model & {
		read Base: Part?,
		read Sign: (Part & {
			read FrontDecal: Decal,
		})?,
	},
}

export type MarkCollectData = {
	read Id: number,
}

export type MarkData = {
	read Position: Vector3,
	read Radius: number,
	Field: string?,
}

export type MarksState = {
	Mark: { [number]: MarkData? },
	PreciseMark: { [number]: boolean? },
}

-- src/listeners/state/monsters.luau
export type MonsterEventData = {
	read Action: string,
	read MonsterType: string,
	read Amount: number?,
	read KillTime: number?,
	read Spawner: string?,
}

export type MonsterBucket = {
	[Instance]: boolean?,
}

export type ViciousData = {
	read Instance: Model,
	read Field: string,
	read Gifted: boolean,
	read Lvl: number,
	read Root: BasePart,
}

export type AphidData = {
	read Field: string,
	read Root: BasePart,
}

export type MonstersState = {
	Mondo: Model?,
	Vicious: ViciousData?,

	CocoCrab: Model?,
	KingBeetle: Model?,
	StumpSnail: Model?,
	TunnelBear: Model?,

	KillTime: { [string]: number },
	Mob: MonsterBucket,

	Aphid: { [Instance]: AphidData? },
	StickBug: MonsterBucket,
	Snowbear: MonsterBucket,
	WindyMob: MonsterBucket,
	Commando: MonsterBucket,
}

-- src/listeners/state/particles.luau
export type ShowerEventData = {
	read Target: Player,
	read Pos: Vector3,
}

export type ShowerData = {
	read Start: number,
	read End: number,
	Field: string?,
}

export type PetalEventData = {
	read ZoneName: string,
	read GoalPos: Vector3,
	read Duration: number,
}

export type BubbleEventData = {
	read Action: string,
	read ID: number,
	read Pos: Vector3,
	read Gold: boolean?,
}

export type BubbleData = {
	Field: string?,
	read Position: Vector3,
	read Gold: boolean?,
}

export type CogSawEventData = {
	read Pos1: Vector3,
	read Pos2: Vector3,
	read EndTime: number,
}

export type CogSawData = {
	read Start: Vector3,
	read EndPos: Vector3,
	read End: number,
}

export type CoconutEventData = {
	read Target: Player?,
	read Friendly: boolean?,
	read Radius: number,
	read Pos: Vector3,
	read FallDuration: number,
	read Dur: number,

	read Combo: boolean?,
	read Points: number?,
}

export type CoconutData = {
	read Start: number,
	read End: number,
	Field: string?,
}

export type ComboCoconutData = {
	read End: number,
	read Points: number,
	Field: string?,
}

export type TargetEventData = {
	read Action: string,
	read Player: Player?,
	read Pos: Vector3,
	read ID: number,
	read FEID: number,
	read Mark: boolean?,
}

export type TargetData = {
	read Field: string,
	read Position: Vector3,
	read End: number,
	read Mark: boolean?,
	Touched: boolean?,
}

export type FlameEventData = {
	read A: string,
	read PID: number,
	read P: Vector3,
	read T: number,
	read D: boolean?,
}

export type FlameData = {
	read Position: Vector3,
	Active: boolean,
	Dark: boolean?,
	End: number,
	Field: string?,
}

export type GuidingStarData = {
	Field: string?,
}

export type FuzzbombData = {
	read Plane: BasePart,
	Field: string?,
}

export type ParticlesState = {
	Avoid: AvoidMap,
	Shower: { [Vector3]: ShowerData? },
	Bubble: { [number]: BubbleData? },
	CogSaw: { [CogSawData]: boolean? },
	Flame: { [Vector3]: FlameData? },

	CrabCoconut: { [Vector3]: CoconutData? },
	ComboCoconut: { [Vector3]: ComboCoconutData? },
	Coconut: { [Vector3]: CoconutData? },

	Precise: { [number]: TargetData? },
	PreciseGroup: { [number]: number? },
	PreciseCollected: { [number | Instance | Vector3]: boolean? },

	Guiding: { [Instance]: GuidingStarData? },
	Fuzzbomb: { [Instance]: FuzzbombData? },
}

-- src/listeners/state/passives.luau
export type PassiveData = {
	Action: string,
	Values: { number? },
}

export type PassivesState = {
	XFlame: number?,
	XFlameActive: number?,

	Scorching: number?,
	ScorchingActive: number?,
}

-- src/listeners/state/rbc_mobs.luau
export type Entity = EntityData & {}

export type EntityData = {
	read TypeName: string,
	read ClientParams: {
		read Gold: boolean?,
		read Party: boolean?,
	}?,
}

export type RbcMobsBucket = { [number]: Entity? }

export type RbcMobsState = {
	RbcMobsIdToBucket: { [number]: RbcMobsBucket? },
	GoldCog: RbcMobsBucket,

	Cog: RbcMobsBucket,
	CogTurret: RbcMobsBucket,
	Mech: RbcMobsBucket,
	MegaMech: RbcMobsBucket,

	PartyCog: RbcMobsBucket,
	PartyCogTurret: RbcMobsBucket,
	PartyMech: RbcMobsBucket,
	PartyMegaMech: RbcMobsBucket,
}

-- src/listeners/state/sprouts.luau
export type Sprout = {
	read Rarity: number,
	read RarityName: SproutRarities,

	read Pos: Vector3,
	read Field: string,
}

export type SproutsState = {
	Sprout: { [Instance]: Sprout? },
	SproutCurrentRarity: number?,
	SproutLooting: boolean?,
}

-- src/listeners/state/tokens.luau
export type TokenSpawnData = {
	read ID: number,
	read Pos: Vector3,
	read Dur: number?,
	read Icon: string,
	read Rainbow: boolean?,
}

export type TokenCollectData = {
	read ID: number,
}

export type BuffToken = {
	read Pos: Vector3,
	read Name: string,
}

export type Token = {
	read End: number,
	read Bucket1: TokenBucket,
	read Bucket2: TokenBucket?,
}

export type TokenBucket = { [number]: Vector3? } | { [number]: BuffToken? }

export type FieldBucket = {
	read Token: { [number]: Vector3? },
	read PriorityToken: { [number]: Vector3? },
	read PriorityTokenLoot: { [number]: Vector3? },
	read TreatToken: { [number]: Vector3? },
	read TokenLink: { [number]: Vector3? },

	read BuffToken: { [number]: BuffToken? },
	read Petal: { [Vector3]: number? },
}

export type TokensState = {
	TokensIdMap: { [number]: Token? },
	Field: { [string]: FieldBucket? },
	Rare: { [number]: Vector3? },
}

-- src/movement/pathfinding/init.luau
export type Waypoint = {
	read Position: Vector3,
	read Label: string,
	read Id: number?,
}

export type Path = { Waypoint }

export type Connections = { [number]: { [number]: string? } }

export type Waypoints = { Vector3 }

-- src/movement/pathfinding/mesh.luau
export type AvoidZone = {
	X: number,
	Y: number,
	Z: number,
	RadiusSquared: number,
}

-- src/movement/pathfinding/route_rules.luau
export type Edge = {
	From: number,
	To: number,
	BothWays: boolean?,
}

export type EdgeRules = { [string]: { Edge } }

export type NodeRules = { [string]: { number } }

export type BlockedEdges = { [number]: { [number]: boolean? } }

export type BlockedNodes = { [number]: boolean? }

export type Blocked = {
	Edges: BlockedEdges?,
	Nodes: BlockedNodes?,
}

-- src/remotes/activatables.types.luau
export type ButtonColor = "Red"

export type Activatable<T> = {
	Search: (player: Player) -> T?,
	ButtonText: (player: Player, target: T) -> (string?, ButtonColor?, boolean?),
	ButtonEffect: (player: Player, target: T) -> unknown,
}

export type ButtonFn =
	((kind: "Hives", text: true, player: Player, platform: Instance) -> (string, ButtonColor?, boolean?))
	& ((kind: "Hives", text: false?, player: Player, platform: Instance) -> string?)
	& ((kind: "NPCs", text: true?, player: Player, npc: Instance?) -> string?)
	& ((kind: "NPCs", text: false?, player: Player, npc: Instance?) -> string?)
	& ((kind: "Toys", text: true?, player: Player, toy: Instance) -> (string, ButtonColor?, boolean?, boolean?))
	& ((kind: "Toys", text: false?, player: Player, toy: Instance) -> ())

-- src/remotes/buff_tile.types.luau
export type BuffTile = {
	TimerStart: number,
	TimerDur: number,
	Combo: number,
	Obj: Frame & {
		BG: (Frame & {
			Bar: Frame?,
		})?,
	},
}

-- src/remotes/cache.types.luau
export type CacheNumberMap = { [string]: number? }

export type CacheNumberMaps = { [string]: CacheNumberMap? }

export type HiveBalloonData = {
	Pollen: number,
	LastDecayUpdate: number,
	PollenReached: number,
}

export type AbilityData = {
	StartTime: number,
	UseTime: number,
	OnCooldown: boolean,
	TriggerValues: { number },
}

export type ClientStatCache = {
	Abilities: { [string]: AbilityData? },
	Accessories: { string },
	Collectors: { string },
	Eggs: CacheNumberMap,
	EquippedSprinkler: string,
	Groups: { number },
	HiveBalloon: HiveBalloonData?,
	MonsterTimes: CacheNumberMap,
	PlayerActiveTimes: CacheNumberMap,
	Quests: {
		Active: { { Name: string, StartValues: { number } } },
		Completed: { string },
		PoolTimers: CacheNumberMap,
		PoolLastQuests: { [string]: string? },
	},
	Stickers: {
		BookSize: number,
		Book: { [number]: { number }? },
		Inbox: { [number]: { number }? },

		SpreadID: number,
		SpreadEpoch: number,

		Stack: {
			IDs: { number },
			LastAddTime: number,
			LastActivateTime: number,
		},
	},
	SystemTimes: CacheNumberMap,
	ToyTimes: CacheNumberMap,
	ToyPlaytimes: CacheNumberMap?,
}

-- src/remotes/collectors.types.luau
export type Collector = {
	read Description: string,
	read Cost: number,
	read Restricted: boolean?,
}

export type CollectorName =
	| "Scooper"
	| "Rake"
	| "Clippers"
	| "Magnet"
	| "Vacuum"
	| "Super-Scooper"
	| "Pulsar"
	| "Electro-Magnet"
	| "Scissors"
	| "Honey Dipper"
	| "Scythe"
	| "Bubble Wand"
	| "Sticker-Seeker"
	| "Golden Rake"
	| "Spark Staff"
	| "Porcelain Dipper"
	| "Petal Wand"
	| "Gummyballer"
	| "Dark Scythe"
	| "Tide Popper"
	| "Honey Hammer"
	| "Elite Scythe"
	| "Bow Rake"
	| "Momentum Magnet"
	| "ClassicSword"
	| "ClassicFirebrand"
	| "ClassicIllumina"

export type Collectors = {
	read [string]: Collector,
}

-- src/remotes/events.types.luau
export type ItemData = {
	Name: Material | "Sprinkler Builder" | "Coconut" | "Whirligig" | "Magic Bean",
}

export type EquipData = {
	Type: string,
	Category: "Accessory" | "Collector",
}

export type Events = {
	-- RemoteEvents
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),

	-- RemoteFunctions
	ItemPackageEvent: (action: string, data: EquipData) -> boolean,
}

-- src/remotes/stat_tools.types.luau
export type StatTools = {
	CountBees: (data: ClientStatCache?, filter: unknown?) -> number,
	CheckReqs: (data: ClientStatCache?, requirements: { StatReq }) -> boolean,
	GetTotalPlaytime: (data: ClientStatCache?, include_offline: boolean?) -> number?,
}

-- src/remotes/types/memory_match.luau
export type MemoryMatchPrize = {
	Alert: boolean,
	Amount: number,
	Category: string,
	Logged: boolean,
	Source: string,
	Type: string,
}

export type MemoryMatchPool = {
	Chance: number,
	Image: string,
	Name: string,
	Pairs: number,
	Prize: MemoryMatchPrize,
}

export type MemoryMatchTile = {
	Alive: boolean,
	BGColorClosed: Color3,
	BGColorOpen: Color3,
	Border: Instance,
	Button: Instance,
	Card: Instance,
	Color: Color3,
	Content: Instance,
	FlipHidden: boolean,
	Flipped: boolean,
	FlippedGoal: boolean,
	FlippedPercent: Instance,
	FreezeHoverGrowth: boolean,
	GrowOnHoverListeners: { RBXScriptConnection },
	InputActive: boolean,
	LastFlippedPercent: number,
	Obj: Instance,
	Slot: any, -- recursive table
	StageFlip: Instance,
	StageGrow: Instance,
	StagePop: Instance,
	CountLbl: Instance?,
	FreezeHoverGrow: boolean?,
}

export type MemoryMatchSlot = {
	Alive: boolean,
	BGColorClosed: Color3,
	BGColorOpen: Color3,
	Border: Instance,
	Button: Instance,
	Card: Instance,
	Color: Color3,
	Content: Instance,
	FlipHidden: boolean,
	Flipped: boolean,
	FlippedGoal: boolean,
	FlippedPercent: Instance,
	FreezeHoverGrowth: boolean,
	Grid: any, -- recursive table
	Index: number,
	InputActive: boolean,
	LastFlippedPercent: number,
	Obj: Instance,
	StageFlip: Instance,
	StageGrow: Instance,
	StagePop: Instance,
	Tile: MemoryMatchTile,
	X: number,
	Y: number,
}

export type MemoryMatch = {
	BadgeTiles: {
		{
			Alive: boolean,
			BGColorClosed: Color3,
			BGColorOpen: Color3,
			Backstage: Instance,
			BadgeSet: string,
			BadgeTier: number,
			Border: Instance,
			Button: Instance,
			Card: Instance,
			Color: Color3,
			Connections: { RBXScriptConnection },
			Content: Instance,
			FlipHidden: boolean,
			Flipped: boolean,
			FlippedGoal: boolean,
			FlippedPercent: Instance,
			FreezeHoverGrowth: boolean,
			Image: Instance,
			InputActive: boolean,
			LastFlippedPercent: number,
			Obj: Instance,
			ObjRim: Instance,
			ObjSubject: Instance,
			Overlay: Instance,
			Simple: boolean,
			StageFlip: Instance,
			StageGrow: Instance,
			StagePop: Instance,
			SwayAnimId: number,
		}
	},
	Chances: number,
	Frame: Instance,
	GameType: {
		BaseChances: number,
		BonusChanceBadges: { { number | string } },
		Chances: number,
		Cooldown: number,
		MaxSelections: number,
		Name: string,
		NumCols: number,
		NumRows: number,
		PlayCost: number,
		Pool: { MemoryMatchPool },
		PoolByName: { [string]: MemoryMatchPool },
		UnlockCost: number,
	},
	Grid: {
		Alive: boolean,
		FloatStage: Instance,
		InputActive: boolean,
		NumCols: number,
		NumRows: number,
		Obj: Instance,
		PadX: number,
		PadY: number,
		SlotArray: { MemoryMatchSlot },
		SlotStage: Instance,
		Slots: { { MemoryMatchSlot } },
		StrideX: number,
		StrideY: number,
		TileSize: Vector2,
	},
	MatchedTiles: { [number]: boolean },
	NumCols: number,
	NumRows: number,
	NumTiles: number,
	OnComplete: (...any) -> ...any,
	RevealedAll: boolean,
	RevealedTiles: { [number]: string },
	WaitingForResponse: boolean,
}

-- src/remotes/types/npcs.luau
export type NpcValue<T> = T | ((...any) -> T)

export type NpcStart = {
	Say: { string } | ((...any) -> ...any),
}

export type NpcEvent =
	{
		Type: "Dialogue",
		Ongoing: { Say: { string } },
	}
	| {
		Type: "Options",
		Options: {
			{
				Response: { Say: { string } },
				Text: NpcValue<string>,
				Action: ((...any) -> ...any)?,
				ActionTag: string?,
				Requirements: {
					{
						Type: string,
						Items: { { Amount: number, Category: string, Type: string } }?,
						Length: number?,
						Negate: boolean?,
						Tag: string?,
					}
				}?,
				SafeSelectionText: string?,
			}
		},
		Start: { Say: { string } },
		Unready: { Say: { string } },
		Finish: { Say: { string } }?,
		FinishReqs: { { Flags: { string }, Type: string } }?,
		StartReqs: { { Flags: { string }, Type: string } }?,
	}
	| {
		Type: "Repeat Dialogue",
		Ongoing: {
			Say: { NpcValue<string> } | ((...any) -> ...any),
			Action: ((...any) -> ...any)?,
			ActionTag: string?,
			OnComplete: ((...any) -> ...any)?,
		},
	}
	| {
		Type: "Repeat Quest",
		Cooldown: NpcStart,
		Finish: NpcStart,
		Ongoing: { Say: { string } },
		QuestPool: string,
		Start: NpcStart,
		Unready: { Say: { string } },
	}
	| {
		Type: "Single Quest",
		Finish: { Say: { string } },
		Ongoing: { Say: { string } },
		Quest: string,
		Start: {
			Say: {
				string | {
					Cutscene: ((...any) -> ...any)?,
					DelayPresses: number?,
					EndCutscene: boolean?,
					IfHasQuest: { Quest: string, Say: string }?,
					Otherwise: string?,
					Text: string?,
				}
			},
		},
		GiveOnStart: { { Amount: number, Category: string, Type: string } }?,
	}

export type NpcOverrideEventFinishReq =
	{
		Type: "Have Flags",
		Flags: { string },
	}
	| {
		Type: "System Cooldown",
		Length: number,
		Tag: string,
	}

export type NpcOverrideEventStartReq =
	{
		Type: "Before Deadline",
		Deadline: number,
	}
	| {
		Type: "Claimed Hive",
	}
	| {
		Type: "Completed Quests",
		Quests: { string },
	}
	| {
		Type: "During Robo Bear Challenge",
		Negate: boolean?,
	}
	| {
		Type: "During Robo Bear Challenge Round",
		Negate: boolean,
	}
	| {
		Type: "Equip Accessory",
		Accessory: string,
	}
	| {
		Type: "Have Bees",
		Amount: number,
	}
	| {
		Type: "Have Flags",
		Flags: { string },
		Negate: boolean?,
		Or: {
			Items: { { Amount: number, Category: string, Type: string } },
			Negate: boolean,
			Type: string,
		}?,
	}
	| {
		Type: "Have Items",
		Items: { { Category: string, Type: string, Amount: number? } },
		Or: {
			Items: { { Category: string, Type: string } },
			Type: string,
		}?,
	}
	| {
		Type: "Quest Is In Progress",
		Quest: string,
		Negate: boolean?,
	}
	| {
		Type: "Talked To NPC",
		NPC: string,
	}

export type NpcOverrideEvent =
	{
		Type: "Dialogue",
		FinishReqs: { NpcOverrideEventFinishReq },
		Start: {
			Action: (...any) -> ...any,
			ActionTag: string,
			Requirements: { { Flags: { string }, Type: string, Negate: boolean? } },
			Say: { string } | ((...any) -> ...any),
		},
		StartReqs: { NpcOverrideEventStartReq },
	}
	| {
		Type: "Options",
		Options: {
			{
				Text: NpcValue<string>,
				Action: ((...any) -> ...any)?,
				ActionTag: string?,
				Requirements: {
					{
						Type: string,
						Accessory: string?,
						Flags: { string }?,
						Items: { { Amount: number, Category: string, Type: string } }?,
						Negate: boolean?,
					}
				}?,
				Response: NpcStart?,
			}
		},
		Start: { Say: { string } },
		Finish: { Say: { string } }?,
		FinishReqs: { NpcOverrideEventFinishReq }?,
		StartReqs: { NpcOverrideEventStartReq }?,
		Unready: { Say: { string } }?,
	}
	| {
		Type: "Repeat Dialogue",
		FinishReqs: { NpcOverrideEventFinishReq },
		Start: { Say: { (...any) -> ...any } },
		StartReqs: { NpcOverrideEventStartReq },
	}
	| {
		Type: "Single Quest",
		Finish: {
			Say: {
				string | {
					Text: string,
					Action: ((...any) -> ...any)?,
					Cutscene: ((...any) -> ...any)?,
					DelayPresses: number?,
					EndCutscene: boolean?,
				}
			},
		},
		Quest: string,
		Start: {
			Say: {
				string | {
					Text: string,
					Cutscene: ((...any) -> ...any)?,
					DelayPresses: number?,
					EndCutscene: boolean?,
				}
			},
		},
		StartReqs: { NpcOverrideEventStartReq },
		Ongoing: { Say: { string } }?,
	}

export type Npc = {
	AddEvent: (...any) -> ...any,
	AddOverrideEvent: (...any) -> ...any,
	Events: { NpcEvent },
	Name: string,
	OverrideEvents: { NpcOverrideEvent },
	Alert: Instance?,
	DisplayName: string?,
	Expiration: number?,
	Model: Instance?,
	TalkReqs: {
		{
			Items: { { Amount: number, Category: string, Type: string } },
			Or: {
				Items: { { Amount: number, Category: string, Type: string } },
				Or: {
					Items: { { Amount: number, Category: string, Type: string } },
					Type: string,
				},
				Type: string,
			},
			Type: string,
		}
	}?,
}

export type NpcName =
	| "Ant Challenge Info"
	| "Bee Bear"
	| "Bee Bear 2"
	| "Bee Bear 2025"
	| "Bee Bear 2026"
	| "Bee Bear 3"
	| "Bee Bear 4"
	| "Bee Bear 5"
	| "Bee Bear 6"
	| "Bee Bear 7"
	| "Black Bear"
	| "Brown Bear"
	| "Brown Bear Old"
	| "Bubble Bee Man 6"
	| "Bucko Bee"
	| "Dapper Bear"
	| "Egg Hunt Info"
	| "Gummy Bear"
	| "Gummy Bear 2"
	| "Honey Bee"
	| "Mother Bear"
	| "Onett"
	| "Panda Bear"
	| "Polar Bear"
	| "Riley Bee"
	| "Robo Bear"
	| "Science Bear"
	| "Spirit Bear"
	| "Stick Bug"
	| "Sun Bear"
	| "Sun Bear 2"
	| "Sun Bear 3"
	| "Sun Bear 4"
	| "Sun Bear 5"
	| "Wind Shrine"

export type Npcs = { [NpcName]: Npc }

-- src/remotes/types/quests.luau
export type QuestValue<T> = T | ((...any) -> T)

export type QuestTaskColor = "Blue" | "Red" | "White"

export type QuestTaskNectarType = | "Comforting" | "Invigorating" | "Motivating" | "Refreshing" | "Satisfying"

export type QuestTaskPool = "Brown Bear" | "Polar Bear"

export type QuestTaskRarity = "Epic" | "Legendary" | "Rare"

export type QuestPool =
	| "Black Bear"
	| "Black Bear 2"
	| "Brown Bear"
	| "Brown Bear 2"
	| "Bucko Bee"
	| "Honey Bee"
	| "Polar Bear"
	| "Riley Bee"
	| "Sticker-Seeker"

export type QuestTheme = "EggHunt" | "TheGames" | "Xmas"

export type QuestRequirement =
	{
		Type: "Before Deadline",
		Deadline: number,
		Negate: boolean?,
	}
	| {
		Type: "Completed Quests",
		Quests: { string },
	}
	| {
		Type: "During Robo Bear Challenge Round",
		Negate: boolean,
	}
	| {
		Type: "Have Bees",
		Amount: number,
		BeeColor: string?,
	}
	| {
		Type: "Have Fewer Bees",
		Amount: number,
	}
	| {
		Type: "Have Flags",
		Flags: { string },
	}
	| {
		Type: "Have Items",
		Items: { { Category: string, Type: string, Amount: number? } },
		Or: {
			Items: { { Category: string, Type: string } },
			Type: string,
		}?,
	}
	| {
		Type: "Quest Is In Progress",
		Negate: boolean,
		Quest: string,
	}
	| {
		Type: "Talked To NPC",
		NPC: string,
	}

export type QuestReward =
	{
		Category: "Accessory" | "Ornament",
		Type: string,
	}
	| {
		Category: "Beequip",
		Amount: number,
		Type: string,
		OpenMenu: boolean?,
		Quality: (number | { number })?,
	}
	| {
		Category: "Buff",
		Type: string,
		Amount: number?,
	}
	| {
		Category: "CubBuddy",
		Amount: number,
		Type: string,
	}
	| {
		Category: "Eggs",
		Amount: number,
		Type: string,
		Chance: number?,
		IgnoreCap: boolean?,
	}
	| {
		Category: "Honey",
		Alert: boolean,
		Amount: number,
		Logged: boolean,
		IgnoreCap: boolean?,
	}
	| {
		Category: "Sticker",
		Amount: number,
		Type: string,
		OpenMenu: boolean?,
	}
	| {
		Category: "Ticket",
		Amount: number,
	}

export type QuestTask =
	{
		Type: "Believe In Bubble Bee Man",
		Description: string,
	}
	| {
		Type: "Capture Chicks",
		Amount: number,
		Description: string,
		MonsterType: string,
		Zone: string?,
	}
	| {
		Type: "Catch Falling Beesmas Lights"
			| "Catch Falling Coconuts"
			| "Catch Mythic Meteors"
			| "Complete Robo Party Rank"
			| "Craft Ingredients"
			| "Deal Damage To A Single Puffshroom"
			| "Defeat Snowbear"
			| "Deliver Presents"
			| "Discard Beequips"
			| "Discover Bees"
			| "Equip Beequips"
			| "Feed Treats"
			| "Give Presents"
			| "Have Ornaments"
			| "Match Pairs"
			| "Pop Bubbles"
			| "Purchase Bee Bear's Catalog Items"
			| "Share Jelly Beans"
			| "Spawn Flames",
		Amount: number,
		Description: string,
	}
	| {
		Type: "Collect Flame Heat",
		Amount: number,
		Description: string,
		ProgressDescription: (...any) -> ...any,
	}
	| {
		Type: "Collect Goo",
		Amount: QuestValue<number>,
		Description: QuestValue<string>,
		Color: QuestTaskColor?,
		Zone: string?,
	}
	| {
		Type: "Collect Items",
		Amount: number,
		Description: string,
		Item: string,
		DisplayAsFrom: boolean?,
		Source: (string | { string })?,
		VisibleSource: string?,
	}
	| {
		Type: "Collect Nectar",
		Amount: number,
		Description: string,
		ProgressDescription: (...any) -> ...any,
		NectarType: QuestTaskNectarType?,
	}
	| {
		Type: "Collect Pollen",
		Amount: QuestValue<number>,
		Description: QuestValue<string>,
		Challenge: boolean?,
		Color: QuestTaskColor?,
		Desc: string?,
		Tag: string?,
		Zone: string?,
	}
	| {
		Type: "Collect Tokens",
		Amount: QuestValue<number>,
		Description: QuestValue<string>,
		DisplayAsFrom: (boolean | string)?,
		Tag: string?,
		Tags: { string }?,
	}
	| {
		Type: "Complete Quests",
		Amount: number,
		Description: string,
		Pool: QuestTaskPool,
	}
	| {
		Type: "Complete RBC Quests",
		Amount: number,
		Description: string,
		Tag: string,
	}
	| {
		Type: "Convert Pollen",
		Amount: number,
		AtHive: boolean,
		Description: string,
	}
	| {
		Type: "Defeat Monsters",
		Amount: QuestValue<number>,
		Description: QuestValue<string>,
		MonsterType: string,
		MonsterTypes: { string }?,
	}
	| {
		Type: "Defeat Puffshrooms",
		Amount: number,
		Description: string,
		Level: number?,
		Rarity: QuestTaskRarity?,
		Zone: string?,
	}
	| {
		Type: "Discover Hive Combos",
		Amount: number,
		Description: string,
		Combo: string?,
		ComboName: string?,
	}
	| {
		Type: "Donate To Wind Shrine",
		Amount: number,
		Description: string,
		Item: string,
	}
	| {
		Type: "Earn Badges",
		Amount: number,
		Description: string,
		DescriptionOverride: string?,
		Set: string?,
		Tier: number?,
	}
	| {
		Type: "Get Score",
		Amount: number,
		Challenge: string,
		Description: string,
	}
	| {
		Type: "Have Bees",
		Amount: number,
		Description: string,
		BeeType: string?,
		Level: number?,
	}
	| {
		Type: "Have Flags",
		Description: string,
		Flag: string,
		UnitName: string?,
	}
	| {
		Type: "Have Items",
		Amount: number,
		Description: string,
		Item: string,
		DescriptionOverride: string?,
	}
	| {
		Type: "Have Total",
		Amount: QuestValue<number>,
		Description: QuestValue<string>,
		Tag: string | { string },
		OverrideDesc: string?,
		SubtractTag: { string }?,
		Temporary: boolean?,
		UnitName: string?,
	}
	| {
		Type: "Make Honey",
		Amount: number,
		Description: string,
		Farmed: boolean?,
	}
	| {
		Type: "Obtain To Give",
		Description: QuestValue<string>,
		NPC: string,
		Pack: {
			Category: string,
			Type: string | { string },
			Amoun: number?,
			Amount: (number | { number })?,
			AnyOf: boolean?,
			TypeShift: number?,
		},
		DescriptionOverride: string?,
	}
	| {
		Type: "Use Items",
		Amount: QuestValue<number>,
		Description: QuestValue<string>,
		Item: string,
		DescriptionOverride: string?,
	}
	| {
		Type: "Use Toy",
		Amount: number,
		Description: string,
		Toy: string,
		DescriptionOverride: string?,
	}

export type Quest = {
	Description: string,
	ID: number,
	Name: string,
	Repeatable: boolean,
	Requirements: { QuestRequirement },
	Rewards: { QuestReward } | ((...any) -> { QuestReward }),
	Tasks: { QuestTask } | ((...any) -> { QuestTask }),
	ClientOnStart: ((...any) -> ...any)?,
	DisplayName: QuestValue<string>?,
	Expiration: number?,
	ExtraRewards: { QuestReward }?,
	GiveOnStart: {
		{
			Amount: number,
			Category: string,
			Alert: boolean?,
			IgnoreCap: boolean?,
			Logged: boolean?,
			Type: string?,
			VisibleSource: string?,
		}
	}?,
	Hidden: boolean?,
	NPC: string?,
	OnComplete: ((...any) -> ...any)?,
	OnStart: ((...any) -> ...any)?,
	Pool: QuestPool?,
	ReqBees: number?,
	Theme: QuestTheme?,
	TurnInMessage: string?,
	Xmas: boolean?,
}

export type Quests = { [string]: Quest }

-- src/remotes/types/stat_reqs.luau
export type StatReqName =
	| "Before Deadline"
	| "Boost Market Is Open"
	| "Bought Robux Deal"
	| "Claimed Hive"
	| "Complete RBC Round"
	| "Completed Quests"
	| "Discover Bees"
	| "Discover Gifted Types"
	| "Donate To Wind Shrine"
	| "During Robo Bear Challenge"
	| "During Robo Bear Challenge Round"
	| "Earn Badges"
	| "Earned Diamond Cog Amulet"
	| "Earned Gold Cog Amulet"
	| "Equip Accessory"
	| "Equip Collector"
	| "Give Presents"
	| "Give Presents 2020"
	| "Has Buff"
	| "Has Event Bee"
	| "Have Bees"
	| "Have Challenge Score"
	| "Have Fewer Bees"
	| "Have Flags"
	| "Have Gifted Types"
	| "Have Items"
	| "Have Ornaments"
	| "Have Pollen"
	| "Impossible"
	| "Join Group"
	| "Quest Is In Progress"
	| "Spawner Cooldown"
	| "System Cooldown"
	| "Talked To NPC"
	| "Use Toy"

export type StatReq = {
	Check: (...any) -> ...any,
	Description: (...any) -> ...any,
	Name: StatReqName,
	ProgressDescription: ((...any) -> ...any)?,
	UnitName: ((...any) -> ...any)?,
}

export type StatReqs = { [StatReqName]: StatReq }

-- src/remotes/types/stickers.luau
export type StickerStackBuffOp = "Add" | "Mul"

export type StickerStackBuff =
	{
		Type: "AbilityTokenLifespan"
			| "BeeAbilityRate"
			| "BeeMovespeedMultiplier"
			| "CollectorSpeed"
			| "ContainerSpace"
			| "ConversionAtHive"
			| "CriticalPower"
			| "DodgeChance"
			| "HoneyAtHive"
			| "HoneyFromTokens"
			| "HoneyPerGoo"
			| "PollenPreserved"
			| "PollenValue"
			| "SuperCritPower"
			| "TicketChance",
		Op: StickerStackBuffOp,
		Value: number,
	}
	| {
		Type: "BaseConversionRate",
		Op: StickerStackBuffOp,
		Transient: boolean,
		Value: number,
	}
	| {
		Type: "BaseProductionRate",
		Op: StickerStackBuffOp,
		Value: number,
		Params: { Color: string?, Tag: string? }?,
	}
	| {
		Type: "BeeAttack",
		Op: StickerStackBuffOp,
		Params: { Color: string?, Rarity: string? },
		Value: number,
	}
	| {
		Type: "BeeAttackMultiplier",
		Op: StickerStackBuffOp,
		Value: number,
		Params: { Tag: string }?,
	}
	| {
		Type: "ContainerSpaceMultiplier",
		Op: StickerStackBuffOp,
		Value: number,
		Params: { Color: string?, Zone: string? }?,
	}
	| {
		Type: "PollenBonus",
		Op: StickerStackBuffOp,
		Value: number,
		Params: { Color: string?, Tag: string?, Zone: string? }?,
	}
	| {
		Type: "PollenConversion",
		Op: StickerStackBuffOp,
		Params: { Tag: string },
		Value: number,
	}

export type StickerStackReward =
	{
		Type: "AntPass"
			| "Basic"
			| "Bitterberry"
			| "BlackBalloon"
			| "BlueExtract"
			| "Box-O-Frogs"
			| "CausticWax"
			| "CloudVial"
			| "Coconut"
			| "ComfortingVial"
			| "Enzymes"
			| "FieldDice"
			| "Glitter"
			| "Glue"
			| "Gumdrops"
			| "HardWax"
			| "Honeysuckle"
			| "InvigoratingVial"
			| "LoadedDice"
			| "MagicBean"
			| "Micro-Converter"
			| "MoonCharm"
			| "MotivatingVial"
			| "Neonberry"
			| "Oil"
			| "PaperPlanter"
			| "Pineapple"
			| "PurplePotion"
			| "RedExtract"
			| "RefreshingVial"
			| "RoboPass"
			| "RoyalJelly"
			| "SatisfyingVial"
			| "SmoothDice"
			| "SoftWax"
			| "Stinger"
			| "Strawberry"
			| "SunflowerSeed"
			| "SwirledWax"
			| "Ticket"
			| "TicketPlanter"
			| "Treat"
			| "Whirligig",
		Amount: number,
		Category: string,
	}
	| {
		Type: "JellyBeans",
		Amount: number,
		Category: string,
		IgnoreCap: boolean?,
	}
	| {
		Type: "NectarShowerVial",
		Amount: number,
		Category: string,
		IgnoreCap: boolean,
	}

export type Sticker =
	{
		CosmeticType: "Cub Skin",
		CubSkinType: string,
		DescSources: { string },
		Description: string,
		ID: number,
		Image: string,
		Limited: boolean,
		Name: string,
		SortID: number,
		StackBuffDesc: string,
		StackBuffs: { StickerStackBuff },
		StackReward: StickerStackReward,
		System: boolean,
	}
	| {
		CosmeticType: "Hive Skin",
		HiveSkinType: string,
		ID: number,
		Image: string,
		Name: string,
		SortID: number,
		StackBuffDesc: string,
		StackBuffs: { StickerStackBuff },
		StackReward: StickerStackReward,
		Beesmas: boolean?,
		DescSources: { string }?,
		Description: string?,
		Limited: boolean?,
		System: boolean?,
	}
	| {
		CosmeticType: "Sticker",
		Description: string,
		ID: number,
		Image: string,
		Name: string,
		SortID: number,
		Beesmas: boolean?,
		DescSources: { string }?,
		HiddenFromIndex: boolean?,
		Limited: boolean?,
		PlayerSpread: { number }?,
		StackBuffDesc: string?,
		StackBuffs: { StickerStackBuff }?,
		StackReward: StickerStackReward?,
		System: boolean?,
		Test: boolean?,
		TradeLimit: number?,
	}
	| {
		CosmeticType: "Voucher",
		DescSources: { string },
		Description: string,
		ID: number,
		Image: string,
		Name: string,
		RedeemEffect: (...any) -> ...any,
		RedeemPromptMessage: string,
		RedeemReqs: {
			{
				Type: string,
				BeeType: string?,
				Flags: { string }?,
				Items: { { Category: string, Type: string, Amount: number? } }?,
				Length: number?,
				Negate: boolean?,
				Tag: string?,
			}
		},
		SortID: number,
		StackBuffDesc: string,
		StackBuffs: { StickerStackBuff },
		StackReward: StickerStackReward,
		Voucher: boolean,
		MultiRedeem: boolean?,
		RedeemCooldown: number?,
	}

export type StickerName =
	| "4-Pronged Vector Bee"
	| "AFK"
	| "Abstract Color Painting"
	| "Alert Icon"
	| "Ant Field Stamp"
	| "Aquarius Star Sign"
	| "Aries Star Sign"
	| "Atom Symbol"
	| "Auryn"
	| "BBM From Below"
	| "Bamboo Field Stamp"
	| "Banana Painting"
	| "Barcode"
	| "Baseball Swing"
	| "Basic Black Hive Skin"
	| "Basic Blue Hive Skin"
	| "Basic Green Hive Skin"
	| "Basic Hive Skin"
	| "Basic Pink Hive Skin"
	| "Basic Red Hive Skin"
	| "Basic White Hive Skin"
	| "Bear Bee Offer"
	| "Bear Bee Voucher"
	| "Bee Cub Skin"
	| "Black Crowned Hive Skin"
	| "Black Cub Skin"
	| "Black Diamond"
	| "Black Star"
	| "Black Truffle Mushroom"
	| "Blob Bumble Bee"
	| "Blowing Leaf"
	| "Blue And Green Marble"
	| "Blue Beesmas Light"
	| "Blue Flower Field Stamp"
	| "Blue Square"
	| "Blue Triangle Critter"
	| "Bomber Bee Bear"
	| "Brown Cub Skin"
	| "Bubble Wand"
	| "Built Ship"
	| "Cactus Field Stamp"
	| "Cancer Star Sign"
	| "Capricorn Star Sign"
	| "Chanterelle Mushroom"
	| "Chef Hat Polar Bear"
	| "Classic Killroy"
	| "Clippers"
	| "Clover Field Stamp"
	| "Coconut Field Stamp"
	| "Coiled Snake"
	| "Colorful Buttons"
	| "Comforting Nectar Icon"
	| "Cool Backpack"
	| "Cop And Robber"
	| "Cordate Leaf"
	| "Critter In A Stocking"
	| "Cub Buddy Voucher"
	| "Cunate Leaf"
	| "Cyan Decorative Border"
	| "Cyan Hilted Sword"
	| "Cyan Star"
	| "Dandelion Field Stamp"
	| "Dapper From Above"
	| "Dark Flame"
	| "Dark Scythe"
	| "Desperate Booth"
	| "Diamond Cluster"
	| "Diamond Diamond Bee"
	| "Diamond Trim"
	| "Doodle Cub Skin"
	| "Doodle S"
	| "Drooping Stubborn Bee"
	| "Eighth Note"
	| "Electro-Magnet"
	| "Elliptic Leaf"
	| "Eviction"
	| "Evil Pig"
	| "Festive Pea"
	| "Festive Pufferfish"
	| "Fly Agaric Mushroom"
	| "Flying Bee Bear"
	| "Flying Brave Bee"
	| "Flying Festive Bee"
	| "Flying Magenta Critter"
	| "Flying Ninja Bee"
	| "Flying Photon Bee"
	| "Flying Rad Bee"
	| "Fork And Knife"
	| "Forward Facing Aphid"
	| "Forward Facing Spider"
	| "Fuzz Bomb"
	| "Gamer Chat Icon"
	| "Gemini Star Sign"
	| "Gingerbread Cub Skin"
	| "Giraffe"
	| "Gloomy Cub Skin"
	| "Glowering Gummy Bear"
	| "Glowing Smile"
	| "Golden Rake"
	| "Green Beesmas Light"
	| "Green Check Mark"
	| "Green Circle"
	| "Green Plus Sign"
	| "Green SELL"
	| "Grey Diamond Logo"
	| "Grey Raining Cloud"
	| "Grey Shape Companion"
	| "Gummyballer"
	| "Happy Fish"
	| "Hastate Leaf"
	| "Hex Trim Hive Skin"
	| "Honey Bee Bear"
	| "Honey Dipper"
	| "Hourglass"
	| "Hub Field Stamp"
	| "Icy Crowned Hive Skin"
	| "Interrobang Block"
	| "Invigorating Nectar Icon"
	| "Ionic Column Base"
	| "Ionic Column Middle"
	| "Ionic Column Top"
	| "Jack-O-Lantern"
	| "Killroy With Hair"
	| "Lanceolate Leaf"
	| "Launching Rocket"
	| "Left Facing Ant"
	| "Left Gold Swirl Fleuron"
	| "Left Mythic Gem Fleuron"
	| "Left Shining Diamond Fleuron"
	| "Leo Star Sign"
	| "Libra Star Sign"
	| "Lightning"
	| "Little Scorpion"
	| "Lyrate Leaf"
	| "Magnet"
	| "Menacing Mantis"
	| "Moai"
	| "Morel Mushroom"
	| "Motivating Nectar Icon"
	| "Mountain Top Field Stamp"
	| "Mushroom Field Stamp"
	| "Mythic M"
	| "Nessie"
	| "Noob Cub Skin"
	| "Oblique Leaf"
	| "Offline Voucher"
	| "Oiler Mushroom"
	| "Orange Green Tri Deco"
	| "Orange Leg Critter"
	| "Orange Step Array"
	| "Orange Swirled Marble"
	| "Orphan Dog"
	| "Pale Heart"
	| "Palm Tree"
	| "Panicked Science Bear"
	| "Party Robo Bear"
	| "Peace Sign Hand"
	| "Pearl Girl"
	| "Pepper Patch Stamp"
	| "Peppermint Robo Cub Skin"
	| "Petal Cub Skin"
	| "Petal Wand"
	| "Pine Tree Forest Stamp"
	| "Pineapple Patch Stamp"
	| "Pink Chair"
	| "Pink Cupcake"
	| "Pisces Star Sign"
	| "Pizza Delivery Man"
	| "Play Button"
	| "Porcelain Dipper"
	| "Porcini Mushroom"
	| "Precise Eye"
	| "Prehistoric Boar"
	| "Prehistoric Hand"
	| "Prism Painting"
	| "Prismatic Mushroom"
	| "Pulsar"
	| "Pumpkin Patch Stamp"
	| "Purple 4-Point Flower"
	| "Purple Fleuron"
	| "Purple Pointed Critter"
	| "Pyramid"
	| "Rake"
	| "Red Beesmas Light"
	| "Red Doodle Person"
	| "Red Palm Hand"
	| "Red Wailing Cry"
	| "Red X"
	| "Refreshing Nectar Icon"
	| "Reniform Leaf"
	| "Rhomboid Leaf"
	| "Rhubarb"
	| "Right Facing Stump Snail"
	| "Right Gold Swirl Fleuron"
	| "Right Mythic Gem Fleuron"
	| "Right Shining Diamond Fleuron"
	| "Robo Cub Skin"
	| "Robot Head"
	| "Rose Field Stamp"
	| "Round Basic Bee"
	| "Round Green Critter"
	| "Round Rascal Bee"
	| "Royal Bear"
	| "Royal Symbol"
	| "Rubber Duck"
	| "Sagittarius Star Sign"
	| "Satisfying Nectar Icon"
	| "Saturn"
	| "Scissors"
	| "Scooper"
	| "Scorpio Star Sign"
	| "Scythe"
	| "Seeker"
	| "Shiitake Mushroom"
	| "Shining Halo"
	| "Shining Star"
	| "Shocked Hive Slot"
	| "Shrugging Heart"
	| "Shy Brown Bear"
	| "Sideways Spirit Bear"
	| "Silly Tongue"
	| "Simple Cloud"
	| "Simple Mountain"
	| "Simple Skyscraper"
	| "Simple Sun"
	| "Sitting Green Shirt Bear"
	| "Sitting Mother Bear"
	| "Small Blue Chick"
	| "Small Dandelion"
	| "Small Flame"
	| "Small Pink Tulip"
	| "Small Shield"
	| "Small Tickseed"
	| "Small White Daisy"
	| "Snow Cub Skin"
	| "Spark Staff"
	| "Spatulate Leaf"
	| "Spider Field Stamp"
	| "Spore Covered Puffshroom"
	| "Sprout"
	| "Squashed Head Bear"
	| "Standing Bean Bug"
	| "Standing Beekeeper"
	| "Standing Caterpillar"
	| "Star Cub Skin"
	| "Stick Cub Skin"
	| "Stranded Sun Bear"
	| "Strawberry Field Stamp"
	| "Stretched Head Bear"
	| "Stump Field Stamp"
	| "Sunflower Field Stamp"
	| "Super-Scooper"
	| "TNT"
	| "Tabby From Behind"
	| "Tabby Scratch"
	| "Tadpole"
	| "Taunting Doodle Person"
	| "Taurus Star Sign"
	| "Test Atomic Treat"
	| "Test Crimson"
	| "Test Sticker"
	| "Theatrical Intruder"
	| "Thumbs Up Hand"
	| "Ticket Voucher"
	| "Tide Popper"
	| "Tiny House"
	| "Tornado"
	| "Tough Potato"
	| "Traffic Light"
	| "Triple Exclamation"
	| "Uplooking Bear"
	| "Vacuum"
	| "Virgo Star Sign"
	| "Walking Stick Nymph"
	| "Wall Crack"
	| "Waving Townsperson"
	| "Wavy Cyan Hive Skin"
	| "Wavy Doodle Hive Skin"
	| "Wavy Festive Hive Skin"
	| "Wavy Purple Hive Skin"
	| "Wavy Yellow Hive Skin"
	| "Waxing Crescent Moon"
	| "White Button Mushroom"
	| "White Flag"
	| "Window"
	| "Wishbone"
	| "Wobbly Looker Bee"
	| "Yellow Beesmas Light"
	| "Yellow Coffee Mug"
	| "Yellow Hi"
	| "Yellow Left Arrow"
	| "Yellow Right Arrow"
	| "Yellow Sticky Hand"
	| "Yellow Swirled Marble"
	| "Yellow Umbrella"
	| "Yellow Walking Wiggly Person"
	| "Young Elf"
	| "x2 Bee Gather Voucher"
	| "x2 Convert Speed Voucher"

export type Stickers = { [StickerName]: Sticker }

-- src/services.luau
export type ClientPlayer = Player & {
	read SpawnPos: CFrameValue,
	read Honeycomb: ObjectValue & {
		read Value: typeof(workspace.Honeycombs.Hive1)?,
	},
	read CoreStats: Folder & {
		read Capacity: NumberValue,
		read Honey: NumberValue,
		read Pollen: NumberValue,
	},
}

-- src/state.luau
export type _G = {
	read atlas: ScreenGui?,
	read folder: Folder?,

	read loading: boolean?,
	read dev: boolean?,

	read hive: number?,
	read disable_hive: boolean?,
}

export type RootPart = BasePart & {
	read RootAttachment: Attachment,
}

export type SelectedProfile = {
	UserId: string?,
	Username: string,
	Autoload: string,
}

export type AvoidMap = {
	[Vector3 | BasePart]: number?,
}

export type TaskSkipCondition =
	"ComboField"
	| "Loot"
	| "NoWait"
	| "IgnoreConvert"
	| "IgnoreSprinklers"
	| "IgnoreField"
	| "IgnoreFlower"
	| "IgnorePrio"
	| "IgnoreMask"
	| "IgnoreMats"
	| "IgnoreAvoidMobs"
	| "IgnoreStatus"
	| "NoInterrupt"
	| "Passive"
	| "Avoid"
	| "Origin"
	| "Range"

export type TaskCancelKey = "Cancelled" | "Cancelled2"

export type Context = {
	[TaskSkipCondition | TaskCancelKey]: boolean?,
	Priority: number?,

	IgnoreHeight: boolean?,
	OneSprinkler: boolean?,
	XFlame: boolean?,
	Range: number?,
	Origin: Vector3?,
	Loot2: boolean?,
	Avoid: AvoidMap?,

	Precise: {
		ID: number,
		Action: string,
		Pos: Vector3,
	}?,

	X: number?,
	Y: number?,
	Z: number?,
	OriginX: number?,
	OriginZ: number?,

	RangeSquared: number?,
	DistSquared: number?,

	CheckOverlap: boolean?,
	Pos: Vector3?,

	Bucket: TokenBucket?,
	ID: number?,
}

export type State = {
	read Context: Context,
	Active: boolean,
	Bees: number,

	Character: Model,
	Humanoid: Humanoid,
	Root: RootPart,

	ActiveConfig: string,
	SelectedConfig: string,
	SelectedProfile: SelectedProfile,

	Desktop: boolean?,
	SelectedTab: { Name: string, Index: number }?,

	Task1: Task?,
	Task2: Task?,
	Status: string?,

	Field: BasePart?,
	FieldPosition: Vector3?,
	FieldName: string?,
	FieldSize: Vector3?,

	FarmingField: BasePart?,
	FarmingFieldName: string?,
	SprinklersField: string?,

	StopDig: boolean?,
	Gyro: BodyGyro?,

	Console: Console?,
	Notify: Notify?,
}

-- src/ui_schema/builder.types.luau
export type Schema = { read SchemaTab? }

export type ShowIf = {
	read Id: string | boolean,
	read Value: (string | boolean)?,
}

export type SchemaItem =
	SchemaSpace
	| SchemaLabel
	| SchemaButton
	| SchemaSwitch
	| SchemaDropdown
	| SchemaSlider
	| SchemaTextBox
	| SchemaColorPicker

export type SchemaTab = {
	read Kind: "tab",
	read Title: string,
	read Icon: string,
	read Children: { read (SchemaFolder | SchemaNavBar)? },
}

export type SchemaNavBar = {
	read Kind: "navbar",
	read Title: string,
	read Children: { read SchemaFolder? },
}

export type FolderOptions = {
	read Right: boolean?,
	read Enabled: boolean?,
	read Enabled_D: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaFolder = {
	read Kind: "folder",
	read Title: string,
	read Children: { read SchemaItem? }?,
	read Options: FolderOptions?,
}

export type SchemaSpace = {
	read Kind: "space",
	read Height: number?,
}

export type LabelOptions = {
	read Indent: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaLabel = {
	read Kind: "label",
	read Text: string,
	read ID: string?,
	read Options: LabelOptions?,
}

export type Confirm = string | (() -> string)

export type ButtonOptions = {
	read Confirm: Confirm?,
	read ShowIf: ShowIf?,
}

export type SchemaButton = {
	read Kind: "button",
	read Title: string,
	read ID: string?,
	read Options: ButtonOptions?,
}

export type SwitchOptions = {
	read Confirm: Confirm?,
	read ConfirmOn: ("Enable" | "Disable" | "Both")?,
	read Tooltip: string?,
	read Settings: string?,
	read Indent: boolean?,
	read Cannon: boolean?,
	read Bee: boolean?,
	read Group: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaSwitch = {
	read Kind: "switch",
	read Title: string,
	read ID: string,
	read Default: boolean?,
	read Options: SwitchOptions?,
}

export type DropdownValues = { read string } | { read [string]: unknown }

export type DropdownOptions = {
	read Multiple: boolean?,
	read Blacklist: boolean?,
	read Clear: boolean?,
	read Start: string?,
	read Width: number?,
	read Full: boolean?,
	read Field: boolean?,
	read Planter: boolean?,
	read Drives: boolean?,
	read Indent: boolean?,
	read ShowIf: ShowIf?,
	read Values: (() -> DropdownValues)?,
}

export type SchemaDropdown = {
	read Kind: "dropdown",
	read Title: string,
	read ID: string,
	read Values: DropdownValues?,
	read Default: (string | { [string]: boolean? })?,
	read Options: DropdownOptions?,
}

export type SliderOptions = {
	read NoTextBox: boolean?,
	read Scale: boolean?,
	read Step: number?,
	read Indent: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaSlider = {
	read Kind: "slider",
	read Title: string,
	read ID: string,
	read Min: number,
	read Max: number,
	read Default: number?,
	read Options: SliderOptions?,
}

export type TextBoxOptions = {
	read Number: boolean?,
	read Clear: boolean?,
	read Width: number?,
	read Indent: boolean?,
	read ShowIf: ShowIf?,
}

export type SchemaTextBox = {
	read Kind: "textbox",
	read Title: string,
	read ID: string,
	read Default: (string | number)?,
	read Options: TextBoxOptions?,
}

export type ColorPickerOptions = {
	read ShowIf: ShowIf?,
}

export type SchemaColorPicker = {
	read Kind: "colorpicker",
	read Title: string,
	read ID: string,
	read Default: string?,
	read Options: ColorPickerOptions?,
}

return true