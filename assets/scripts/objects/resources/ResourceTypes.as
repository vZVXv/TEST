package objects.resources
{
   import objects.blocks.BlockTypes;
   import objects.blocks.Doors;
   import objects.blocks.Fences;
   import starling.textures.Texture;
   import system.Rndm;
   import ui.game_ui;
   
   public class ResourceTypes
   {
      
      public static var res_Stone:ResourceType;
      
      public static var res_Coal:ResourceType;
      
      public static var res_Wood:ResourceType;
      
      public static var res_Iron:ResourceType;
      
      public static var res_Sand:ResourceType;
      
      public static var res_Wooden_plank:ResourceType;
      
      public static var res_Wooden_plank_palm:ResourceType;
      
      public static var res_Stick:ResourceType;
      
      public static var res_Wooden_door:ResourceType;
      
      public static var res_Fence_door:ResourceType;
      
      public static var res_Wooden_wall:ResourceType;
      
      public static var res_Wooden_floor:ResourceType;
      
      public static var res_Stone_wall:ResourceType;
      
      public static var res_Stone_floor:ResourceType;
      
      public static var res_Iron_ingot:ResourceType;
      
      public static var res_Obsidian_ingot:ResourceType;
      
      public static var res_Titan:ResourceType;
      
      public static var res_Obsidian:ResourceType;
      
      public static var res_Titan_ingot:ResourceType;
      
      public static var res_Workbench:ResourceType;
      
      public static var res_Stove:ResourceType;
      
      public static var res_Chest:ResourceType;
      
      public static var res_Fishingrod:ResourceType;
      
      public static var res_Torch:ResourceType;
      
      public static var res_Campfire:ResourceType;
      
      public static var res_Mushroom:ResourceType;
      
      public static var res_Mushroom_cooked:ResourceType;
      
      public static var res_Berries:ResourceType;
      
      public static var res_Meat:ResourceType;
      
      public static var res_Meat_cooked:ResourceType;
      
      public static var res_SwamperMask:ResourceType;
      
      public static var res_Bread:ResourceType;
      
      public static var res_Flour:ResourceType;
      
      public static var res_Wheat:ResourceType;
      
      public static var res_GrainsWheat:ResourceType;
      
      public static var res_FishSilver:ResourceType;
      
      public static var res_FishGreen:ResourceType;
      
      public static var res_GrainsBaotree:ResourceType;
      
      public static var res_GrainsLeatree:ResourceType;
      
      public static var res_GrainsPalmtree:ResourceType;
      
      public static var res_FishCooked:ResourceType;
      
      public static var res_FishCooked2:ResourceType;
      
      public static var res_Grass:ResourceType;
      
      public static var res_Branch:ResourceType;
      
      public static var res_BareHand:ResourceType;
      
      public static var res_AlchemyTable:ResourceType;
      
      public static var res_Cratch:ResourceType;
      
      public static var res_Fence:ResourceType;
      
      public static var res_Honey_piece:ResourceType;
      
      public static var res_Honey_pot:ResourceType;
      
      public static var res_Flower_red:ResourceType;
      
      public static var res_Flower_blue:ResourceType;
      
      public static var res_Animal_skin:ResourceType;
      
      public static var res_Flask_red:ResourceType;
      
      public static var res_Flask_pink:ResourceType;
      
      public static var res_Flask_yellow:ResourceType;
      
      public static var res_Flask_blue:ResourceType;
      
      public static var res_CampfireStones:ResourceType;
      
      public static var res_Bed:ResourceType;
      
      public static var res_Wooden_wall_window:ResourceType;
      
      public static var res_Lamp:ResourceType;
      
      public static var res_Wooden_light_wall_window:ResourceType;
      
      public static var res_Stone_wall_window:ResourceType;
      
      public static var res_Glass:ResourceType;
      
      public static var res_Flask:ResourceType;
      
      public static var res_Poison:ResourceType;
      
      public static var res_Banana:ResourceType;
      
      public static var res_MetalPart:ResourceType;
      
      public static var res_Wool:ResourceType;
      
      public static var res_Rope:ResourceType;
      
      public static var tool_Pickaxe_wood:ResourceType;
      
      public static var tool_Pickaxe_stone:ResourceType;
      
      public static var tool_Pickaxe_iron:ResourceType;
      
      public static var tool_Axe_wood:ResourceType;
      
      public static var tool_Axe_stone:ResourceType;
      
      public static var tool_Axe_iron:ResourceType;
      
      public static var tool_Sword_wood:ResourceType;
      
      public static var tool_Sword_stone:ResourceType;
      
      public static var tool_Sword_iron:ResourceType;
      
      public static var tool_Shovel_wood:ResourceType;
      
      public static var tool_Shovel_stone:ResourceType;
      
      public static var tool_Shovel_iron:ResourceType;
      
      public static var tool_Pickaxe_titan:ResourceType;
      
      public static var tool_Pickaxe_obsidian:ResourceType;
      
      public static var tool_Axe_titan:ResourceType;
      
      public static var tool_Axe_obsidian:ResourceType;
      
      public static var tool_Shovel_titan:ResourceType;
      
      public static var tool_Shovel_obsidian:ResourceType;
      
      public static var tool_Sword_titan:ResourceType;
      
      public static var tool_Sword_obsidian:ResourceType;
      
      public static var res_Pot:ResourceType;
      
      public static var res_BedSimple:ResourceType;
      
      public static var res_TableWood:ResourceType;
      
      public static var res_Stool:ResourceType;
      
      public static var res_Cocos:ResourceType;
      
      public static var res_Anvil:ResourceType;
      
      public static var res_Wooden_light_floor:ResourceType;
      
      public static var res_Wooden_light_wall:ResourceType;
      
      public static var res_Bookshelf:ResourceType;
      
      public static var res_PalmLeaf:ResourceType;
      
      public static var res_papirus:ResourceType;
      
      public static var res_paper:ResourceType;
      
      public static var res_book:ResourceType;
      
      public static var res_bark:ResourceType;
      
      public static var res_jam:ResourceType;
      
      public static var res_cloth:ResourceType;
      
      public static var res_apple:ResourceType;
      
      public static var res_animalfood:ResourceType;
      
      public static var res_Recipe:ResourceType;
      
      public static var res_PlayerSkull:ResourceType;
      
      public static var res_BloodEffect:ResourceType;
      
      public static var tool_Hammer_wood:ResourceType;
      
      public static var tool_Spear_wood:ResourceType;
      
      public static var tool_Hoe_wood:ResourceType;
      
      public static var res_darkStone:ResourceType;
      
      public static var res_crystalRed:ResourceType;
      
      public static var res_crystalBlue:ResourceType;
      
      public static var tool_Pickaxe_magma:ResourceType;
      
      public static var tool_Sword_magma:ResourceType;
      
      public static var tool_Axe_magma:ResourceType;
      
      public static var tool_Shovel_magma:ResourceType;
      
      public static var res_slimeEye:ResourceType;
      
      public static var res_Knife_iron:ResourceType;
      
      public static var res_dirt:ResourceType;
      
      public static var res_grassDirt:ResourceType;
      
      public static var res_carrot:ResourceType;
      
      public static var res_obsidianWall:ResourceType;
      
      public static var res_obsidianWallWindow:ResourceType;
      
      public static var res_obsidianFloor:ResourceType;
      
      public static var res_flowerBedBlue:ResourceType;
      
      public static var res_flowerBedRed:ResourceType;
      
      public static var res_carpet:ResourceType;
      
      public static var res_ironDoor:ResourceType;
      
      public static var res_box:ResourceType;
      
      public static var res_barrel:ResourceType;
      
      public static var res_rabbitMeat:ResourceType;
      
      public static var res_rabbitCookedMeat:ResourceType;
      
      public static var res_mushroom_red:ResourceType;
      
      public static var res_mushroom_blue:ResourceType;
      
      public static var res_mushroom_green:ResourceType;
      
      public static var res_mushroom_wood:ResourceType;
      
      public static var equip_ring_frost:ResourceType;
      
      public static var equip_ring_fire:ResourceType;
      
      public static var equip_ring_poison:ResourceType;
      
      public static var equip_ring_dark:ResourceType;
      
      public static var equip_hat_magic:ResourceType;
      
      public static var equip_armor_magic:ResourceType;
      
      public static var equip_armor_titan:ResourceType;
      
      public static var equip_armor_gold:ResourceType;
      
      public static var equip_armor_iron:ResourceType;
      
      public static var equip_hat_iron:ResourceType;
      
      public static var equip_hat_titan:ResourceType;
      
      public static var equip_hat_gold:ResourceType;
      
      public static var equip_hat_lich:ResourceType;
      
      public static var equip_ring_lich:ResourceType;
      
      public static var equip_robe_lich:ResourceType;
      
      public static var resource_bone:ResourceType;
      
      public static var resource_potato:ResourceType;
      
      public static var resource_worm:ResourceType;
      
      public static var resource_salat:ResourceType;
      
      public static var resource_corn:ResourceType;
      
      public static var resource_krabMeat:ResourceType;
      
      public static var resource_chikenCoocked:ResourceType;
      
      public static var resource_bridge:ResourceType;
      
      public static var resource_chiken:ResourceType;
      
      public static var resource_egg:ResourceType;
      
      public static var resource_potatoCoocked:ResourceType;
      
      public static var resource_dish_cornSalat:ResourceType;
      
      public static var resource_dish_potatoChiken:ResourceType;
      
      public static var resource_dish_potatoMeat:ResourceType;
      
      public static var resource_dish_eggMushr:ResourceType;
      
      public static var resource_dish_eggBecon:ResourceType;
      
      public static var resource_dish_potatoMushr:ResourceType;
      
      public static var resource_dish_chickenApple:ResourceType;
      
      public static var resource_dish_eggs:ResourceType;
      
      public static var tool_watercan_iron:ResourceType;
      
      public static var resource_coop:ResourceType;
      
      public static var treasure_umbrela:ResourceType;
      
      public static var treasure_flashdrive:ResourceType;
      
      public static var treasure_ipot:ResourceType;
      
      public static var treasure_tuki:ResourceType;
      
      public static var treasure_gamebot:ResourceType;
      
      public static var treasure_duck:ResourceType;
      
      public static var treasure_burger:ResourceType;
      
      public static var treasure_gypnofrog:ResourceType;
      
      public static var treasure_dollar:ResourceType;
      
      public static var treasure_ruble:ResourceType;
      
      public static var treasure_yena:ResourceType;
      
      public static var treasure_gral:ResourceType;
      
      public static var treasure_candlech:ResourceType;
      
      public static var treasure_addidbot:ResourceType;
      
      public static var treasure_diamond:ResourceType;
      
      public static var treasure_ball:ResourceType;
      
      public static var treasure_lego:ResourceType;
      
      public static var resource_compass:ResourceType;
      
      public static var resource_map:ResourceType;
      
      public static var tool_watercan_gold:ResourceType;
      
      public static var tool_watercan_titan:ResourceType;
      
      public static var tool_bow_elder:ResourceType;
      
      public static var tool_bow_bone:ResourceType;
      
      public static var tool_bow_wood:ResourceType;
      
      public static var resource_feather:ResourceType;
      
      public static var resource_old_wood:ResourceType;
      
      public static var resource_spider_part:ResourceType;
      
      public static var armor_spider:ResourceType;
      
      public static var helm_noordi:ResourceType;
      
      public static var resource_eti_claw:ResourceType;
      
      public static var resource_leaf_forest:ResourceType;
      
      public static var resource_arrow_iron:ResourceType;
      
      public static var resource_arrow_bone:ResourceType;
      
      public static var resource_arrow_wood:ResourceType;
      
      public static var resource_ring_goblin_wood:ResourceType;
      
      public static var resource_heml_goblin_wood:ResourceType;
      
      public static var resource_spider_web:ResourceType;
      
      public static var treasure_spider:ResourceType;
      
      public static var treasure_leaf:ResourceType;
      
      public static var resource_spider_silk:ResourceType;
      
      public static var tool_pickaxeOfGod:ResourceType;
      
      public static var tool_pickaxeMithril:ResourceType;
      
      public static var tool_shovelMithril:ResourceType;
      
      public static var tool_AxeMithril:ResourceType;
      
      public static var tool_swordMithril:ResourceType;
      
      public static var resource_Mithril:ResourceType;
      
      public static var resource_Mithril_ingot:ResourceType;
      
      public static var armor_Mithril:ResourceType;
      
      public static var resource_pumpkin:ResourceType;
      
      public static var resource_hwpumpkin:ResourceType;
      
      public static var resource_fir_brench:ResourceType;
      
      public static var resource_fir_ne:ResourceType;
      
      public static var resource_supercrystal:ResourceType;
      
      public static var resource_nestick:ResourceType;
      
      public static var resource_bluetorch:ResourceType;
      
      public static var resource_redtorch:ResourceType;
      
      public static var resource_blueredtorch:ResourceType;
      
      public static var resource_necro_sword:ResourceType;
      
      public static var resource_hellblade:ResourceType;
      
      public static var water_drop_texture:Texture;
      
      public static var AllResourceTypes:Vector.<ResourceType>;
      
      public static var AllTreasuresTypes:Vector.<ResourceType>;
      
      public static var inited:Boolean = false;
      
      public function ResourceTypes()
      {
         var _loc1_:ResourceType = null;
         super();
         if(inited)
         {
            return;
         }
         inited = true;
         AllResourceTypes = new Vector.<ResourceType>();
         water_drop_texture = game_ui.atlas.getTexture("water_drop");
         res_Stone = new ResourceType("resource_stone",BlockTypes.i_StoneDropped.block_numer,lang.items[0]);
         res_Coal = new ResourceType("resource_coal",-1,lang.items[1]);
         res_Wood = new ResourceType("resource_wood",-1,lang.items[2]);
         res_Iron = new ResourceType("resource_iron",-1,lang.items[3]);
         res_Titan = new ResourceType("resource_titan",-1,lang.items[4]);
         res_Obsidian = new ResourceType("resource_obsidian",-1,lang.items[5]);
         res_Sand = new ResourceType("resource_sand",BlockTypes.e_Sand.block_numer,lang.items[6]);
         res_Stick = new ResourceType("resource_stick",-1,lang.items[7]);
         res_Iron_ingot = new ResourceType("resource_iron_ingot",-1,lang.items[8]);
         res_Obsidian_ingot = new ResourceType("resource_obsidian_ingot",-1,lang.items[9]);
         res_Titan_ingot = new ResourceType("resource_titan_ingot",-1,lang.items[10]);
         res_Wooden_plank = new ResourceType("resource_wooden_plank",-1,lang.items[11]);
         res_Wooden_plank_palm = new ResourceType("resource_woodenwhite_plank",-1,lang.items[41]);
         res_Wooden_door = new ResourceType("resource_doorwood",BlockTypes.i_DoorHor.block_numer,lang.items[12]);
         res_Fence_door = new ResourceType("resource_fenceDoor",BlockTypes.i_FenceDoorHor.block_numer,lang.items[112]);
         res_Wooden_wall = new ResourceType("resource_wallwood",BlockTypes.i_WoodWall.block_numer,lang.items[13]);
         res_Wooden_floor = new ResourceType("resource_floorwood",BlockTypes.i_WoodFloor.block_numer,lang.items[14]);
         res_Wooden_wall_window = new ResourceType("resource_woodwall_window",BlockTypes.i_WoodWallWindow.block_numer,lang.items[59]);
         res_Stone_wall = new ResourceType("resource_stone_wall",BlockTypes.i_Stone_wall.block_numer,lang.items[15]);
         res_Stone_floor = new ResourceType("resource_stone_floor",BlockTypes.i_Stone_floor.block_numer,lang.items[16]);
         res_Stone_wall_window = new ResourceType("resource_stonewall_window",BlockTypes.i_StoneWallWindow.block_numer,lang.items[62]);
         res_Wooden_light_wall_window = new ResourceType("resource_lightwoodwall_window",BlockTypes.i_WoodPalWallWindow.block_numer,lang.items[61]);
         res_Wooden_light_wall = new ResourceType("resource_wallwood_white",BlockTypes.i_WoodPalmWall.block_numer,lang.items[100]);
         res_Wooden_light_floor = new ResourceType("resource_floorwood_white",BlockTypes.i_WoodPalmFloor.block_numer,lang.items[99]);
         res_Workbench = new ResourceType("resource_workbench",BlockTypes.i_Workbench.block_numer,lang.items[17]);
         res_Stove = new ResourceType("resource_stove",BlockTypes.i_Stove.block_numer,lang.items[18]);
         res_Chest = new ResourceType("resource_chest",BlockTypes.i_Chest.block_numer,lang.items[19]);
         res_Fishingrod = new ResourceType("resource_fishingrod",-1,lang.items[20]);
         res_Torch = new ResourceType("resource_torch",BlockTypes.i_TorchLight.block_numer,lang.items[21]);
         res_Torch._light = 4294893227;
         res_Campfire = new ResourceType("resource_campfire",BlockTypes.i_Campfire.block_numer,lang.items[22]);
         res_Mushroom = new ResourceType("resource_mushroom",-1,lang.items[23],1,null,1,1);
         res_Mushroom.AddEffect(new ResourceEffect(ResourceEffect._e_damage,10,0));
         res_Mushroom.AddEffect(new ResourceEffect(ResourceEffect._e_food,15,0));
         res_Mushroom_cooked = new ResourceType("resource_mushroom_cooked",-1,lang.items[24],1,null,1,3);
         res_Mushroom_cooked.AddEffect(new ResourceEffect(ResourceEffect._e_food,30,0));
         res_Berries = new ResourceType("resource_berries",BlockTypes.e_BerriesStrubYoung.block_numer,lang.items[25],1,null,1,2);
         res_Berries.AddEffect(new ResourceEffect(ResourceEffect._e_hp,10,0));
         res_Berries.AddEffect(new ResourceEffect(ResourceEffect._e_food,15,0));
         res_Meat = new ResourceType("resource_meat",-1,lang.items[26],1,null,1,1);
         res_Meat.AddEffect(new ResourceEffect(ResourceEffect._e_damage,10,0));
         res_Meat.AddEffect(new ResourceEffect(ResourceEffect._e_food,30,0));
         res_Meat_cooked = new ResourceType("resource_meat_cooked",-1,lang.items[27],1,null,1,5);
         res_Meat_cooked.AddEffect(new ResourceEffect(ResourceEffect._e_hp,10,0));
         res_Meat_cooked.AddEffect(new ResourceEffect(ResourceEffect._e_food,50,0));
         res_SwamperMask = new ResourceType("resource_swampermask",-1,lang.items[28]);
         res_Bread = new ResourceType("resource_bread",-1,lang.items[29],1,null,1,3);
         res_Bread.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         res_Bread.AddEffect(new ResourceEffect(ResourceEffect._e_food,40,0));
         res_Flour = new ResourceType("resource_flour",-1,lang.items[30]);
         res_Wheat = new ResourceType("resource_wheat",-1,lang.items[31]);
         res_GrainsWheat = new ResourceType("resource_grains_wheat",BlockTypes.e_seeds_wheat.block_numer,lang.items[32]);
         res_FishSilver = new ResourceType("resource_fish_silver",-1,lang.items[33],1,null,1,1);
         res_FishSilver.AddEffect(new ResourceEffect(ResourceEffect._e_food,25,0));
         res_FishGreen = new ResourceType("resource_fish_green",-1,lang.items[34],1,null,1,1);
         res_FishGreen.AddEffect(new ResourceEffect(ResourceEffect._e_food,25,0));
         res_FishCooked = new ResourceType("resource_fish_cooked",-1,lang.items[35],1,null,1,3);
         res_FishCooked.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         res_FishCooked.AddEffect(new ResourceEffect(ResourceEffect._e_food,40,0));
         res_GrainsBaotree = new ResourceType("resource_grains_baotree",BlockTypes.e_TreeS_ground.block_numer,lang.items[36]);
         res_GrainsLeatree = new ResourceType("resource_grains_leaftree",BlockTypes.e_TreeS_grass.block_numer,lang.items[37]);
         res_GrainsPalmtree = new ResourceType("resource_grains_palm",BlockTypes.e_TreeS_sand.block_numer,lang.items[38]);
         res_Grass = new ResourceType("resource_grass",BlockTypes.e_Grass.block_numer,lang.items[39]);
         res_Branch = new ResourceType("resource_branch",-1,lang.items[40]);
         res_BareHand = new ResourceType("resource_bare_hand",BlockTypes.i_Stone_floor.block_numer,lang.items[43]);
         res_AlchemyTable = new ResourceType("resource_alchemy_table",BlockTypes.i_Alchemytable.block_numer,lang.items[44]);
         res_Cratch = new ResourceType("resource_cratch",BlockTypes.i_Cratch.block_numer,lang.items[45]);
         res_Fence = new ResourceType("resource_fenceWall",BlockTypes.i_FenceHor.block_numer,lang.items[46]);
         res_Fence._light = 4294893227;
         res_Honey_piece = new ResourceType("resource_honey_piece",-1,lang.items[47]);
         res_Honey_piece.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         res_Honey_piece.AddEffect(new ResourceEffect(ResourceEffect._e_food,10,0));
         res_Honey_pot = new ResourceType("resource_honey_pot",-1,lang.items[48]);
         res_Honey_pot.AddEffect(new ResourceEffect(ResourceEffect._e_hp,15,0));
         res_Honey_pot.AddEffect(new ResourceEffect(ResourceEffect._e_food,30,0));
         res_Flower_red = new ResourceType("resource_flower_red",BlockTypes.e_FlowerRed.block_numer,lang.items[49]);
         res_Flower_blue = new ResourceType("resource_flower_blue",BlockTypes.e_FlowerBlue.block_numer,lang.items[50]);
         res_Animal_skin = new ResourceType("resource_animal_skin",-1,lang.items[52]);
         res_Flask_red = new ResourceType("resource_flask_red",-1,lang.items[53]);
         res_Flask_red.AddEffect(new ResourceEffect(ResourceEffect._e_hp,100,0));
         res_Flask_pink = new ResourceType("resource_flask_pink",-1,lang.items[54]);
         res_Flask_pink.AddEffect(new ResourceEffect(ResourceEffect._e_strength,0,2));
         res_Flask_yellow = new ResourceType("resource_flask_yellow",-1,lang.items[55]);
         res_Flask_yellow.AddEffect(new ResourceEffect(ResourceEffect._e_night_vision,100,0));
         res_Flask_blue = new ResourceType("resource_flask_blue",-1,lang.items[56]);
         res_Flask_blue.AddEffect(new ResourceEffect(ResourceEffect._e_invisible,100,0));
         res_CampfireStones = new ResourceType("resource_campfire_stones",BlockTypes.i_CampfireStones.block_numer,lang.items[57]);
         res_Bed = new ResourceType("resource_bed",BlockTypes.i_Bed.block_numer,lang.items[58]);
         res_Lamp = new ResourceType("resource_lamp",BlockTypes.i_LampSimple.block_numer,lang.items[60]);
         res_Glass = new ResourceType("resource_glass",-1,lang.items[63]);
         res_Flask = new ResourceType("resource_flask",-1,lang.items[64]);
         res_Poison = new ResourceType("resource_poison",-1,lang.items[65]);
         res_Banana = new ResourceType("resource_banana",-1,lang.items[66]);
         res_Banana.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         res_Banana.AddEffect(new ResourceEffect(ResourceEffect._e_food,15,0));
         res_MetalPart = new ResourceType("resource_metal_part",-1,lang.items[67]);
         res_Wool = new ResourceType("resource_wool",-1,lang.items[68]);
         res_Rope = new ResourceType("resource_rope",-1,lang.items[69]);
         res_Pot = new ResourceType("resource_pot",-1,lang.items[91]);
         res_BedSimple = new ResourceType("resource_bed_simple",BlockTypes.i_Bed_simple.block_numer,lang.items[92]);
         res_TableWood = new ResourceType("resource_table_wood",BlockTypes.i_Table.block_numer,lang.items[93]);
         res_Stool = new ResourceType("resource_stool",BlockTypes.i_Stool.block_numer,lang.items[94]);
         res_Cocos = new ResourceType("resource_cocos",-1,lang.items[95]);
         res_Cocos.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         res_Cocos.AddEffect(new ResourceEffect(ResourceEffect._e_food,15,0));
         res_Bookshelf = new ResourceType("resource_bookshelf",BlockTypes.i_BookShelf.block_numer,lang.items[97]);
         res_PalmLeaf = new ResourceType("resource_palmleaf",-1,lang.items[98]);
         res_Anvil = new ResourceType("resource_anvil",BlockTypes.i_Anvil.block_numer,lang.items[96]);
         tool_Pickaxe_wood = new ResourceType("wood_pickaxe",-1,lang.items[70],ToolProperties._wood_tool_damage,ToolType.PICKAXE,ToolProperties._wood_tool_durability);
         tool_Pickaxe_stone = new ResourceType("stone_pickaxe",-1,lang.items[71],ToolProperties._stone_tool_damage,ToolType.PICKAXE,ToolProperties._stone_tool_durability);
         tool_Pickaxe_iron = new ResourceType("iron_pickaxe",-1,lang.items[72],ToolProperties._iron_tool_damage,ToolType.PICKAXE,ToolProperties._iron_tool_durability);
         tool_Pickaxe_titan = new ResourceType("titan_pickaxe",-1,lang.items[73],ToolProperties._titan_tool_damage,ToolType.PICKAXE,ToolProperties._titan_tool_durability);
         tool_Pickaxe_obsidian = new ResourceType("obsidian_pickaxe",-1,lang.items[74],ToolProperties._obsidian_tool_damage,ToolType.PICKAXE,ToolProperties._obsidian_tool_durability);
         tool_Axe_wood = new ResourceType("wood_axe",-1,lang.items[75],ToolProperties._wood_tool_damage,ToolType.AXE,ToolProperties._wood_tool_durability);
         tool_Axe_stone = new ResourceType("stone_axe",-1,lang.items[76],ToolProperties._stone_tool_damage,ToolType.AXE,ToolProperties._stone_tool_durability);
         tool_Axe_iron = new ResourceType("iron_axe",-1,lang.items[77],ToolProperties._iron_tool_damage,ToolType.AXE,ToolProperties._iron_tool_durability);
         tool_Axe_titan = new ResourceType("titan_axe",-1,lang.items[78],ToolProperties._titan_tool_damage,ToolType.AXE,ToolProperties._titan_tool_durability);
         tool_Axe_obsidian = new ResourceType("obsidian_axe",-1,lang.items[79],ToolProperties._obsidian_tool_damage,ToolType.AXE,ToolProperties._obsidian_tool_durability);
         tool_Shovel_wood = new ResourceType("wood_shovel",-1,lang.items[80],ToolProperties._wood_tool_damage,ToolType.SHOVEL,ToolProperties._wood_tool_durability / 2);
         tool_Shovel_stone = new ResourceType("stone_shovel",-1,lang.items[81],ToolProperties._stone_tool_damage,ToolType.SHOVEL,ToolProperties._stone_tool_durability / 2);
         tool_Shovel_iron = new ResourceType("iron_shovel",-1,lang.items[82],ToolProperties._iron_tool_damage,ToolType.SHOVEL,ToolProperties._iron_tool_durability / 2);
         tool_Shovel_titan = new ResourceType("titan_shovel",-1,lang.items[83],ToolProperties._titan_tool_damage,ToolType.SHOVEL,ToolProperties._titan_tool_durability / 2);
         tool_Shovel_obsidian = new ResourceType("obsidian_shovel",-1,lang.items[84],ToolProperties._obsidian_tool_damage,ToolType.SHOVEL,ToolProperties._obsidian_tool_durability / 2);
         tool_Sword_wood = new ResourceType("wood_sword",-1,lang.items[85],ToolProperties._wood_tool_damage,ToolType.SWORD,ToolProperties._wood_tool_durability);
         tool_Sword_stone = new ResourceType("stone_sword",-1,lang.items[86],ToolProperties._stone_tool_damage,ToolType.SWORD,ToolProperties._stone_tool_durability);
         tool_Sword_iron = new ResourceType("iron_sword",-1,lang.items[87],ToolProperties._iron_tool_damage,ToolType.SWORD,ToolProperties._iron_tool_durability);
         tool_Sword_titan = new ResourceType("titan_sword",-1,lang.items[88],ToolProperties._titan_tool_damage,ToolType.SWORD,ToolProperties._titan_tool_durability);
         tool_Sword_obsidian = new ResourceType("obsidian_sword",-1,lang.items[89],ToolProperties._obsidian_tool_damage,ToolType.SWORD,ToolProperties._obsidian_tool_durability);
         tool_Hammer_wood = new ResourceType("wood_hammer",-1,lang.items[90],ToolProperties._wood_tool_damage,ToolType.HAMMER,ToolProperties._wood_tool_durability);
         tool_Spear_wood = new ResourceType("wood_spear",-1,lang.items[110],ToolProperties._wood_tool_damage,ToolType.SWORD,ToolProperties._wood_tool_durability);
         tool_Hoe_wood = new ResourceType("wood_hoe",BlockTypes.i_Soil.block_numer,lang.items[111],ToolProperties._wood_tool_damage,ToolType.HOE,ToolProperties._wood_tool_durability);
         res_papirus = new ResourceType("resource_papirus",BlockTypes.e_Papirus_S.block_numer,lang.items[101]);
         res_paper = new ResourceType("resource_paper",-1,lang.items[102]);
         res_book = new ResourceType("resource_book",-1,lang.items[103]);
         res_bark = new ResourceType("resource_bark",-1,lang.items[104]);
         res_jam = new ResourceType("resource_jam",-1,lang.items[105]);
         res_jam.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         res_jam.AddEffect(new ResourceEffect(ResourceEffect._e_food,40,0));
         res_cloth = new ResourceType("resource_cloth",-1,lang.items[106]);
         res_apple = new ResourceType("resource_apple",-1,lang.items[107]);
         res_apple.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         res_apple.AddEffect(new ResourceEffect(ResourceEffect._e_food,12,0));
         res_animalfood = new ResourceType("resource_animalfood",-1,lang.items[108]);
         res_FishCooked2 = new ResourceType("resource_fish_2cooked",-1,lang.items[109]);
         res_FishCooked2.AddEffect(new ResourceEffect(ResourceEffect._e_hp,10,0));
         res_FishCooked2.AddEffect(new ResourceEffect(ResourceEffect._e_food,40,0));
         res_Recipe = new ResourceType("resource_recipe",-1,lang.items[113]);
         res_Recipe.AddEffect(new ResourceEffect(ResourceEffect._e_recipe,0,1));
         res_PlayerSkull = new ResourceType("resource_playerSkull",-1,"PlayerSkull");
         res_BloodEffect = new ResourceType("resource_bloodEffect",-1,"Blood");
         res_darkStone = new ResourceType("resource_darkStone",-1,lang.items[114]);
         res_crystalRed = new ResourceType("resource_crystalRed",-1,lang.items[115]);
         res_crystalBlue = new ResourceType("resource_crystalBlue",-1,lang.items[116]);
         tool_Pickaxe_magma = new ResourceType("magma_pickaxe",-1,lang.items[117],ToolProperties._magma_tool_damage,ToolType.PICKAXE,ToolProperties._magma_tool_durability);
         tool_Sword_magma = new ResourceType("magma_sword",-1,lang.items[118],ToolProperties._magma_tool_damage,ToolType.SWORD,ToolProperties._magma_tool_durability);
         tool_Axe_magma = new ResourceType("magma_axe",-1,lang.items[119],ToolProperties._magma_tool_damage,ToolType.AXE,ToolProperties._magma_tool_durability);
         tool_Shovel_magma = new ResourceType("magma_shovel",-1,lang.items[120],ToolProperties._magma_tool_damage,ToolType.SHOVEL,ToolProperties._magma_tool_durability / 2);
         res_slimeEye = new ResourceType("resource_slimeEye",-1,lang.items[121]);
         res_Knife_iron = new ResourceType("iron_knife",-1,lang.items[122],ToolProperties._wood_tool_damage,ToolType.SWORD,ToolProperties._titan_tool_durability);
         res_dirt = new ResourceType("resource_dirt",BlockTypes.e_Ground.block_numer,lang.items[123]);
         res_grassDirt = new ResourceType("resource_dirt_with_grass",BlockTypes.e_Grass.block_numer,lang.items[124]);
         res_carrot = new ResourceType("resource_carrot",BlockTypes.e_seeds_carrot.block_numer,lang.items[125]);
         res_carrot.AddEffect(new ResourceEffect(ResourceEffect._e_food,20,0));
         res_obsidianWall = new ResourceType("resource_obsidianWall",BlockTypes.i_ObsidianWall.block_numer,lang.items[126]);
         res_obsidianWallWindow = new ResourceType("resource_obsidianWindowWall",BlockTypes.i_ObsidianWallWindow.block_numer,lang.items[128]);
         res_obsidianFloor = new ResourceType("resource_obsidianFloor",BlockTypes.i_ObsidianFloor.block_numer,lang.items[127]);
         res_flowerBedBlue = new ResourceType("resource_flowerBedBlue",BlockTypes.i_flowerBedBlue.block_numer,lang.items[129]);
         res_flowerBedRed = new ResourceType("resource_flowerBedRed",BlockTypes.i_flowerBedRed.block_numer,lang.items[130]);
         res_carpet = new ResourceType("resource_carpet",BlockTypes.i_Carpet.block_numer,lang.items[131]);
         res_ironDoor = new ResourceType("resource_irondoor",BlockTypes.i_DoorIronHor.block_numer,lang.items[132]);
         res_box = new ResourceType("resource_box",BlockTypes.i_Box.block_numer,lang.items[133]);
         res_barrel = new ResourceType("resource_barrel",BlockTypes.i_Barrel.block_numer,lang.items[134]);
         res_rabbitMeat = new ResourceType("resource_rabbitMeat",-1,lang.items[135],1,null,1,1);
         res_rabbitMeat.AddEffect(new ResourceEffect(ResourceEffect._e_damage,10,0));
         res_rabbitMeat.AddEffect(new ResourceEffect(ResourceEffect._e_food,20,0));
         res_rabbitCookedMeat = new ResourceType("resource_rabbitCoockedMeat",-1,lang.items[136],1,null,1,1);
         res_rabbitCookedMeat.AddEffect(new ResourceEffect(ResourceEffect._e_hp,10,0));
         res_rabbitCookedMeat.AddEffect(new ResourceEffect(ResourceEffect._e_food,40,0));
         res_mushroom_red = new ResourceType("resource_mushr_red",-1,lang.items[159],1,null,1,1);
         res_mushroom_red.AddEffect(new ResourceEffect(ResourceEffect._e_damage,30,0));
         res_mushroom_red.AddEffect(new ResourceEffect(ResourceEffect._e_food,5,0));
         res_mushroom_blue = new ResourceType("resource_mushr_blue",-1,lang.items[160],1,null,1,1);
         res_mushroom_blue.AddEffect(new ResourceEffect(ResourceEffect._e_food,5,0));
         res_mushroom_green = new ResourceType("resource_mushr_green",-1,lang.items[161],1,null,1,1);
         res_mushroom_green.AddEffect(new ResourceEffect(ResourceEffect._e_damage,60,0));
         res_mushroom_wood = new ResourceType("resource_mushr_tree",BlockTypes.e_MushroomTreeS.block_numer,lang.items[162],1,null,1,1);
         res_mushroom_green.AddEffect(new ResourceEffect(ResourceEffect._e_damage,1,0));
         equip_ring_frost = new ResourceType("equip_ring_frost",-1,lang.items[137],0,null,0,0);
         equip_ring_frost._equipmentType = EquipmentType.RING;
         equip_ring_frost._equipmentProperties = new EquipmentProperties();
         equip_ring_frost._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_cold,true,10,10,20,100));
         equip_ring_frost._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,2,50));
         equip_ring_frost._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._dodge,true,20,5,20,30));
         equip_ring_fire = new ResourceType("equip_ring_fire",-1,lang.items[138],0,null,0,0);
         equip_ring_fire._equipmentType = EquipmentType.RING;
         equip_ring_fire._equipmentProperties = new EquipmentProperties();
         equip_ring_fire._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_fire,true,10,10,20,100));
         equip_ring_fire._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,2,50));
         equip_ring_fire._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._critical_chance,true,20,5,25,30));
         equip_ring_poison = new ResourceType("equip_ring_poison",-1,lang.items[139],0,null,0,0);
         equip_ring_poison._equipmentType = EquipmentType.RING;
         equip_ring_poison._equipmentProperties = new EquipmentProperties();
         equip_ring_poison._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_poison,true,10,10,20,100));
         equip_ring_poison._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,1,50));
         equip_ring_dark = new ResourceType("equip_ring_dark",-1,lang.items[140],0,null,0,0);
         equip_ring_dark._equipmentType = EquipmentType.RING;
         equip_ring_dark._equipmentProperties = new EquipmentProperties();
         equip_ring_dark._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_dark,true,10,10,20,100));
         equip_ring_dark._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._critical,true,20,5,20,50));
         equip_ring_dark._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._critical_chance,true,20,5,20,50));
         equip_hat_magic = new ResourceType("equip_hat_magic",-1,lang.items[141],0,null,0,0);
         equip_hat_magic._equipmentType = EquipmentType.HAT;
         equip_hat_magic._equipmentProperties = new EquipmentProperties();
         equip_hat_magic._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,2,100));
         equip_hat_magic._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._dodge,true,20,10,18,50));
         equip_hat_magic._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,2,30));
         equip_armor_magic = new ResourceType("equip_armor_magic",-1,lang.items[142],0,null,0,0);
         equip_armor_magic._equipmentType = EquipmentType.ARMOR;
         equip_armor_magic._equipmentProperties = new EquipmentProperties();
         equip_armor_magic._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,3,100));
         equip_armor_magic._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,3,60));
         equip_armor_magic._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._dodge,true,20,10,25,40));
         equip_armor_titan = new ResourceType("equip_armor_titan",-1,lang.items[143],0,null,0,0);
         equip_armor_titan._equipmentType = EquipmentType.ARMOR;
         equip_armor_titan._equipmentProperties = new EquipmentProperties();
         equip_armor_titan._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,false,2,2,2,100));
         equip_armor_gold = new ResourceType("equip_armor_gold",-1,lang.items[144],0,null,0,0);
         equip_armor_gold._equipmentType = EquipmentType.ARMOR;
         equip_armor_gold._equipmentProperties = new EquipmentProperties();
         equip_armor_gold._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,false,3,3,3,100));
         equip_armor_iron = new ResourceType("equip_armor_iron",-1,lang.items[145],0,null,0,0);
         equip_armor_iron._equipmentType = EquipmentType.ARMOR;
         equip_armor_iron._equipmentProperties = new EquipmentProperties();
         equip_armor_iron._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,false,1,1,1,100));
         equip_hat_iron = new ResourceType("equip_hat_iron",-1,lang.items[146],0,null,0,0);
         equip_hat_iron._equipmentType = EquipmentType.HAT;
         equip_hat_iron._equipmentProperties = new EquipmentProperties();
         equip_hat_iron._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,false,1,1,1,100));
         equip_hat_titan = new ResourceType("equip_hat_titan",-1,lang.items[147],0,null,0,0);
         equip_hat_titan._equipmentType = EquipmentType.HAT;
         equip_hat_titan._equipmentProperties = new EquipmentProperties();
         equip_hat_titan._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,false,2,2,2,100));
         equip_hat_gold = new ResourceType("equip_hat_gold",-1,lang.items[148],0,null,0,0);
         equip_hat_gold._equipmentType = EquipmentType.HAT;
         equip_hat_gold._equipmentProperties = new EquipmentProperties();
         equip_hat_gold._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,false,3,3,3,100));
         equip_hat_lich = new ResourceType("equip_hat_lich",-1,lang.items[156],0,null,0,0);
         equip_hat_lich._equipmentType = EquipmentType.HAT;
         equip_hat_lich._equipmentProperties = new EquipmentProperties();
         equip_hat_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,1,100));
         equip_hat_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,1,100));
         equip_hat_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_cold,true,10,10,20,80));
         equip_hat_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_fire,true,10,10,20,80));
         equip_hat_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_poison,true,10,10,20,80));
         equip_robe_lich = new ResourceType("equip_robe_lich",-1,lang.items[157],0,null,0,0);
         equip_robe_lich._equipmentType = EquipmentType.ARMOR;
         equip_robe_lich._equipmentProperties = new EquipmentProperties();
         equip_robe_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,2,3,100));
         equip_robe_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,2,50));
         equip_robe_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._dodge,true,20,15,35,50));
         equip_robe_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_cold,true,10,10,20,80));
         equip_robe_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_fire,true,10,10,20,80));
         equip_ring_lich = new ResourceType("equip_ring_lich",-1,lang.items[158],0,null,0,0);
         equip_ring_lich._equipmentType = EquipmentType.RING;
         equip_ring_lich._equipmentProperties = new EquipmentProperties();
         equip_ring_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_dark,true,10,10,20,100));
         equip_ring_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._damage,true,1,1,2,100));
         equip_ring_lich._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,1,100));
         resource_bone = new ResourceType("resource_bone",-1,lang.items[163]);
         resource_potato = new ResourceType("resource_potato",BlockTypes.e_seeds_potato.block_numer,lang.items[164]);
         resource_potato.AddEffect(new ResourceEffect(ResourceEffect._e_hp,3,0));
         resource_potato.AddEffect(new ResourceEffect(ResourceEffect._e_food,5,0));
         resource_worm = new ResourceType("resource_worm",BlockTypes.e_Water.block_numer,lang.items[165]);
         resource_salat = new ResourceType("resource_salat",BlockTypes.e_seeds_latuk.block_numer,lang.items[166]);
         resource_salat.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         resource_salat.AddEffect(new ResourceEffect(ResourceEffect._e_food,10,0));
         resource_corn = new ResourceType("resource_corn",BlockTypes.e_seeds_corn.block_numer,lang.items[167]);
         resource_corn.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         resource_corn.AddEffect(new ResourceEffect(ResourceEffect._e_food,20,0));
         resource_krabMeat = new ResourceType("resource_krabMeat",-1,lang.items[168]);
         resource_krabMeat.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         resource_krabMeat.AddEffect(new ResourceEffect(ResourceEffect._e_food,10,0));
         resource_chikenCoocked = new ResourceType("resource_chikenCoocked",-1,lang.items[169]);
         resource_chikenCoocked.AddEffect(new ResourceEffect(ResourceEffect._e_hp,10,0));
         resource_chikenCoocked.AddEffect(new ResourceEffect(ResourceEffect._e_food,40,0));
         resource_bridge = new ResourceType("resource_bridge",BlockTypes.i_Bridge.block_numer,lang.items[170]);
         resource_chiken = new ResourceType("resource_chiken",-1,lang.items[171]);
         resource_chiken.AddEffect(new ResourceEffect(ResourceEffect._e_food,20,0));
         resource_chiken.AddEffect(new ResourceEffect(ResourceEffect._e_hp,10,0));
         resource_egg = new ResourceType("resource_egg",-1,lang.items[172]);
         resource_egg.AddEffect(new ResourceEffect(ResourceEffect._e_food,15,0));
         resource_egg.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         resource_potatoCoocked = new ResourceType("resource_potatoCoocked",-1,lang.items[173]);
         resource_potatoCoocked.AddEffect(new ResourceEffect(ResourceEffect._e_hp,6,0));
         resource_potatoCoocked.AddEffect(new ResourceEffect(ResourceEffect._e_food,8,0));
         resource_dish_cornSalat = new ResourceType("resource_dish_cornSalat",-1,lang.items[174]);
         resource_dish_cornSalat.AddEffect(new ResourceEffect(ResourceEffect._e_hp,60,0));
         resource_dish_cornSalat.AddEffect(new ResourceEffect(ResourceEffect._e_food,100,0));
         resource_dish_potatoChiken = new ResourceType("resource_dish_potatoChiken",-1,lang.items[175]);
         resource_dish_potatoChiken.AddEffect(new ResourceEffect(ResourceEffect._e_hp,60,0));
         resource_dish_potatoChiken.AddEffect(new ResourceEffect(ResourceEffect._e_food,100,0));
         resource_dish_potatoMeat = new ResourceType("resource_dish_potatoMeat",-1,lang.items[176]);
         resource_dish_potatoMeat.AddEffect(new ResourceEffect(ResourceEffect._e_hp,50,0));
         resource_dish_potatoMeat.AddEffect(new ResourceEffect(ResourceEffect._e_food,100,0));
         resource_dish_eggMushr = new ResourceType("resource_dish_eggMushr",-1,lang.items[177]);
         resource_dish_eggMushr.AddEffect(new ResourceEffect(ResourceEffect._e_hp,40,0));
         resource_dish_eggMushr.AddEffect(new ResourceEffect(ResourceEffect._e_food,100,0));
         resource_dish_eggBecon = new ResourceType("resource_dish_eggBecon",-1,lang.items[178]);
         resource_dish_eggBecon.AddEffect(new ResourceEffect(ResourceEffect._e_hp,40,0));
         resource_dish_eggBecon.AddEffect(new ResourceEffect(ResourceEffect._e_food,100,0));
         resource_dish_potatoMushr = new ResourceType("resource_dish_potatoMushr",-1,lang.items[179]);
         resource_dish_potatoMushr.AddEffect(new ResourceEffect(ResourceEffect._e_hp,30,0));
         resource_dish_potatoMushr.AddEffect(new ResourceEffect(ResourceEffect._e_food,70,0));
         resource_dish_chickenApple = new ResourceType("resource_dish_chickenApple",-1,lang.items[180]);
         resource_dish_chickenApple.AddEffect(new ResourceEffect(ResourceEffect._e_hp,45,0));
         resource_dish_chickenApple.AddEffect(new ResourceEffect(ResourceEffect._e_food,100,0));
         resource_dish_eggs = new ResourceType("resource_dish_eggs",-1,lang.items[181]);
         resource_dish_eggs.AddEffect(new ResourceEffect(ResourceEffect._e_food,40,0));
         resource_dish_eggs.AddEffect(new ResourceEffect(ResourceEffect._e_hp,15,0));
         tool_watercan_iron = new ResourceType("tool_watercan_iron",-1,lang.items[182],ToolProperties._iron_tool_damage,ToolType.WATERCAN,6);
         tool_watercan_iron._unbreakble = true;
         resource_coop = new ResourceType("resource_coop",BlockTypes.i_coop.block_numer,lang.items[183]);
         treasure_umbrela = new ResourceType("treasure_umbrela",-1,lang.items[184]);
         treasure_umbrela._treasure = true;
         treasure_flashdrive = new ResourceType("treasure_flashdrive",-1,lang.items[185]);
         treasure_flashdrive._treasure = true;
         treasure_ipot = new ResourceType("treasure_ipot",-1,lang.items[186]);
         treasure_ipot._treasure = true;
         treasure_tuki = new ResourceType("treasure_tuki",-1,lang.items[187]);
         treasure_tuki._treasure = true;
         treasure_gamebot = new ResourceType("treasure_gamebot",-1,lang.items[188]);
         treasure_gamebot._treasure = true;
         treasure_duck = new ResourceType("treasure_duck",-1,lang.items[189]);
         treasure_duck._treasure = true;
         treasure_burger = new ResourceType("treasure_burger",-1,lang.items[190]);
         treasure_burger._treasure = true;
         treasure_gypnofrog = new ResourceType("treasure_gypnofrog",-1,lang.items[191]);
         treasure_gypnofrog._treasure = true;
         treasure_dollar = new ResourceType("treasure_dollar",-1,lang.items[192]);
         treasure_dollar._treasure = true;
         treasure_ruble = new ResourceType("treasure_ruble",-1,lang.items[193]);
         treasure_ruble._treasure = true;
         treasure_yena = new ResourceType("treasure_yena",-1,lang.items[194]);
         treasure_yena._treasure = true;
         treasure_gral = new ResourceType("treasure_gral",-1,lang.items[195]);
         treasure_gral._treasure = true;
         treasure_candlech = new ResourceType("treasure_candlech",-1,lang.items[196]);
         treasure_candlech._treasure = true;
         treasure_addidbot = new ResourceType("treasure_addidbot",-1,lang.items[197]);
         treasure_addidbot._treasure = true;
         treasure_diamond = new ResourceType("treasure_diamond",-1,lang.items[198]);
         treasure_diamond._treasure = true;
         treasure_ball = new ResourceType("treasure_ball",-1,lang.items[199]);
         treasure_ball._treasure = true;
         treasure_lego = new ResourceType("treasure_lego",-1,lang.items[200]);
         treasure_lego._treasure = true;
         resource_compass = new ResourceType("resource_compass",-1,lang.items[201]);
         resource_map = new ResourceType("resource_map",-1,lang.items[202]);
         tool_watercan_gold = new ResourceType("tool_watercan_gold",-1,lang.items[203],ToolProperties._obsidian_tool_damage,ToolType.WATERCAN,10);
         tool_watercan_gold._unbreakble = true;
         tool_watercan_titan = new ResourceType("tool_watercan_titan",-1,lang.items[204],ToolProperties._titan_tool_damage,ToolType.WATERCAN,8);
         tool_watercan_titan._unbreakble = true;
         tool_bow_elder = new ResourceType("tool_bow_elder",-1,lang.items[205],ToolProperties._obsidian_tool_damage,ToolType.BOW,450);
         tool_bow_bone = new ResourceType("tool_bow_bone",-1,lang.items[206],ToolProperties._iron_tool_damage,ToolType.BOW,250);
         tool_bow_wood = new ResourceType("tool_bow_wood",-1,lang.items[207],ToolProperties._wood_tool_damage,ToolType.BOW,120);
         resource_feather = new ResourceType("resource_feather",-1,lang.items[208]);
         resource_old_wood = new ResourceType("resource_old_wood",-1,lang.items[209]);
         resource_spider_part = new ResourceType("resource_spider_part",-1,lang.items[210]);
         armor_spider = new ResourceType("armor_spider",-1,lang.items[211],0,null,0,0);
         armor_spider._equipmentType = EquipmentType.ARMOR;
         armor_spider._equipmentProperties = new EquipmentProperties();
         armor_spider._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,2,3,100));
         armor_spider._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._dodge,true,20,30,35,100));
         armor_spider._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_poison,true,10,15,25,70));
         armor_spider._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_dark,true,10,15,25,70));
         helm_noordi = new ResourceType("helm_noordi",-1,lang.items[212],0,null,0,0);
         helm_noordi._equipmentType = EquipmentType.HAT;
         helm_noordi._equipmentProperties = new EquipmentProperties();
         helm_noordi._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,2,100));
         helm_noordi._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_cold,true,20,25,30,100));
         helm_noordi._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._critical_chance,true,10,15,25,70));
         resource_eti_claw = new ResourceType("resource_eti_claw",-1,lang.items[213]);
         resource_leaf_forest = new ResourceType("resource_leaf_forest",-1,lang.items[214]);
         resource_arrow_iron = new ResourceType("resource_arrow_iron",-1,lang.items[215]);
         resource_arrow_iron._damage = 4;
         resource_arrow_iron._isBullet = true;
         resource_arrow_bone = new ResourceType("resource_arrow_bone",-1,lang.items[216]);
         resource_arrow_bone._damage = 3;
         resource_arrow_bone._isBullet = true;
         resource_arrow_wood = new ResourceType("resource_arrow_wood",-1,lang.items[217]);
         resource_arrow_wood._damage = 2;
         resource_arrow_wood._isBullet = true;
         resource_ring_goblin_wood = new ResourceType("resource_ring_goblin_wood",-1,lang.items[218],0,null,0,0);
         resource_ring_goblin_wood._equipmentType = EquipmentType.RING;
         resource_ring_goblin_wood._equipmentProperties = new EquipmentProperties();
         resource_ring_goblin_wood._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,1,100));
         resource_ring_goblin_wood._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_poison,true,10,15,20,100));
         resource_ring_goblin_wood._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,1,50));
         resource_heml_goblin_wood = new ResourceType("resource_heml_goblin_wood",-1,lang.items[219],0,null,0,0);
         resource_heml_goblin_wood._equipmentType = EquipmentType.HAT;
         resource_heml_goblin_wood._equipmentProperties = new EquipmentProperties();
         resource_heml_goblin_wood._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._magic_armor,true,1,1,2,100));
         resource_heml_goblin_wood._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._dodge,true,20,10,18,80));
         resource_heml_goblin_wood._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,true,1,1,1,50));
         resource_heml_goblin_wood._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._resist_poison,true,10,5,10,80));
         resource_spider_web = new ResourceType("resource_spider_web",-1,lang.items[220]);
         treasure_spider = new ResourceType("treasure_spider",-1,lang.items[222]);
         treasure_spider._treasure = true;
         treasure_leaf = new ResourceType("treasure_leaf",-1,lang.items[223]);
         treasure_leaf._treasure = true;
         resource_spider_silk = new ResourceType("resource_spider_silk",-1,lang.items[221]);
         tool_pickaxeOfGod = new ResourceType("tool_pickaxeofgod",-1,"Pickaxe of Gods",ToolProperties._magma_tool_damage + 1000,ToolType.PICKAXE,ToolProperties._magma_tool_durability + 10000);
         tool_pickaxeMithril = new ResourceType("tool_pickaxeofgod",-1,lang.items[225],ToolProperties._mithril_tool_damage,ToolType.PICKAXE,ToolProperties._mithril_tool_durability);
         tool_shovelMithril = new ResourceType("tool_shovelMithril",-1,lang.items[228],ToolProperties._mithril_tool_damage,ToolType.SHOVEL,ToolProperties._mithril_tool_durability / 2);
         tool_AxeMithril = new ResourceType("tool_axeMithril",-1,lang.items[227],ToolProperties._mithril_tool_damage,ToolType.AXE,ToolProperties._mithril_tool_durability);
         tool_swordMithril = new ResourceType("tool_swordMithril",-1,lang.items[226],ToolProperties._mithril_tool_damage,ToolType.SWORD,ToolProperties._mithril_tool_durability);
         resource_Mithril = new ResourceType("resource_oreMithril",-1,lang.items[229]);
         resource_Mithril_ingot = new ResourceType("resource_ingotMithril",-1,lang.items[230]);
         armor_Mithril = new ResourceType("resource_MithrilArmor",-1,lang.items[224],0,null,0,0);
         armor_Mithril._equipmentType = EquipmentType.ARMOR;
         armor_Mithril._equipmentProperties = new EquipmentProperties();
         armor_Mithril._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._armor,false,3,3,3,100));
         armor_Mithril._equipmentProperties.AddProperty(new EquipmentProperty(EquipmentProperties._dodge,false,15,10,15,100));
         resource_pumpkin = new ResourceType("resource_pumpkin",-1,lang.items[231]);
         resource_hwpumpkin = new ResourceType("resource_hwpumpkin",BlockTypes.i_pumkin_hw.block_numer,lang.items[232]);
         resource_hwpumpkin._light = 4294950656;
         resource_fir_brench = new ResourceType("resource_fir_brench",-1,lang.items[233]);
         resource_fir_ne = new ResourceType("resource_fir_ne",BlockTypes.i_nefirtree.block_numer,lang.items[234]);
         resource_supercrystal = new ResourceType("resource_supercrystal",-1,lang.items[235]);
         resource_supercrystal._light = 4294967295;
         resource_nestick = new ResourceType("resource_nestick",BlockTypes.i_nestick.block_numer,lang.items[236]);
         resource_nestick.AddEffect(new ResourceEffect(ResourceEffect._e_food,20,0));
         resource_nestick.AddEffect(new ResourceEffect(ResourceEffect._e_hp,5,0));
         resource_bluetorch = new ResourceType("resource_bluetorch",BlockTypes.i_blue_torch.block_numer,lang.items[237]);
         resource_bluetorch._light = 4278227199;
         resource_redtorch = new ResourceType("resource_redtorch",BlockTypes.i_red_torch.block_numer,lang.items[238]);
         resource_redtorch._light = 4294901760;
         resource_blueredtorch = new ResourceType("resource_blueredtorch",BlockTypes.i_redblue_torch.block_numer,lang.items[239]);
         resource_blueredtorch._light = 4294967295;
         resource_necro_sword = new ResourceType("resource_necro_sword",-1,lang.items[240],ToolProperties._mithril_tool_damage,ToolType.SWORD,ToolProperties._wood_tool_durability);
         resource_necro_sword._light = 4292739327;
         resource_hellblade = new ResourceType("resource_hellblade",-1,lang.items[241],ToolProperties._mithril_tool_damage,ToolType.SWORD,ToolProperties._iron_tool_durability);
         resource_hellblade._light = 4294930944;
         AllTreasuresTypes = new Vector.<ResourceType>();
         for each(_loc1_ in AllResourceTypes)
         {
            if(_loc1_._treasure)
            {
               AllTreasuresTypes.push(_loc1_);
            }
         }
         BlockTypes.FillWithResource();
         Doors.Init();
         Fences.Init();
      }
      
      public static function TreasuresFoundCount() : int
      {
         var _loc2_:ResourceType = null;
         if(AllTreasuresTypes == null)
         {
            return 0;
         }
         var _loc1_:int = 0;
         for each(_loc2_ in AllTreasuresTypes)
         {
            if(_loc2_._treasure_founded == true)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public static function ResetTreasures() : void
      {
         var _loc1_:ResourceType = null;
         if(AllTreasuresTypes == null)
         {
            return;
         }
         for each(_loc1_ in AllTreasuresTypes)
         {
            _loc1_._treasure_founded = false;
         }
      }
      
      public static function SaveTreasures() : Vector.<int>
      {
         var _loc2_:ResourceType = null;
         var _loc1_:Vector.<int> = new Vector.<int>();
         for each(_loc2_ in AllTreasuresTypes)
         {
            if(_loc2_._treasure_founded)
            {
               _loc1_.push(1);
            }
            else
            {
               _loc1_.push(0);
            }
         }
         return _loc1_;
      }
      
      public static function LoadTreasures(param1:Vector.<int>) : void
      {
         ResetTreasures();
         var _loc2_:int = int(param1.length);
         var _loc3_:int = int(AllTreasuresTypes.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_ && _loc4_ < _loc3_)
         {
            if(param1[int(_loc4_)] == 1)
            {
               AllTreasuresTypes[int(_loc4_)]._treasure_founded = true;
            }
            else
            {
               AllTreasuresTypes[int(_loc4_)]._treasure_founded = false;
            }
            _loc4_++;
         }
      }
      
      public static function CheckCanDropTreasure(param1:ResourceType) : Boolean
      {
         if(param1._treasure_founded == false)
         {
            if(Rndm.integer(0,100) <= param1._treasure_chance)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function GetResourceType(param1:int) : ResourceType
      {
         var _loc2_:ResourceType = null;
         for each(_loc2_ in AllResourceTypes)
         {
            if(_loc2_._id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

