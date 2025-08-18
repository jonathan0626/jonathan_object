Config = {}

Config.propdistance = 300.0   -- 物件生成距離
Config.textdistance = 3.0    -- 文字顯示距離
Config.clearprop_radius = 300.0


-- clearprops

Config.Props = {
    --Example
    -- { model = 'prop_crashed_heli', coords = vector4(1402.9478759765625, 8025.755859375, 8.19253730773925,0)},
    --燈
    { model = 'prop_worklight_01a', coords = vector4(2358.265625, 3117.2409667969, 47.208713531494, -50),
    title = '醫務部',
    description = '死亡後會復活在醫務部',
    textsize = 14
    },
    { model = 'prop_worklight_01a', coords = vector4(2353.267578125, 3144.2521972656, 47.208709716797, -50)},
    { model = 'prop_worklight_01a', coords = vector4(2356.1931152344, 3142.5134277344, 47.208736419678, 0)},
    { model = 'prop_worklight_01a', coords = vector4(2360.1362304688, 3125.3549804688, 47.208724975586, 230)},

    --防禦
    { model = 'p_rcss_s', coords = vector4(2455.8771972656, 3123.03125, 47.71492767334, 90)},
    { model = 'p_rcss_s', coords = vector4(2456.9606933594, 3099.8278808594, 47.042518615723, 90.74661254883)},
    { model = 'p_rcss_s', coords = vector4(2387.0395507812, 3152.8562011719, 46.242420196533, 154.82066345215)},
    { model = 'prop_barier_conc_02b', coords = vector4(2366.7607421875, 3145.0812988281, 47.208927154541, 65.412040710449)},
    { model = 'prop_gar_door_04', coords = vector4(2339.7145996094, 3136.41015625, 47.208724975586, 83.644920349121)},
    { model = 'prop_container_old1', coords = vector4(2384.0713378906, 3157.5339355469, 47.677940368652, 246.31158447266)},
    { model = 'prop_container_old1', coords = vector4(2394.1452636719, 3157.6604003906, 46.069145202637, 63.446826934814)},
    { model = 'prop_container_old1', coords = vector4(2372.984375, 3107.6069335938, 47.027450561523, 56.726028442383)},
    { model = 'prop_container_old1', coords = vector4(2383.3576660156, 3071.9838867188, 47.179725646973, 241.66925048828)},
    { model = 'prop_container_old1', coords = vector4(2375.3571777344, 3077.6105957031, 47.173282623291, 27.514394760132)},
    { model = 'prop_container_old1', coords = vector4(2378.03681152344, 3071.19790039062, 47.153026580811, 65.47630310059)},

    --餐廳
    { model = 'prop_bar_fridge_02', coords = vector4(2377.0336914062, 3079.2619628906, 47.180606842041, 120)},
    { model = 'prop_bar_fridge_02', coords = vector4(2377.0336914062, 3079.2619628906, 51.180606842041, 120)},
    { model = 'prop_bar_fridge_02', coords = vector4(2377.0336914062, 3079.2619628906, 55.180606842041, 120)},
    { model = 'prop_watercooler_dark', coords = vector4(2378.4111328125, 3076.4177246094, 47.191284179688, 120)},
    { model = 'prop_bar_ice_01', coords = vector4(2376.3725585938, 3081.1203613281, 47.153125762939, 108.17905426025)},
    { model = 'prop_food_bin_02', coords = vector4(2378.7783203125, 3073.1608886719, 47.154022216797, 155)},
    { model = 'prop_food_bin_02', coords = vector4(2377.9606933594, 3073.7097167969, 47.154487609863, 155)},
    { model = 'v_ilev_mm_fridgeint', coords = vector4(2382.5932617188, 3074.7734375, 47.157608032227, 145)},
    { model = 'v_ret_ml_liqshelfc', coords = vector4(2386.3676757812, 3072.9536132812, 47.17276763916, 155)},
    { model = 'v_ret_247shelves03', coords = vector4(2392.9526367188, 3075.9665527344, 47.17321395874, 270)},
    { model = 'v_ret_fh_shelf_04', coords = vector4(2392.8776855469, 3078.9487304688, 47.173217773438, 270)},
    { model = 'v_ret_fh_kitchtable', coords = vector4(2387.9724121094, 3077.5434570312, 47.1530418396, 236.82202148438)},
    { model = 'prop_picnictable_01', coords = vector4(2382.8718261719, 3078.7868652344, 47.180233001709, 100)},
    { model = 'prop_streetlight_08', coords = vector4(2387.9831542969, 3075.1110839844, 47.153156280518, 212.38932800293)},
    { model = 'prop_streetlight_08', coords = vector4(2390.6687011719, 3081.0708007812, 47.153045654297, 222.52117919922),
    title = '餐廳',
    description = '可以使用旁邊的合成台合成各種食物。',
    textsize = 14    },
    { model = 'prop_streetlight_08', coords = vector4(2379.1506347656, 3082.5883789062, 47.157344818115, 261.54193115234)},
    { model = 'prop_streetlight_08', coords = vector4(2388.2331542969, 3097.2336425781, 47.150466918945, 319.03674316406)},
    { model = 'prop_streetlight_08', coords = vector4(2379.248046875, 3118.2770996094, 47.057357788086, 340.76803588867)},
    { model = 'prop_streetlight_08', coords = vector4(2372.4921875, 3122.8493652344, 47.132099151611, 308.57479858398)},
    { model = 'prop_streetlight_08', coords = vector4(2415.4125976562, 3106.4450683594, 47.152816772461, 263.12509155273)},
    { model = 'prop_streetlight_08', coords = vector4(2428.4462890625, 3109.0717773438, 47.15299987793, 272.57366943359)},
    { model = 'prop_streetlight_08', coords = vector4(2402.8464355469, 3115.5197753906, 47.198467254639, 359.16046142578)},

    --柵欄
    { model = 'prop_fnclink_10b', coords = vector4(825, -2957.60578613281, 4.9036736488342, 90)},
    { model = 'prop_fnclink_10d', coords = vector4(822.42175292969, -2957.6271972656, 5.0206599235535, 360)},
    { model = 'prop_fnclink_10d', coords = vector4(822.37573242188, -2950.7409667969, 5.0206594467163, 90)},
    { model = 'prop_fnclink_10d', coords = vector4(822.26196289062, -2947.6669921875, 5.020655632019, 90)},
    { model = 'prop_fnclink_10d', coords = vector4(824.94671630859, -2944.4858398438, 4.9067096710205, 180)},
    { model = 'prop_air_cargo_04b', coords = vector4(790.05389404297, -2971.341796875, 5.0309634208679, 180)},
    { model = 'prop_air_cargo_04b', coords = vector4(790.05389404297, -2971.341796875, 12, 180)},
    { model = 'prop_air_cargo_04b', coords = vector4(790.05389404297, -2971.341796875, 18, 180)},

    -- 新手島嶼石頭
    { model = 'prop_rock_2_c', coords = vector4(-3921.7683105469, -3863.564453125, 56.056118011475, 69.285957336426)},
    { model = 'prop_rock_2_c', coords = vector4(-3936.5263671875, -3885.08203125, 56.506488800049, 186.89576721191)},
    { model = 'prop_rock_2_c', coords = vector4(-3974.4953613281, -3966.056640625, 41.857501983643, 165.01264953613)},
    { model = 'prop_rock_2_c', coords = vector4(-3997.5422363281, -4137.2700195312, 44.113693237305, 303.93301391602)},
    { model = 'prop_rock_2_c', coords = vector4(-3806.16796875, -4278.6708984375, 44.696537017822, 212.30464172363)},
    { model = 'prop_rock_2_c', coords = vector4(-3730.6003417969, -4268.7705078125, 43.452239990234, 224.01322937012)},
    { model = 'prop_rock_2_c', coords = vector4(-3696.2531738281, -4267.796875, 45.8056640625, 234.11079406738)},
    { model = 'prop_rock_2_c', coords = vector4(-3670.2980957031, -4279.607421875, 48.708946228027, 133.45069885254)},
    { model = 'prop_rock_2_c', coords = vector4(-3651.2028808594, -4246.1723632812, 44.216430664062, 331.4013671875)},
    { model = 'prop_rock_2_c', coords = vector4(-3631.5534667969, -4207.9946289062, 40.617073059082, 313.99508666992)},
    { model = 'prop_rock_2_c', coords = vector4(-3614.3527832031, -4174.4150390625, 39.383934020996, 310.76354980469)},
    { model = 'prop_rock_2_c', coords = vector4(-3592.0341796875, -4145.1108398438, 41.033500671387, 328.51678466797)},
    { model = 'prop_rock_2_c', coords = vector4(-3555.0358886719, -4141.7104492188, 42.952388763428, 266.03063964844)},
    { model = 'prop_rock_2_c', coords = vector4(-3473.4245605469, -4072.0300292969, 25.024831771851, 301.58880615234)},
    { model = 'prop_rock_2_c', coords = vector4(-3504.6127929688, -3989.9829101562, 30.778732299805, 328.01611328125)},
    { model = 'prop_rock_2_c', coords = vector4(-3587.3322753906, -3907.69921875, 54.275562286377, 21.897344589233)},
    { model = 'prop_rock_2_c', coords = vector4(-3597.6730957031, -3859.1142578125, 57.357440948486, 354.69140625)},
    { model = 'prop_rock_2_c', coords = vector4(-3695.3298339844, -3828.3566894531, 33.107883453369, 80.322692871094)},
    { model = 'prop_rock_2_c', coords = vector4(-3752.24609375, -3809.9587402344, 40.947242736816, 22.85426902771)},
    { model = 'prop_rock_2_c', coords = vector4(-3821.9428710938, -3832.2277832031, 34.11693572998, 91.702964782715)},
    { model = 'prop_rock_2_c', coords = vector4(-3854.93359375, -3834.6765136719, 37.055240631104, 95.525169372559)},
    { model = 'prop_rock_2_c', coords = vector4(-3922.2116699219, -3827.9575195312, 56.728733062744, 30.382312774658)},
    { model = 'prop_rock_2_c', coords = vector4(-4001.9033203125, -4081.8996582031, 36.480400085449, 77.817100524902)},
    { model = 'prop_rock_2_c', coords = vector4(-3886.7141113281, -4244.03515625, 42.959041595459, 54.607498168945)},
    { model = 'prop_rock_2_c', coords = vector4(-3860.736328125, -4298.2216796875, 49.693195343018, 192.78758239746)},

    -- 新手島嶼裝飾
    { model = 'prop_fruitstand_b', coords = vector4(-3567.91015625, -3993.8000488281, 56.519840240479, 270),
        title = '商會',
        description = '可以購買日常用品，\n也可以販售採集獲得的材料。',
        textsize = 14
    },

    { model = 'prop_streetlight_08', coords = vector4(2412.6831054688, 3041.1845703125, 47.152347564697, 346.60427856445),
    title = '商會',
    description = '可以購買日常用品，\n也可以販售採集獲得的材料。',
    textsize = 14
    },

    { model = 'sum_prop_ac_drinkglobe_01a', coords = vector4(-3567.0249023438, -3999.00390625, 56.519813537598, 270)},
    { model = 'sum_prop_ac_sarcophagus_01a', coords = vector4(-3566.8688964844, -3987.8894042969, 56.519824981689, 270)},
    { model = 'sum_prop_ac_tigerrug_01a', coords = vector4(-3565.7873535156, -4002.8173828125, 56.519866943359, 270)},
    { model = 'gtarus_2024_bearstatue', coords = vector4(-3569.9645996094, -4002.462890625, 56.519813537598, 270),
    title = '奇珍異獸',
    description = '流浪者協會捕獵到的動物都會做成標本展示。',
    textsize = 14
    },

    { model = 'prop_display_unit_02', coords = vector4(-3578.7956542969, -3986.6740722656, 56.519824981689, 360)},
    { model = 'prop_display_unit_02', coords = vector4(-3580.6557617188, -3986.658806152344, 56.519836425781, 360)},
    { model = 'v_res_d_dressdummy', coords = vector4(-3577.93310546875, -3986.0046386719, 56.519836425781, 360)},
    { model = 'prop_dress_disp_02', coords = vector4(-3581.564453125, -3986.0825195312, 56.519859313965, 360)},
    { model = 'prop_display_unit_01', coords = vector4(-3577.4709472656, -3988.7951660156, 56.519832611084, 270),
    title = '服飾店',
    description = '可以更換各式各樣好看的造型，\n種類有破千種。',
    textsize = 14
    },
    { model = 'prop_tshirt_stand_01b', coords = vector4(-3582.33203125, -3988.9575195312, 56.519840240479, 360)},

    { model = 'v_ret_fh_kitchtable', coords = vector4(-3583.1044921875, -4001.3500976562, 56.519847869873, 180),
    title = '餐廳',
    description = '可以使用旁邊的合成台合成各種食物。',
    textsize = 14    
    },


    { model = 'prop_food_bin_02', coords = vector4(-3588.0085449219, -4003.638671875, 56.519802093506, 180)},
    { model = 'prop_food_bin_02', coords = vector4(-3586.5375976562, -4003.5798339844, 56.519802093506, 180)},
    { model = 'prop_bar_fridge_02', coords = vector4(-3581.8859863281, -4003.5881347656, 56.519840240479, 180)},
    { model = 'v_ret_ml_liqshelfc', coords = vector4(-3578.8134765625, -4003.5725097656, 56.519840240479, 180)},
    { model = 'prop_table_01', coords = vector4(-3586.7485351562, -3997.9814453125, 56.519824981689, 90)},
    { model = 'prop_table_01', coords = vector4(-3586.7175292969, -4000.6806640625, 56.519828796387, 90)},

    { model = 'prop_table_01', coords = vector4(-3586.7175292969, -4000.6806640625, 56.519828796387, 90)},

    { model = 'gtarus_modernchair_june2', coords = vector4(-3586.6999511719, -3987.5, 56.519824981689, 0.0),
    title = '理髮店',
    description = '可以更換髮型、眼睛眼色、化妝、鬍鬚等。',
    textsize = 14
    },

    {
        model = 'prop_rock_2_a',
        coords = vector4(-3570.8132324219, -4052.1645507812, 56.519840240479, 148.05335998535),
        title = '礦石',
        description = '使用鎬子開採可以取得石頭、鐵、金、鑽石等材料。\n越高等級的採集工具越容易採集到更好的材料。',
        textsize = 14
    },

    {
        model = 'ore5',
        coords = vector4(-3570.5437011719, -4046.5202636719, 56.519844055176, 51.754211425781),
        title = '硫磺礦石',
        description = '使用鎬子開採可以取得硫磺粉。',
        textsize = 14
    },

    {
        model = 'prop_tree_maple_02',
        coords = vector4(-3578.0537109375, -4049.2421875, 56.519832611084, 269.49880981445),
        title = '樹木',
        description = '使用斧頭開採可以取得木頭、水、蘋果、火藥粉等材料。\n越高等級的採集工具越容易採集到更好的材料。',
        textsize = 14
    },

    {
        model = 'prop_elecbox_01b',
        coords = vector4(-3584.5827636719, -4053.6936035156, 56.519813537598, 90),
        title = '變電箱',
        description = '可以蒐集到電纜、金塊或是銅塊。',
        textsize = 14
    },

    -- {
    --     model = 'prop_elecbox_01b',
    --     coords = vector4(-3563.6538085938, -4034.033203125, 56.519832611084, 180),
    --     title = '新手保護島嶼',
    --     description = '在新手島嶼上能夠體驗前期的遊戲內容，與殭屍戰鬥、蒐集資源並熟悉生存機制！\n\n請多與 NPC 對話了解遊戲玩法！',
    --     textsize = 14
    -- },

    {
        model = 'prop_rub_carwreck_12',
        coords = vector4(-3584.6279296875, -4046.1384277344, 56.51985168457, 0),
        title = '廢棄車輛',
        description = '可以蒐集到車輛維修材料。',
        textsize = 14
    },

    { model = 'prop_worklight_03b', coords = vector4(-3575.8681640625, -3986.9440917969, 56.519840240479, 270)},    
    { model = 'prop_worklight_03b', coords = vector4(-3575.8403320312, -4002.3835449219, 56.519824981689, 235.08615112305)},
    { model = 'prop_worklight_03b', coords = vector4(-3572.9741210938, -3989.3051757812, 56.519840240479, 41.938682556152)},
    { model = 'prop_worklight_03b', coords = vector4(-3588.0383300781, -4041.7197265625, 56.51985168457, 55.843776702881)},
    { model = 'prop_worklight_03b', coords = vector4(-3566.8579101562, -4058.5349121094, 56.519836425781, 205.36787414551)},

    { model = 'prop_worklight_03b', coords = vector4(-3552.9812011719, -4029.5678710938, 56.519813537598, 90.479942321777)},
    { model = 'prop_worklight_03b', coords = vector4(-3552.9458007812, -4023.251953125, 56.519813537598, 52.716491699219)},

    { model = 'prop_worklight_03b', coords = vector4(-3565.5610351562, -4015.8400878906, 56.519817352295, 330)},

    { model = 'ch_prop_arcade_race_truck_01a', coords = vector4(-3629.8408203125, -4040.74609375, 56.539730072021, 90),
    title = '空間穿梭儀器',
    description = '請注意，離開後將無法回到此地，且部分限定物品無法再次獲得。確定準備好迎接更嚴峻的生存挑戰了嗎？',
    textsize = 14},

    { model = 'ch_prop_arcade_race_truck_01a', coords = vector4(2422.5102539062, 3104.5246582031, 47.153034210205, 317.11312866211),
    title = '空間穿梭儀器',
    description = '可以讓使用者光速移動到特定的地點。',
    textsize = 14},

    { model = 'ch_prop_arcade_race_truck_01a', coords = vector4(-601.56231689453, -163.99624633789, 36.987812042236, 115),
    title = '空間穿梭儀器',
    description = '可以讓使用者光速移動到特定的地點。',
    textsize = 14},


    { model = 'sum_ac_prop_container_01a', coords = vector4(-3565.7431640625, -4022.1552734375, 56.519844055176, 270),
    title = '採集工具合成台',
    description = '可以合成、維修採集工具',
    textsize = 14},

    { model = 'sum_ac_prop_container_01a', coords = vector4(2361.056640625, 3126.9040527344, 47.208736419678, 80.340270996094),
    title = '一般合成台',
    description = '可以合成救命物資、抽獎箱、武器核心等',
    textsize = 14},

    { model = 'sum_ac_prop_container_01a', coords = vector4(2364.8859863281, 3138.5124511719, 47.210113525391, 250.86946105957),
    title = '活動合成台',
    description = '可以兌換宣傳獎勵、維修活動武器等',
    textsize = 14},

    { model = 'sum_ac_prop_container_01a', coords = vector4(2372.2470703125, 3110.8942871094, 47.040306091309, 326.34429931641),
    title = '建築合成台',
    description = '可以合成建築物品',
    textsize = 14},

    { model = 'sum_ac_prop_container_01a', coords = vector4(2341.6528320312, 3141.5456542969, 47.208717346191, 260),
    title = '採集工具合成台',
    description = '可以合成、維修採集工具',
    textsize = 14},

    { model = 'sum_ac_prop_container_01a', coords = vector4(2390.2626953125, 3113.9155273438, 47.161754608154, 156.30862426758),
    title = '進階武器合成台',
    description = '可以合成進階武器、製作子彈',
    textsize = 14},

    { model = 'sum_ac_prop_container_01a', coords = vector4(2386.8005371094, 3100.7360839844, 47.191082000732, 338.0641784668),
    title = '基礎武器合成台',
    description = '可以合成基礎武器、製作子彈',
    textsize = 14},

    { model = 'sum_ac_prop_container_01a', coords = vector4(-3573.4731445312, -4013.7709960938, 56.519840240479, 0),
    title = '武器合成台',
    description = '可以合成武器、製作子彈',
    textsize = 14},

    { model = 'gtarus_beanbagplush_1', coords = vector4(-3570.0842285156, -4079.0830078125, 56.51985168457, 252.65670776367) },    
    { model = 'gtarus_beanbagplush_2', coords = vector4(-3572.5810546875, -4081.098559570312, 56.519805908203, 170.7156829834) },    
    { model = 'gtarus_2024_cinemachair_one', coords = vector4(-3569.810546875, -4081.9794921875, 56.5198097229, 226.3050994873) }, 
    { model = 'pata_livingroom41', coords = vector4(-3570.958984375, -4080.9389648438, 56.519847869873, 226.3050994873)},

    { model = 'gtarus_beanbagplush_3', coords = vector4(-3580.0373535156, -4088.6333007812, 56.519836425781, 160.91616821289) },    
    { model = 'gtarus_beanbagplush_4', coords = vector4(-3577.2531738281, -4088.5759277344, 56.519836425781, 206.25210571289) },    
    { model = 'gtarus_2024_cinemachair_two', coords = vector4(-3578.7973632812, -4090.0075683594, 56.542556762695, 178.79862976074) }, 
    { model = 'pata_livingroom41', coords = vector4(-3578.7080078125, -4089.0422363281, 56.519805908203, 178.79862976074)},

    { model = 'prop_streetlight_06', coords = vector4(-3584.9020996094, -4074.9841308594, 56.519847869873, 270),
    title = '掛機區',
    description = '掛機獲得的點數可以合成武器或是特殊道具。',
    textsize = 14},

    { model = 'prop_streetlight_08', coords = vector4(2415.3559570312, 3135.0974121094, 47.171276092529, 229.48649597168),
    title = '掛機區',
    description = '掛機獲得的點數可以合成武器或是特殊道具。',
    textsize = 14},

    -- 銀行
    { model = 'h4_prop_h4_safe_01a', coords = vector4(-3564.7219238281, -4030.1018066406, 56.519844055176, 270),
    title = '點數銀行',
    description = '可以將生存點數存放在銀行，死亡時可消耗銀行內生存點數復活',
    textsize = 14},

    { model = 'h4_prop_h4_safe_01a', coords = vector4(2362.3972167969, 3119.1799316406, 47.208923339844, 78.82772064209),
    title = '點數銀行',
    description = '可以將生存點數存放在銀行，死亡時可消耗銀行內生存點數復活',
    textsize = 14},

    { model = 'h4_prop_h4_safe_01a', coords = vector4(-569.96813964844, -151.82211303711, 36.924510955811, 23),
    title = '點數銀行',
    description = '可以將生存點數存放在銀行，死亡時可消耗銀行內生存點數復活',
    textsize = 14},

    { model = 'h4_prop_h4_sam_turret_01a', coords = vector4(-3580.4470214844, -4029.0974121094, 56.519824981689, 0),
    title = '醫務部',
    description = '死亡後會復活在醫務部',
    textsize = 14},
    

    -- 礦物
    { model = 'ore5', coords = vector4(5289.5561523438, -5576.6752929688, 60.583236694336, 339.40188598633),radius = 30, maxprop = 8  },   
    
    -- 感染者教學區
    { model = 'prop_fnclink_02e', coords = vector4(-3621.4235839844, -3995.9606933594, 56.539733886719, 270)},
    { model = 'prop_fnclink_02e', coords = vector4(-3621.4235839844, -3995.96606933594, 56.539730072021, 90)},
    { model = 'prop_fnclink_02h', coords = vector4(-3623.5681152344, -4008.2016601562, 56.53971862793, 0)},
    { model = 'prop_fnclink_02h', coords = vector4(-3623.5681152344, -4008.21016601562, 56.53971862793, 180)},
    { model = 'prop_fnclink_02h', coords = vector4(-3623.4528808594, -3983.6215820312, 56.539531707764, 0)},
    { model = 'prop_fnclink_02h', coords = vector4(-3623.4528808594, -3983.66215820312, 56.539531707764, 180)},

    {
        ped = 's_m_y_prismuscl_01',                           -- Ped 模型
        coords = vector4(-3623.4072265625, -4006.3366699219, 56.539733886719, 270),
        title = "感染者",
        description = "最常見的感染者，單獨行動時威脅不大，但若成群出現，仍能對生存者造成致命威脅。",        
        textsize = 14,
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
        -- ↑ 可自訂動畫(可填可不填)，需要 dict 與 name
        -- 如果沒填 anim，就只會單純站著不動
    },
    {
        ped = 'mp_f_deadhooker',                           
        coords = vector4(-3623.2077636719, -4002.4716796875, 56.539730072021, 270),
        title = '死怨歌姬',
        description = '動作敏捷，擁有極快的移動速度，一旦發現生存者，會發出刺耳吼叫，召喚大批一般感染者發動群體攻擊！迅速解決或保持隱蔽是生存關鍵！',
        textsize = 14,
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },
    {
        ped = 's_m_y_fireman_01',                           
        coords = vector4(-3623.2607421875, -3998.6860351562, 56.539730072021, 270),
        title = '焚獄使者',
        description = '身體四周圍繞熊熊烈火，接近會導致灼燒傷害，甚至可能瞬間致命！擊殺後掉落火焰元素。',
        textsize = 14,
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },
    {
        ped = 'u_m_y_juggernaut_01',                           
        coords = vector4(-3623.1701660156, -3994.7839355469, 56.539730072021, 270),
        title = '電流災厄',
        description = '全身帶電，近身攻擊會讓玩家觸電倒地，甚至可能導致短暫癱瘓。極度危險的敵人，應使用遠程武器或保持距離應對！擊殺後掉落電氣元素。',
        textsize = 14,
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },
    {
        ped = 'u_m_y_zombie_01',                          
        coords = vector4(-3623.3002929688, -3991.2739257812, 56.539730072021, 270),
        title = '腐沼深淵',
        description = '全身被濃厚的毒氣包圍，接近會持續扣血。唯有快速解決才能安全脫身！擊殺後掉落沼氣元素。',
        textsize = 14,
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },
    {
        ped = 'u_f_y_corpse_01',                          
        coords =  vector4(-3624.7719726562, -3990.3759765625, 56.539730072021, 270),
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },
    {
        ped = 'u_m_y_corpse_01',                          
        coords =  vector4(-3624.7995605469, -3992.5004882812, 56.539730072021, 270),
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },
    {
        ped = 'creature01',                          
        coords = vector4(-3623.2626953125, -3987.32421875, 56.539730072021, 270),
        title = "雷獄異種",
        description = "電男的進化體，全身環繞高壓電能，近身攻擊會讓玩家觸電倒地並持續遭受電擊。生命值與傷害極高，靠近時可能受到電流干擾導致遲緩。唯一對策是遠程武器壓制或利用掩體隔離電流影響。擊殺後掉落電氣元素。",        
        textsize = 14,
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },
    {
        ped = 'mineralgolem',                          
        coords = vector4(-3623.3139648438, -3984.5759277344, 56.539539337158, 270),
        title = '裂時者',
        description = '來自異域的恐怖生物，身體四周閃爍著詭異的藍紫色電流，似乎不受時間與空間的束縛。擁有極高的攻擊力，能夠瞬間發動強力電擊，導致玩家大幅扣血並短暫進入時間扭曲狀態（移動速度降低，視野扭曲）。唯一的對策是遠程武器與迅速閃避，否則將無法倖存！擊殺後掉落異域能量。',
        textsize = 14,
        anim = { dict = 'move_m@drunk@verydrunk', name = "idle" }
    },

    { model = 'prop_sign_road_02a', coords = vector4(-3601.1313476562, -3942.8845214844, 56.53950881958, 0),
    title = '資源採集區',
    description = '請沿著指示前進，此處可蒐集到所有生存必備的資源。',    
    textsize = 14},

    { model = 'gr_prop_gr_sign_01a', coords = vector4(-3622.5607910156, -4022.2951660156, 56.53971862793, 90),
    title = '感染者園區',
    description = '進入園區後，你將面對潛伏的感染者，做好準備迎接挑戰！',    
    textsize = 14},
    
    {
        model = 'prop_metal_plates01',
        coords = vector4(-3553.8315429688, -4026.7751464844, 56.519813537598, 180),
        title = '新手保護島嶼',
        description = '在新手島嶼上能夠體驗前期的遊戲內容，與殭屍戰鬥、蒐集資源並熟悉生存機制！\n\n請多與 NPC 對話了解遊戲玩法！\n\n向左右道路前進，可挑戰感染者並採集資源。當累積 3000 生存點數後，即可離開島嶼！',
        textsize = 14
    },

    {
        model = 'prop_wheelchair_01',
        coords = vector4(296.62512207031, -578.36181640625, 42.158355712891, 170.78569030762),
    },

    {
        model = 'prop_wheelchair_01',
        coords = vector4(294.76913452148, -585.68548583984, 42.156715393066, 284.4416809082),
    },

    {
        model = 'prop_medstation_03',
        coords = vector4(296.2643737793, -591.35107421875, 42.275966644287, 258.42602539062),
    },

    {
        model = 'prop_medstation_03',
        coords = vector4(299.56256103516, -571.76245117188, 42.260845184326, 311.14398193359),
    },

    {
        model = 'prop_wheelchair_01',
        coords = vector4(343.93453979492, -1391.2232666016, 31.509258270264, 127.91165161133),
    },

    {
        model = 'prop_wheelchair_01',
        coords = vector4(335.32415771484, -1392.3314208984, 31.509250640869, 87.905715942383),
    },

    {
        model = 'prop_medstation_03',
        coords = vector4(343.84848022461, -1398.9770507812, 31.509250640869, 238.73287963867),
    },

    -- 直升機
    {
        model = 'p_crahsed_heli_s',
        coords = vector4(-1820.7916259766, -760.35443115234, 7.2869997024536, 232.79144287109),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-1758.9200439453, -825.38891601562, 7.3672609329224, 150.4111328125),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-557.31665039062, -659.26177978516, 32.283882141113, 267.58660888672),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(334.20477294922, -103.31704711914, 66.910491943359, 254.29243469238),
    },

    
    {
        model = 'prop_crashed_heli',
        coords = vector4(1059.0767822266, -1586.0349121094, 27.83477973938, 177.20222473145),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-1115.5216064453, -3279.603515625, 12.944443702698, 301.94085693359),
    },

    {
        model = 'p_crahsed_heli_s',
        coords = vector4(-1713.3955078125, -2876.3251953125, 12.944444656372, 228.18435668945),
    },

    {
        model = 'p_crahsed_heli_s',
        coords = vector4(-1345.7816162109, -2752.3029785156, 12.944938659668, 297.69528198242),
    },

    {
        model = 'p_crahsed_heli_s',
        coords = vector4(-1053.0854492188, -3111.369140625, 12.944446563721, 231.84860229492),
    },

    {
        model = 'p_crahsed_heli_s',
        coords = vector4(-1224.8891601562, -3311.6518554688, 12.940057754517, 239.15225219727),
    },

    {
        model = 'p_crahsed_heli_s',
        coords = vector4(-1030.0568847656, -3500.5319824219, 13.147265434265, 222.85900878906),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-2031.4918212891, 3017.7785644531, 31.810287475586, 215.71409606934),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-1847.8591308594, 2981.4633789062, 31.810111999512, 67.738883972168),
    },

    { model = 'prop_crashed_heli', coords = vector4(-2438.7963867188, 3115.4008789062, 31.823295593262, 58.798370361328),radius = 80, maxprop = 5  },   
    
    {
        model = 'prop_crashed_heli',
        coords = vector4(-2188.2194824219, 3177.7197265625, 31.81014251709, 312.87518310547),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(1340.2891845703, 3158.599609375, 39.416934967041, 292.41949462891),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(1658.3572998047, 3249.451171875, 39.629409790039, 290.52499389648),
    },
    
    {
        model = 'prop_crashed_heli',
        coords = vector4(368.01754760742, -672.92437744141, 28.261354446411, 296.18307495117),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-130.39468383789, -1755.2835693359, 29.092044830322, 124.5191116333),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-1238.9034423828, -1803.5595703125, 1.5796511173248, 173.33605957031),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(-1221.7410888672, 94.040649414062, 56.098819732666, 273.052734375),
    },

    {
        model = 'prop_crashed_heli',
        coords = vector4(1286.3680419922, 2845.1682128906, 48.381217956543, 309.83184814453),
    },

    { model = 'prop_crashed_heli', coords = vector4(-1410.7066650391, -2922.935546875, 12.944820404053, 58.136806488037),radius = 60, mindistance = 8.0, maxprop = 5  },  
    
    { model = 'prop_crashed_heli', coords = vector4(4491.7631835938, -4479.1479492188, 3.2098641395569, 304.32507324219)},  

    { model = 'prop_crashed_heli', coords = vector4(3952.8369140625, -4691.7211914062, 4.1845111846924, 176.12748718262)},  

    { model = 'prop_crashed_heli', coords = vector4(3975.9291992188, -4679.8989257812, 4.1845598220825, 283.47875976562)},  

    { model = 'prop_crashed_heli', coords = vector4(4202.3041992188, -4605.533203125, 4.1819133758545, 299.97048950195)},  

    { model = 'prop_crashed_heli', coords = vector4(4366.791015625, -4536.6328125, 4.184549331665, 299.97463989258)},  

    {
        model = 'prop_crashed_heli',
        coords = vector4(1193.4483642578, 3114.1091308594, 39.414108276367, 33.422786712646),
    },
}

