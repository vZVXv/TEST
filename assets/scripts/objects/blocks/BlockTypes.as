package objects.blocks
{
   import flash.utils.Dictionary;
   import objects.blockwatchers.BlockWatcherTypes;
   import objects.resources.ResourceGroup;
   import objects.resources.ResourceTypes;
   import objects.resources.ToolProperties;
   import objects.resources.ToolType;
   import system.Rndm;
   
   public class BlockTypes
   {
      
      public static var e_None:Block;
      
      public static var e_Water:Block;
      
      public static var e_Water_deep:Block;
      
      public static var e_Water_shadow_up:Block;
      
      public static var e_Stonepieces:Block;
      
      public static var e_Stone:Block;
      
      public static var i_Stone_wall:Block;
      
      public static var i_Stone_floor:Block;
      
      public static var e_StoneCoal:Block;
      
      public static var e_StoneIron:Block;
      
      public static var e_StoneTitan:Block;
      
      public static var e_StoneObsidian:Block;
      
      public static var e_Stone_half:Block;
      
      public static var e_Ground:Block;
      
      public static var e_Grass:Block;
      
      public static var e_Tree_ground:Block;
      
      public static var e_TreeM_ground:Block;
      
      public static var e_TreeS_ground:Block;
      
      public static var e_Tree_grass:Block;
      
      public static var e_TreeM_grass:Block;
      
      public static var e_TreeS_grass:Block;
      
      public static var e_Tree_sand:Block;
      
      public static var e_TreeM_sand:Block;
      
      public static var e_TreeS_sand:Block;
      
      public static var e_Strub_grass:Block;
      
      public static var e_Sand:Block;
      
      public static var e_Sand_half:Block;
      
      public static var e_sand_cactus:Block;
      
      public static var e_sand_decor:Block;
      
      public static var e_Grass_tuft:Block;
      
      public static var e_WaterDecor:Block;
      
      public static var e_BerriesStrub:Block;
      
      public static var e_BerriesStrubNoBerries:Block;
      
      public static var e_BerriesStrubYoung:Block;
      
      public static var i_DoorHor:Block;
      
      public static var i_DoorHorOpened:Block;
      
      public static var i_DoorVert:Block;
      
      public static var i_DoorVertOpened:Block;
      
      public static var i_FenceDoorHor:Block;
      
      public static var i_FenceDoorHorOpened:Block;
      
      public static var i_FenceDoorVert:Block;
      
      public static var i_FenceDoorVertOpened:Block;
      
      public static var i_FenceUpLeft:Block;
      
      public static var i_FenceUpRight:Block;
      
      public static var i_FenceDownLeft:Block;
      
      public static var i_FenceDownRight:Block;
      
      public static var i_FenceHor:Block;
      
      public static var i_FenceVert:Block;
      
      public static var i_WoodWall:Block;
      
      public static var i_WoodFloor:Block;
      
      public static var i_Workbench:Block;
      
      public static var i_Stove:Block;
      
      public static var i_Soil:Block;
      
      public static var i_Wheat3:Block;
      
      public static var i_Wheat1:Block;
      
      public static var i_Campfire:Block;
      
      public static var i_CampfireTribe:Block;
      
      public static var i_Chest:Block;
      
      public static var i_CampfireStones:Block;
      
      public static var e_FlowerRed:Block;
      
      public static var e_FlowerBlue:Block;
      
      public static var e_Mushrooms:Block;
      
      public static var i_Wheat2:Block;
      
      public static var e_BeeHive:Block;
      
      public static var i_WoodPalmWall:Block;
      
      public static var i_WoodPalmFloor:Block;
      
      public static var i_WoodWallWindow:Block;
      
      public static var i_Bed:Block;
      
      public static var i_Cratch:Block;
      
      public static var i_Fence:Block;
      
      public static var i_StoneWallWindow:Block;
      
      public static var i_BookShelf:Block;
      
      public static var i_Stool:Block;
      
      public static var i_Table:Block;
      
      public static var i_WoodPalWallWindow:Block;
      
      public static var i_Bed_simple:Block;
      
      public static var i_LampSimple:Block;
      
      public static var i_TorchLight:Block;
      
      public static var i_Anvil:Block;
      
      public static var i_Alchemytable:Block;
      
      public static var e_Papirus_M:Block;
      
      public static var e_Papirus_S:Block;
      
      public static var e_lava:Block;
      
      public static var e_darkTerrain:Block;
      
      public static var e_darkTerrainStone:Block;
      
      public static var e_darkTerrainStoneUNBREAKABLE:Block;
      
      public static var e_darkTerrainStone_lava:Block;
      
      public static var e_CrystalRed:Block;
      
      public static var e_CrystalBlue:Block;
      
      public static var e_DarkChest:Block;
      
      public static var i_Carrot1:Block;
      
      public static var i_Carrot2:Block;
      
      public static var i_Carrot3:Block;
      
      public static var i_ObsidianWall:Block;
      
      public static var i_ObsidianFloor:Block;
      
      public static var i_ObsidianWallWindow:Block;
      
      public static var i_flowerBedBlue:Block;
      
      public static var i_flowerBedRed:Block;
      
      public static var i_Carpet:Block;
      
      public static var i_DoorIronHor:Block;
      
      public static var i_DoorIronHorOpened:Block;
      
      public static var i_DoorIronVert:Block;
      
      public static var i_DoorIronVertOpened:Block;
      
      public static var i_Box:Block;
      
      public static var i_Barrel:Block;
      
      public static var i_StoneDropped:Block;
      
      public static var i_GiftBox1:Block;
      
      public static var e_DarkChestUnderground:Block;
      
      public static var e_underground_enter:Block;
      
      public static var e_underground_exit:Block;
      
      public static var e_underground_enter_roped:Block;
      
      public static var e_darkTerrainDecored:Block;
      
      public static var e_MushroomRed:Block;
      
      public static var e_MushroomBlue:Block;
      
      public static var e_MushroomGreen:Block;
      
      public static var e_MushroomTree:Block;
      
      public static var e_MushroomTreeS:Block;
      
      public static var e_MushroomTreeM:Block;
      
      public static var e_snow_ground:Block;
      
      public static var e_ice_shadow:Block;
      
      public static var e_ice:Block;
      
      public static var e_stone_snowed:Block;
      
      public static var e_decor_stone_snowed:Block;
      
      public static var e_iceTree:Block;
      
      public static var i_Bridge:Block;
      
      public static var e_Bottle:Block;
      
      public static var e_Corn_s:Block;
      
      public static var e_Corn_m:Block;
      
      public static var e_Corn_x:Block;
      
      public static var e_Potato_s:Block;
      
      public static var e_Potato_m:Block;
      
      public static var e_Potato_x:Block;
      
      public static var e_Latuk_s:Block;
      
      public static var e_Latuk_m:Block;
      
      public static var e_Latuk_x:Block;
      
      public static var e_seeds_corn:Block;
      
      public static var e_seeds_carrot:Block;
      
      public static var e_seeds_latuk:Block;
      
      public static var e_seeds_wheat:Block;
      
      public static var e_seeds_potato:Block;
      
      public static var i_coop:Block;
      
      public static var e_spider_ground:Block;
      
      public static var e_spider_Stone:Block;
      
      public static var e_spider_ground_decor:Block;
      
      public static var e_spider_stone_mithril:Block;
      
      public static var i_nefirtree:Block;
      
      public static var i_nestick:Block;
      
      public static var e_pumkin:Block;
      
      public static var i_pumkin_hw:Block;
      
      public static var i_red_torch:Block;
      
      public static var i_blue_torch:Block;
      
      public static var i_redblue_torch:Block;
      
      public static var blockPattern:Block;
      
      public static var AllBlockTypes:Vector.<Block>;
      
      public static var SpritesCoverCell:Dictionary;
      
      private static var chestUnder_resources:Vector.<ResourceGroup>;
      
      private static var gift1_resources:Vector.<ResourceGroup>;
      
      private static var TilesChache:Vector.<Tile>;
      
      public static var inited:Boolean = false;
      
      private static var chache_size:int = 9000;
      
      private static var chache_elements:int = 0;
      
      public function BlockTypes()
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super();
         if(inited)
         {
            return;
         }
         AllBlockTypes = new Vector.<Block>();
         SpritesCoverCell = new Dictionary();
         e_None = new Block(Vector.<String>(["none"]),1,false);
         e_Water = new Block(Vector.<String>(["e_water_simple"]),1,false);
         e_Water._type_floor = Block._type_water;
         e_Water_deep = new Block(Vector.<String>(["e_water_deep"]),1,false);
         e_Water_shadow_up = new Block(Vector.<String>(["e_water_shadow_up"]),1,false);
         e_Water_shadow_up._type_floor = Block._type_water;
         e_WaterDecor = new Block(Vector.<String>(["e_water_decor","e_water_stone"]),3,false,e_Water.block_numer,true,ToolProperties._wood_tool_damage,ToolType.SHOVEL);
         e_Ground = new Block(Vector.<String>(["e_ground_simple","e_groundgrass1","e_groundgrass2","e_groundstones"]),1,true);
         e_Ground._type_floor = Block._type_sand;
         e_Stonepieces = new Block(Vector.<String>(["e_groundstone1","e_groundstone2","e_groundstone3"]),2,true,e_Ground.block_numer);
         e_Stonepieces._type_floor = Block._type_stone;
         e_Stone = new Block(Vector.<String>(["e_stone_simple"]),16,false,e_Stonepieces.block_numer,false,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         e_Stone._type_floor = Block._type_stone;
         e_Stone_half = new Block(Vector.<String>(["e_stone_half"]),12,false,e_Stonepieces.block_numer,true,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         e_StoneCoal = new Block(Vector.<String>(["e_stone_coal"]),22,false,e_Stonepieces.block_numer,false,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         e_StoneIron = new Block(Vector.<String>(["e_stone_iron"]),22,false,e_Stonepieces.block_numer,false,ToolProperties._stone_tool_damage,ToolType.PICKAXE);
         e_Tree_ground = new Block(Vector.<String>(["e_tree1","e_tree2","e_tree3","e_tree4","e_tree5"]),16,false,e_Ground.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.AXE);
         e_Sand = new Block(Vector.<String>(["e_sand_simple1"]),1,true);
         e_Sand._type_floor = Block._type_sand;
         e_Sand_half = new Block(Vector.<String>(["e_sand_half"]),8,false,e_Sand.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Grass = new Block(Vector.<String>(["e_grass_simple","e_grass_alt","e_grass_simple","e_grass_alt","e_grass_flower"]),1,true,e_Ground.block_numer);
         e_Grass._type_floor = Block._type_grass;
         e_Tree_grass = new Block(Vector.<String>(["e_tree8","e_tree7"]),16,false,e_Grass.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.AXE);
         e_Strub_grass = new Block(Vector.<String>(["e_grass_strub","e_grass_strb"]),5,false,e_Grass.block_numer,true);
         e_Grass_tuft = new Block(Vector.<String>(["e_grass_tuft"]),4,false,e_Ground.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_FlowerRed = new Block(Vector.<String>(["e_redflower"]),2,false,e_Grass.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_FlowerBlue = new Block(Vector.<String>(["e_blueflower"]),2,false,e_Grass.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Mushrooms = new Block(Vector.<String>(["e_mushrooms"]),2,false,e_Grass.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Tree_sand = new Block(Vector.<String>(["e_palm1","e_palm2"]),16,false,e_Sand.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.AXE);
         e_sand_cactus = new Block(Vector.<String>(["e_sand_cactus1"]),5,false,e_Sand.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.AXE);
         e_sand_decor = new Block(Vector.<String>(["e_sand_simple3","e_sand_simple2"]),1,true,e_Sand.block_numer);
         i_DoorHor = new Block(Vector.<String>(["i_door_down"]),9,false,-1,false,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_DoorHorOpened = new Block(Vector.<String>(["i_dooropen_down"]),9,true,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_DoorVert = new Block(Vector.<String>(["i_dooropen_down"]),9,false,-1,false,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_DoorVertOpened = new Block(Vector.<String>(["i_door_down"]),9,true,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_WoodFloor = new Block(Vector.<String>(["i_woodfloor"]),1,true);
         i_WoodFloor._type_floor = Block._type_wood;
         i_WoodPalmFloor = new Block(Vector.<String>(["i_floorpalmwood"]),1,true);
         i_WoodPalmFloor._type_floor = Block._type_wood;
         i_Stone_floor = new Block(Vector.<String>(["i_stone_floor"]),1,true);
         i_Stone_floor._type_floor = Block._type_stone;
         i_WoodWall = new Block(Vector.<String>(["i_woodwall"]),16,false,i_WoodFloor.block_numer,false,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_WoodPalmWall = new Block(Vector.<String>(["i_wallpalmwood"]),12,false,i_WoodFloor.block_numer,false,ToolProperties._wood_tool_damage,ToolType.AXE);
         i_Stone_wall = new Block(Vector.<String>(["i_stone_wall"]),22,false,e_Stonepieces.block_numer,false,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         i_WoodWallWindow = new Block(Vector.<String>(["i_wallwindowwood"]),16,false,i_WoodFloor.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_WoodPalWallWindow = new Block(Vector.<String>(["i_wallpalmwindowwood"]),12,false,i_WoodFloor.block_numer,true,ToolProperties._wood_tool_damage,ToolType.AXE);
         i_StoneWallWindow = new Block(Vector.<String>(["i_stonewindowwall"]),22,false,e_Stonepieces.block_numer,true,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         i_Workbench = new Block(Vector.<String>(["i_workbench"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Alchemytable = new Block(Vector.<String>(["i_alchemytable"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Bed = new Block(Vector.<String>(["i_bed"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Bed_simple = new Block(Vector.<String>(["i_simple_bed"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_BookShelf = new Block(Vector.<String>(["i_bookshelf"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Stool = new Block(Vector.<String>(["i_stool"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Table = new Block(Vector.<String>(["i_table"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Anvil = new Block(Vector.<String>(["i_anvil"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Cratch = new Block(Vector.<String>(["i_cratch"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Fence = new Block(Vector.<String>(["i_fence"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Stove = new Block(Vector.<String>(["i_stove"]),1,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Soil = new Block(Vector.<String>(["i_soil"]),1,true);
         i_Soil._type_floor = Block._type_sand;
         i_Wheat3 = new Block(Vector.<String>(["i_wheat3"]),1,false,-1,true,ToolProperties._not_a_tool_damage);
         i_Wheat2 = new Block(Vector.<String>(["i_wheat2"]),1,false,-1,true,ToolProperties._not_a_tool_damage);
         i_Wheat1 = new Block(Vector.<String>(["i_wheat1"]),1,false,-1);
         i_Wheat1._type_floor = Block._type_sand;
         i_Campfire = new Block(Vector.<String>(["i_campfire"]),22,false);
         i_LampSimple = new Block(Vector.<String>(["i_simple_lamp"]),10,false);
         i_TorchLight = new Block(Vector.<String>(["i_torch_light"]),4,false);
         i_CampfireStones = new Block(Vector.<String>(["i_stonecamp"]),22,false);
         e_StoneTitan = new Block(Vector.<String>(["e_stone_titan"]),22,false,e_Stonepieces.block_numer,false,ToolProperties._iron_tool_damage,ToolType.PICKAXE);
         e_StoneObsidian = new Block(Vector.<String>(["e_stone_obsidian"]),22,false,e_Stonepieces.block_numer,false,ToolProperties._titan_tool_damage,ToolType.PICKAXE);
         e_BeeHive = new Block(Vector.<String>(["e_beehive"]),4,false,e_Ground.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_TreeS_ground = new Block(Vector.<String>(["e_tree_ground_s"]),5,false,e_Ground.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_TreeM_ground = new Block(Vector.<String>(["e_tree_ground_m"]),12,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.AXE);
         e_TreeS_sand = new Block(Vector.<String>(["e_palm_s"]),5,false,e_Sand.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_TreeM_sand = new Block(Vector.<String>(["e_palm_m"]),12,false,e_Sand.block_numer,true,ToolProperties._wood_tool_damage,ToolType.AXE);
         e_TreeS_grass = new Block(Vector.<String>(["e_tree_grass_s"]),5,false,e_Grass.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_TreeM_grass = new Block(Vector.<String>(["e_tree_grass_m"]),12,false,e_Grass.block_numer,true,ToolProperties._wood_tool_damage,ToolType.AXE);
         i_Chest = new Block(Vector.<String>(["i_chest"]),6,false,i_WoodFloor.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         e_BerriesStrubNoBerries = new Block(Vector.<String>(["e_noberries_strub"]),5,false,e_Grass.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_BerriesStrub = new Block(Vector.<String>(["e_berries_strub"]),5,false,e_BerriesStrubNoBerries.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_BerriesStrubYoung = new Block(Vector.<String>(["e_youngberries_strub"]),5,false,e_Grass.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Papirus_S = new Block(Vector.<String>(["e_papirus_s"]),16,false,e_Water.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Papirus_S.isInWater = true;
         e_Papirus_M = new Block(Vector.<String>(["e_papirus_m"]),5,false,e_Water.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         blockPattern = new Block(Vector.<String>(["i_campfire"]),3,true,i_Soil.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.HAMMER);
         i_FenceDoorHor = new Block(Vector.<String>(["i_fence_door_hor_closed"]),9,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceDoorHorOpened = new Block(Vector.<String>(["i_fence_door_hor_open"]),9,true,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceDoorVert = new Block(Vector.<String>(["i_fence_door_vert_closed"]),9,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceDoorVertOpened = new Block(Vector.<String>(["i_fence_door_vert_opened"]),9,true,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceUpLeft = new Block(Vector.<String>(["i_fence_up_left"]),6,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceUpRight = new Block(Vector.<String>(["i_fence_up_right"]),6,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceDownLeft = new Block(Vector.<String>(["i_fence_down_left"]),6,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceDownRight = new Block(Vector.<String>(["i_fence_down_right"]),6,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceHor = new Block(Vector.<String>(["i_fence_mid"]),6,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_FenceVert = new Block(Vector.<String>(["i_fence_vertical"]),6,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         e_lava = new Block(Vector.<String>(["e_lava","e_lava"]),1,false,-1,true,1000);
         e_lava._type_floor = Block._type_stone;
         e_darkTerrain = new Block(Vector.<String>(["e_darkTerrain_"]),1,true);
         e_darkTerrain._type_floor = Block._type_stone;
         e_darkTerrainStone = new Block(Vector.<String>(["e_darkTerrainStone_"]),28,false,e_darkTerrain.block_numer,false,ToolProperties._obsidian_tool_damage,ToolType.PICKAXE);
         e_darkTerrainStoneUNBREAKABLE = new Block(Vector.<String>(["e_darkTerrainStone_"]),29000,false,e_darkTerrain.block_numer,false,1000,ToolType.HOE);
         e_darkTerrainStone_lava = new Block(Vector.<String>(["e_darkTerrainStoneLava"]),28,false,e_darkTerrain.block_numer,false,ToolProperties._obsidian_tool_damage,ToolType.PICKAXE);
         i_CampfireTribe = new Block(Vector.<String>(["i_stonecamp"]),1,false,-1,true,100000);
         e_CrystalRed = new Block(Vector.<String>(["e_CrystalRed"]),22,false,-1,true,ToolProperties._obsidian_tool_damage,ToolType.PICKAXE);
         e_CrystalBlue = new Block(Vector.<String>(["e_CrystalBlue"]),22,false,-1,true,ToolProperties._obsidian_tool_damage,ToolType.PICKAXE);
         e_DarkChest = new Block(Vector.<String>(["e_DarkChest"]),25,false,-1,true,ToolProperties._obsidian_tool_damage,ToolType.AXE);
         i_Carrot1 = new Block(Vector.<String>(["i_Carrot1"]),2,false,-1);
         i_Carrot2 = new Block(Vector.<String>(["i_Carrot2"]),3,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         i_Carrot3 = new Block(Vector.<String>(["i_Carrot3"]),4,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         i_ObsidianWall = new Block(Vector.<String>(["i_obsidianWall"]),28,false,-1,false,ToolProperties._obsidian_tool_damage,ToolType.PICKAXE);
         i_ObsidianFloor = new Block(Vector.<String>(["i_obsidianFloor"]),1,true,-1,true,1000);
         i_ObsidianWallWindow = new Block(Vector.<String>(["i_obsidianWindowWall"]),28,false,-1,true,ToolProperties._obsidian_tool_damage,ToolType.PICKAXE);
         i_flowerBedBlue = new Block(Vector.<String>(["i_flowerbedBlue"]),22,false,-1,true,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         i_flowerBedRed = new Block(Vector.<String>(["i_flowerbedOrange"]),22,false,-1,true,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         i_Carpet = new Block(Vector.<String>(["i_carpet"]),1,true,-1,true,1000);
         i_DoorIronHor = new Block(Vector.<String>(["i_ironDoorHor"]),9,false,-1,false,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_DoorIronHorOpened = new Block(Vector.<String>(["i_ironDoorVer"]),9,true,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_DoorIronVert = new Block(Vector.<String>(["i_ironDoorVer"]),9,false,-1,false,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_DoorIronVertOpened = new Block(Vector.<String>(["i_ironDoorHor"]),9,true,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Box = new Block(Vector.<String>(["i_box"]),6,false,i_WoodFloor.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Barrel = new Block(Vector.<String>(["i_barrel"]),6,false,i_WoodFloor.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_StoneDropped = new Block(Vector.<String>(["i_stone_droped"]),2,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.PICKAXE);
         i_GiftBox1 = new Block(Vector.<String>(["e_giftbox"]),3,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.NOT_A_TOOL);
         e_DarkChestUnderground = new Block(Vector.<String>(["e_DarkChest"]),25,false,e_darkTerrain.block_numer,true,ToolProperties._obsidian_tool_damage,ToolType.AXE);
         e_underground_enter = new Block(Vector.<String>(["e_under_enter"]),1000000,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.PICKAXE);
         e_underground_exit = new Block(Vector.<String>(["e_under_exit"]),1000000,true,-1,true,ToolProperties._not_a_tool_damage,ToolType.PICKAXE);
         e_underground_enter_roped = new Block(Vector.<String>(["e_under_rope_enter"]),1000000,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.PICKAXE);
         e_MushroomRed = new Block(Vector.<String>(["e_mushr_red"]),3,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_MushroomBlue = new Block(Vector.<String>(["e_mushr_blue"]),3,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_MushroomGreen = new Block(Vector.<String>(["e_mushr_green"]),3,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_MushroomTree = new Block(Vector.<String>(["e_mushtree1","e_mushtree2","e_mushtree2","e_mushtree3","e_mushtree4"]),20,false,-1,true,ToolProperties._wood_tool_damage,ToolType.AXE);
         e_MushroomTreeS = new Block(Vector.<String>(["e_mushtree_s"]),5,false,e_Ground.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_MushroomTreeM = new Block(Vector.<String>(["e_mushtree_m"]),12,false,e_Ground.block_numer,true,ToolProperties._wood_tool_damage,ToolType.AXE);
         e_darkTerrainDecored = new Block(Vector.<String>(["e_darkTerrain_","e_darkTerrain_","e_darkTerrain_","e_darkTerrain_","e_dark_ter_decr1","e_dark_ter_decr2","e_dark_ter_decr3","e_dark_ter_decr4","e_dark_ter_decr5","e_dark_ter_decr6"]),1,true);
         e_darkTerrainDecored._type_floor = Block._type_stone;
         e_snow_ground = new Block(Vector.<String>(["e_snow_ground","e_snow2_ground","e_snow_ground","e_snow2_ground","e_snow3_ground","e_snow4_ground","e_snow5_ground"]),1,true);
         e_snow_ground._type_floor = Block._type_snow;
         e_ice_shadow = new Block(Vector.<String>(["e_ice_shadow"]),1,true);
         e_ice_shadow._type_floor = Block._type_stone;
         e_ice = new Block(Vector.<String>(["e_ice__"]),1,true);
         e_ice._type_floor = Block._type_stone;
         e_stone_snowed = new Block(Vector.<String>(["e_stone_snow"]),16,false,e_snow_ground.block_numer,false,ToolProperties._wood_tool_damage,ToolType.PICKAXE);
         e_stone_snowed._type_floor = Block._type_stone;
         e_decor_stone_snowed = new Block(Vector.<String>(["e_decorstone_snowed1","e_decorstone_snowed2"]),10,false,e_snow_ground.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.PICKAXE);
         e_decor_stone_snowed._type_floor = Block._type_stone;
         e_iceTree = new Block(Vector.<String>(["e_snowTree1","e_snowTree2"]),16,false,e_snow_ground.block_numer,true,ToolProperties._not_a_tool_damage,ToolType.AXE);
         e_iceTree._type_floor = Block._type_wood;
         i_Bridge = new Block(Vector.<String>(["i_Bridge1","i_Bridge2"]),10,true,e_Water.block_numer,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_Bridge.isInWater = true;
         e_Bottle = new Block(Vector.<String>(["i_Bottle"]),3,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.NOT_A_TOOL);
         e_Corn_s = new Block(Vector.<String>(["e_corn_s"]),2,false,-1);
         e_Corn_s._type_floor = Block._type_sand;
         e_Corn_m = new Block(Vector.<String>(["e_corn_m"]),4,false,-1,true,ToolProperties._not_a_tool_damage);
         e_Corn_x = new Block(Vector.<String>(["e_corn_x"]),6,false,-1,true,ToolProperties._not_a_tool_damage);
         e_Potato_s = new Block(Vector.<String>(["e_potato_s"]),2,false,-1);
         e_Potato_s._type_floor = Block._type_sand;
         e_Potato_m = new Block(Vector.<String>(["e_potato_m"]),4,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Potato_x = new Block(Vector.<String>(["e_potato_x"]),6,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Latuk_s = new Block(Vector.<String>(["e_latuk_s"]),2,false,-1);
         e_Latuk_s._type_floor = Block._type_sand;
         e_Latuk_m = new Block(Vector.<String>(["e_latukl_m"]),4,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_Latuk_x = new Block(Vector.<String>(["e_latuk_x"]),6,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_seeds_corn = new Block(Vector.<String>(["e_seeds_corn"]),2,false,-1);
         e_seeds_carrot = new Block(Vector.<String>(["e_seeds_carrot"]),2,false,-1);
         e_seeds_latuk = new Block(Vector.<String>(["e_seeds_latuk"]),2,false,-1);
         e_seeds_wheat = new Block(Vector.<String>(["e_seeds_wheat"]),2,false,-1);
         e_seeds_potato = new Block(Vector.<String>(["e_seeds_potato"]),2,false,-1);
         i_coop = new Block(Vector.<String>(["i_coop"]),10,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         e_spider_ground = new Block(Vector.<String>(["e_spider_ground_1","e_spider_ground_1","e_spider_ground_1","e_spider_ground_1","e_spider_ground_1","e_spider_ground_1","e_spider_ground_5","e_spider_ground_2","e_spider_ground_3","e_spider_ground_4"]),1,true);
         e_spider_Stone = new Block(Vector.<String>(["e_spider_stone_1","e_spider_stone_1","e_spider_stone_1","e_spider_stone_2"]),32,false,e_spider_ground.block_numer,false,ToolProperties._magma_tool_damage,ToolType.PICKAXE);
         e_spider_ground_decor = new Block(Vector.<String>(["e_spider_groundDecor_1","e_spider_groundDecor_2"]),12,false,e_spider_ground.block_numer,false,ToolProperties._obsidian_tool_damage,ToolType.PICKAXE);
         e_spider_stone_mithril = new Block(Vector.<String>(["e_spider_mithril"]),48,false,e_spider_ground.block_numer,false,ToolProperties._magma_tool_damage,ToolType.PICKAXE);
         i_nefirtree = new Block(Vector.<String>(["e_nefir_"]),15,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         i_nestick = new Block(Vector.<String>(["e_nestick1","e_nestick2"]),10,false,-1,true,ToolProperties._wood_tool_damage,ToolType.HAMMER);
         e_pumkin = new Block(Vector.<String>(["e_pumkin"]),6,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         i_pumkin_hw = new Block(Vector.<String>(["e_hwpumkin"]),6,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         i_red_torch = new Block(Vector.<String>(["e_redtorch"]),6,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         i_blue_torch = new Block(Vector.<String>(["e_bluetorch"]),6,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         i_redblue_torch = new Block(Vector.<String>(["e_redbluetorch"]),6,false,-1,true,ToolProperties._not_a_tool_damage,ToolType.SHOVEL);
         e_FlowerRed.light = 4292636270;
         i_flowerBedRed.light = e_FlowerRed.light;
         e_lava.light = 4292636270;
         i_red_torch.light = 4292636270;
         e_darkTerrainStone_lava.light = 4292636270;
         i_GiftBox1.light = 4294967295;
         i_nefirtree.light = i_GiftBox1.light;
         e_FlowerBlue.light = 4280074981;
         i_blue_torch.light = e_FlowerBlue.light;
         i_flowerBedBlue.light = e_FlowerBlue.light;
         e_Mushrooms.light = 4291262514;
         e_MushroomRed.light = 4292636270;
         e_MushroomBlue.light = 4280074981;
         e_MushroomGreen.light = 4285654300;
         e_spider_stone_mithril.light = 4285654300;
         var _loc1_:uint = 4294960744;
         i_Campfire.light = _loc1_;
         i_Campfire.light_radius += 1;
         i_CampfireTribe.light = _loc1_;
         i_CampfireTribe.light_radius += 1;
         i_LampSimple.light = _loc1_;
         i_LampSimple.light_radius += 1;
         i_TorchLight.light = _loc1_;
         i_pumkin_hw.light = i_TorchLight.light;
         i_TorchLight.light_radius += 1;
         i_CampfireStones.light = _loc1_;
         i_CampfireStones.light_radius += 1;
         i_Stove.light = _loc1_;
         i_redblue_torch.light = i_GiftBox1.light;
         e_CrystalRed.light = 4292636270;
         e_CrystalBlue.light = 4280074981;
         e_DarkChest.light = _loc1_;
         e_DarkChestUnderground.light = _loc1_;
         e_spider_Stone._isHighBlock = 1;
         e_Corn_x._isHighBlock = 1;
         e_Stone._isHighBlock = 1;
         e_StoneCoal._isHighBlock = 1;
         e_StoneIron._isHighBlock = 1;
         e_Tree_grass._isHighBlock = 1;
         e_Tree_sand._isHighBlock = 1;
         e_Tree_ground._isHighBlock = 1;
         i_WoodWall._isHighBlock = 1;
         i_ObsidianWall._isHighBlock = 1;
         i_ObsidianWallWindow._isHighBlock = 1;
         i_WoodPalmWall._isHighBlock = 1;
         i_Stone_wall._isHighBlock = 1;
         i_WoodWallWindow._isHighBlock = 1;
         i_WoodPalWallWindow._isHighBlock = 1;
         i_StoneWallWindow._isHighBlock = 1;
         i_BookShelf._isHighBlock = 1;
         e_StoneTitan._isHighBlock = 1;
         e_StoneObsidian._isHighBlock = 1;
         e_darkTerrainStone._isHighBlock = 1;
         e_darkTerrainStone_lava._isHighBlock = 1;
         e_iceTree._isHighBlock = 1;
         e_spider_stone_mithril._isHighBlock = 1;
         e_Ground._isCoverCell = true;
         e_Water._isCoverCell = true;
         e_Water_deep._isCoverCell = true;
         e_Stonepieces._isCoverCell = true;
         e_Stone._isCoverCell = true;
         e_Stone_half._isCoverCell = true;
         e_StoneIron._isCoverCell = true;
         e_StoneCoal._isCoverCell = true;
         e_Sand._isCoverCell = true;
         e_Sand_half._isCoverCell = true;
         e_Grass._isCoverCell = true;
         i_WoodFloor._isCoverCell = true;
         i_WoodPalmFloor._isCoverCell = true;
         i_Stone_floor._isCoverCell = true;
         i_WoodWall._isCoverCell = true;
         i_WoodPalmWall._isCoverCell = true;
         i_Stone_wall._isCoverCell = true;
         i_WoodWallWindow._isCoverCell = true;
         i_WoodPalWallWindow._isCoverCell = true;
         i_StoneWallWindow._isCoverCell = true;
         i_Soil._isCoverCell = true;
         e_StoneTitan._isCoverCell = true;
         e_StoneObsidian._isCoverCell = true;
         e_lava._isCoverCell = true;
         e_darkTerrain._isCoverCell = true;
         e_darkTerrainStone._isCoverCell = true;
         e_darkTerrainStoneUNBREAKABLE._isCoverCell = true;
         e_darkTerrainStone_lava._isCoverCell = true;
         i_ObsidianWall._isCoverCell = true;
         i_ObsidianFloor._isCoverCell = true;
         i_ObsidianWallWindow._isCoverCell = true;
         i_Carpet._isCoverCell = true;
         e_darkTerrainDecored._isCoverCell = true;
         e_snow_ground._isCoverCell = true;
         e_ice._isCoverCell = true;
         e_stone_snowed._isCoverCell = true;
         e_spider_ground._isCoverCell = true;
         e_spider_Stone._isCoverCell = true;
         e_spider_ground_decor._isCoverCell = true;
         e_spider_stone_mithril._isCoverCell = true;
         var _loc2_:int = int(AllBlockTypes.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(AllBlockTypes[int(_loc3_)]._isHighBlock != 1)
            {
               _loc4_ = int(AllBlockTypes[int(_loc3_)].sprite_names_int.length);
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  BlockTypes.SpritesCoverCell[AllBlockTypes[int(_loc3_)].sprite_names_int[int(_loc5_)]] = AllBlockTypes[int(_loc3_)]._isCoverCell;
                  _loc5_++;
               }
            }
            _loc3_++;
         }
         TilesChache = new Vector.<Tile>(chache_size,true);
         Tile.InitSpriteChache();
         this.FillWithWatchers();
         inited = true;
      }
      
      public static function GetTileSpriteCover(param1:int) : Boolean
      {
         var spriteNameInt:int = param1;
         try
         {
            if(BlockTypes.SpritesCoverCell == null)
            {
               return false;
            }
            return BlockTypes.SpritesCoverCell[spriteNameInt];
         }
         catch(error:Error)
         {
            return false;
         }
      }
      
      public static function FillWithResource() : void
      {
         if(inited == false)
         {
            return;
         }
         e_Stone.AddResource(ResourceTypes.res_Stone._id,4);
         e_spider_Stone.AddResource(ResourceTypes.res_Stone._id,3);
         e_spider_ground_decor.AddResource(ResourceTypes.res_Stone._id,1);
         e_Stone_half.AddResource(ResourceTypes.res_Stone._id,2);
         e_Strub_grass.AddResource(ResourceTypes.res_Stone._id,1);
         e_Tree_ground.AddResource(ResourceTypes.res_Wood._id,3);
         e_Tree_ground.AddResource(ResourceTypes.res_Branch._id);
         e_Tree_ground.AddResource(ResourceTypes.res_bark._id);
         e_Tree_ground.AddResource(ResourceTypes.res_GrainsBaotree._id);
         e_Tree_grass.AddResource(ResourceTypes.res_Wood._id,3);
         e_Tree_grass.AddResource(ResourceTypes.res_apple._id);
         e_Tree_grass.AddResource(ResourceTypes.res_Branch._id);
         e_Tree_grass.AddResource(ResourceTypes.res_GrainsLeatree._id);
         e_Grass_tuft.AddResource(ResourceTypes.res_Grass._id);
         e_Tree_sand.AddResource(ResourceTypes.res_Wood._id,3);
         e_Tree_sand.AddResource(ResourceTypes.res_GrainsPalmtree._id);
         e_Tree_sand.AddResource(ResourceTypes.res_Cocos._id);
         e_Tree_sand.AddResource(ResourceTypes.res_PalmLeaf._id);
         e_TreeM_grass.AddResource(ResourceTypes.res_Wood._id);
         e_TreeM_grass.AddResource(ResourceTypes.res_GrainsLeatree._id);
         e_TreeS_grass.AddResource(ResourceTypes.res_GrainsLeatree._id);
         e_TreeM_sand.AddResource(ResourceTypes.res_Wood._id);
         e_TreeM_sand.AddResource(ResourceTypes.res_GrainsPalmtree._id);
         e_TreeS_sand.AddResource(ResourceTypes.res_GrainsPalmtree._id);
         e_TreeM_ground.AddResource(ResourceTypes.res_Wood._id);
         e_TreeM_ground.AddResource(ResourceTypes.res_GrainsBaotree._id);
         e_TreeS_ground.AddResource(ResourceTypes.res_GrainsBaotree._id);
         e_StoneCoal.AddResource(ResourceTypes.res_Coal._id,2);
         e_StoneCoal.AddResource(ResourceTypes.res_Stone._id,2);
         e_StoneIron.AddResource(ResourceTypes.res_Iron._id,2);
         e_StoneIron.AddResource(ResourceTypes.res_Stone._id,2);
         e_StoneTitan.AddResource(ResourceTypes.res_Titan._id,2);
         e_StoneTitan.AddResource(ResourceTypes.res_Stone._id,2);
         e_StoneObsidian.AddResource(ResourceTypes.res_Obsidian._id,2);
         e_StoneObsidian.AddResource(ResourceTypes.res_Stone._id,2);
         e_Sand_half.AddResource(ResourceTypes.res_Sand._id);
         e_Sand.AddResource(ResourceTypes.res_Sand._id,2);
         i_Stone_wall.AddResource(ResourceTypes.res_Stone._id,3);
         i_WoodWall.AddResource(ResourceTypes.res_Wooden_plank._id,3);
         e_BerriesStrub.AddResource(ResourceTypes.res_Berries._id);
         e_BerriesStrubYoung.AddResource(ResourceTypes.res_Berries._id);
         i_Chest.AddResource(ResourceTypes.res_Chest._id);
         e_Grass.AddResource(ResourceTypes.res_Grass._id);
         i_Campfire.AddResource(ResourceTypes.res_Coal._id,2);
         i_Campfire.AddResource(ResourceTypes.res_Stick._id);
         i_Workbench.AddResource(ResourceTypes.res_Workbench._id);
         i_Stove.AddResource(ResourceTypes.res_Stove._id);
         i_Wheat3.AddResource(ResourceTypes.res_Wheat._id,3);
         i_Wheat2.AddResource(ResourceTypes.res_Wheat._id);
         i_Carrot2.AddResource(ResourceTypes.res_carrot._id);
         i_Carrot3.AddResource(ResourceTypes.res_carrot._id,2);
         i_CampfireStones.AddResource(ResourceTypes.res_Coal._id);
         i_CampfireStones.AddResource(ResourceTypes.res_Stick._id);
         i_CampfireStones.AddResource(ResourceTypes.res_Stone._id);
         e_FlowerRed.AddResource(ResourceTypes.res_Flower_red._id);
         e_FlowerBlue.AddResource(ResourceTypes.res_Flower_blue._id);
         e_Mushrooms.AddResource(ResourceTypes.res_Mushroom._id);
         e_BeeHive.AddResource(ResourceTypes.res_Honey_piece._id,3);
         i_WoodPalmWall.AddResource(ResourceTypes.res_Wood._id,3);
         i_WoodWallWindow.AddResource(ResourceTypes.res_Wooden_plank._id,2);
         i_WoodWallWindow.AddResource(ResourceTypes.res_Glass._id,1);
         i_Bed.AddResource(ResourceTypes.res_Bed._id,1);
         i_Cratch.AddResource(ResourceTypes.res_Cratch._id,1);
         i_Fence.AddResource(ResourceTypes.res_Fence._id,1);
         i_StoneWallWindow.AddResource(ResourceTypes.res_Stone._id,2);
         i_StoneWallWindow.AddResource(ResourceTypes.res_Glass._id,1);
         i_BookShelf.AddResource(ResourceTypes.res_Bookshelf._id,1);
         i_Stool.AddResource(ResourceTypes.res_Stool._id,1);
         i_Table.AddResource(ResourceTypes.res_TableWood._id,1);
         i_WoodPalWallWindow.AddResource(ResourceTypes.res_Wood._id,2);
         i_Bed_simple.AddResource(ResourceTypes.res_BedSimple._id,1);
         i_TorchLight.AddResource(ResourceTypes.res_Torch._id,1);
         i_LampSimple.AddResource(ResourceTypes.res_Lamp._id,1);
         i_Anvil.AddResource(ResourceTypes.res_Anvil._id,1);
         i_Alchemytable.AddResource(ResourceTypes.res_AlchemyTable._id,1);
         e_Papirus_M.AddResource(ResourceTypes.res_papirus._id,3);
         e_Papirus_S.AddResource(ResourceTypes.res_papirus._id,1);
         i_DoorHor.AddResource(ResourceTypes.res_Wooden_door._id,1);
         i_DoorHorOpened.AddResource(ResourceTypes.res_Wooden_door._id,1);
         i_DoorVert.AddResource(ResourceTypes.res_Wooden_door._id,1);
         i_DoorVertOpened.AddResource(ResourceTypes.res_Wooden_door._id,1);
         i_FenceDoorHor.AddResource(ResourceTypes.res_Fence_door._id,1);
         i_FenceDoorHorOpened.AddResource(ResourceTypes.res_Fence_door._id,1);
         i_FenceDoorVert.AddResource(ResourceTypes.res_Fence_door._id,1);
         i_FenceDoorVertOpened.AddResource(ResourceTypes.res_Fence_door._id,1);
         i_FenceUpLeft.AddResource(ResourceTypes.res_Fence._id,1);
         i_FenceUpRight.AddResource(ResourceTypes.res_Fence._id,1);
         i_FenceDownLeft.AddResource(ResourceTypes.res_Fence._id,1);
         i_FenceDownRight.AddResource(ResourceTypes.res_Fence._id,1);
         i_FenceHor.AddResource(ResourceTypes.res_Fence._id,1);
         i_FenceVert.AddResource(ResourceTypes.res_Fence._id,1);
         e_DarkChest.AddResource(ResourceTypes.res_Recipe._id,1);
         e_DarkChest.AddResource(ResourceTypes.res_crystalRed._id,1);
         e_DarkChest.AddResource(ResourceTypes.res_crystalBlue._id,1);
         e_Bottle.AddResource(ResourceTypes.res_Recipe._id,1);
         e_darkTerrainStone.AddResource(ResourceTypes.res_darkStone._id,4);
         e_darkTerrainStone_lava.AddResource(ResourceTypes.res_darkStone._id,3);
         e_CrystalRed.AddResource(ResourceTypes.res_crystalRed._id,3);
         e_CrystalBlue.AddResource(ResourceTypes.res_crystalBlue._id,3);
         i_ObsidianWall.AddResource(ResourceTypes.res_darkStone._id,3);
         i_ObsidianWallWindow.AddResource(ResourceTypes.res_darkStone._id,2);
         i_ObsidianWallWindow.AddResource(ResourceTypes.res_Glass._id,1);
         i_flowerBedBlue.AddResource(ResourceTypes.res_flowerBedBlue._id,1);
         i_flowerBedRed.AddResource(ResourceTypes.res_flowerBedRed._id,1);
         i_DoorIronHor.AddResource(ResourceTypes.res_ironDoor._id,1);
         i_DoorIronHorOpened.AddResource(ResourceTypes.res_ironDoor._id,1);
         i_DoorIronVert.AddResource(ResourceTypes.res_ironDoor._id,1);
         i_DoorIronVertOpened.AddResource(ResourceTypes.res_ironDoor._id,1);
         i_Box.AddResource(ResourceTypes.res_box._id,1);
         i_Barrel.AddResource(ResourceTypes.res_barrel._id,1);
         i_StoneDropped.AddResource(ResourceTypes.res_Stone._id,1);
         e_MushroomRed.AddResource(ResourceTypes.res_mushroom_red._id,1);
         e_MushroomBlue.AddResource(ResourceTypes.res_mushroom_blue._id,1);
         e_MushroomGreen.AddResource(ResourceTypes.res_mushroom_green._id,1);
         e_MushroomTree.AddResource(ResourceTypes.res_mushroom_wood._id,1);
         e_MushroomTree.AddResource(ResourceTypes.res_Wood._id,2);
         e_MushroomTreeS.AddResource(ResourceTypes.res_mushroom_wood._id,1);
         e_MushroomTree.AddResource(ResourceTypes.res_Wood._id,1);
         e_MushroomTreeM.AddResource(ResourceTypes.res_mushroom_wood._id,1);
         e_stone_snowed.AddResource(ResourceTypes.res_Stone._id,4);
         e_decor_stone_snowed.AddResource(ResourceTypes.res_Stone._id,1);
         e_iceTree.AddResource(ResourceTypes.res_Wood._id,4);
         e_iceTree.AddResource(ResourceTypes.res_Branch._id,2);
         e_iceTree.AddResource(ResourceTypes.res_bark._id,4);
         e_iceTree.AddResource(ResourceTypes.resource_fir_brench._id,2);
         gift1_resources = new Vector.<ResourceGroup>();
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_Banana._id,2));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_Honey_pot._id,2));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_jam._id,2));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_GrainsWheat._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_carrot._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.resource_potato._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.resource_corn._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.resource_salat._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_Flask_blue._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_Flask_pink._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_Flask_red._id,1));
         gift1_resources.push(new ResourceGroup(ResourceTypes.res_Flask_yellow._id,1));
         chestUnder_resources = new Vector.<ResourceGroup>();
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.equip_armor_magic._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.equip_hat_magic._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.equip_ring_dark._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.res_Obsidian._id,3));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.resource_arrow_bone._id,3));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.tool_bow_wood._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.res_GrainsWheat._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.resource_potato._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.res_Flask_blue._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.res_Flask_pink._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.res_Flask_red._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.res_Flask_yellow._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.res_Recipe._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.resource_arrow_wood._id,5));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.resource_necro_sword._id,1));
         chestUnder_resources.push(new ResourceGroup(ResourceTypes.resource_hellblade._id,1));
         i_Bridge.AddResource(ResourceTypes.resource_bridge._id,1);
         e_Corn_m.AddResource(ResourceTypes.resource_corn._id,1);
         e_Corn_x.AddResource(ResourceTypes.resource_corn._id,3);
         e_Potato_m.AddResource(ResourceTypes.resource_potato._id,1);
         e_Potato_x.AddResource(ResourceTypes.resource_potato._id,3);
         e_Latuk_m.AddResource(ResourceTypes.resource_salat._id,1);
         e_Latuk_x.AddResource(ResourceTypes.resource_salat._id,3);
         i_coop.AddResource(ResourceTypes.resource_coop._id,1);
         e_spider_stone_mithril.AddResource(ResourceTypes.resource_Mithril._id,3);
         i_nefirtree.AddResource(ResourceTypes.resource_fir_ne._id,1);
         i_nestick.AddResource(ResourceTypes.resource_nestick._id,1);
         e_pumkin.AddResource(ResourceTypes.resource_pumpkin._id,1);
         i_pumkin_hw.AddResource(ResourceTypes.resource_hwpumpkin._id,1);
         i_red_torch.AddResource(ResourceTypes.resource_redtorch._id,1);
         i_blue_torch.AddResource(ResourceTypes.resource_bluetorch._id,1);
         i_redblue_torch.AddResource(ResourceTypes.resource_blueredtorch._id,1);
         e_Tree_grass.treasure = ResourceTypes.treasure_ruble;
         ResourceTypes.treasure_ruble._treasure_chance = 15;
         e_StoneObsidian.treasure = ResourceTypes.treasure_dollar;
         ResourceTypes.treasure_dollar._treasure_chance = 50;
         e_CrystalRed.treasure = ResourceTypes.treasure_yena;
         ResourceTypes.treasure_yena._treasure_chance = 50;
         e_CrystalBlue.treasure = ResourceTypes.treasure_diamond;
         ResourceTypes.treasure_diamond._treasure_chance = 50;
         e_Stone.treasure = ResourceTypes.treasure_lego;
         ResourceTypes.treasure_lego._treasure_chance = 10;
         e_Tree_sand.treasure = ResourceTypes.treasure_umbrela;
         ResourceTypes.treasure_umbrela._treasure_chance = 10;
         e_DarkChest.treasure = ResourceTypes.treasure_burger;
         ResourceTypes.treasure_burger._treasure_chance = 100;
         e_DarkChestUnderground.treasure = ResourceTypes.treasure_gral;
         ResourceTypes.treasure_gral._treasure_chance = 100;
         e_BeeHive.treasure = ResourceTypes.treasure_candlech;
         ResourceTypes.treasure_candlech._treasure_chance = 80;
         e_Papirus_M.treasure = ResourceTypes.treasure_gypnofrog;
         ResourceTypes.treasure_gypnofrog._treasure_chance = 30;
         e_Grass_tuft.treasure = ResourceTypes.treasure_ball;
         ResourceTypes.treasure_ball._treasure_chance = 50;
      }
      
      public static function GetUndergroundChestRes() : Vector.<ResourceGroup>
      {
         return GetRandomResources(chestUnder_resources);
      }
      
      public static function GetGiftBox1Resources() : Vector.<ResourceGroup>
      {
         return GetRandomResources(gift1_resources);
      }
      
      public static function GetRandomResources(param1:Vector.<ResourceGroup>) : Vector.<ResourceGroup>
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc2_:Vector.<ResourceGroup> = new Vector.<ResourceGroup>();
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         var _loc5_:int = Rndm.integer(2,3);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = Rndm.integer(0,_loc3_ - 1);
            _loc2_.push(param1[_loc4_]);
            _loc6_++;
         }
         return _loc2_;
      }
      
      public static function GetBlockType(param1:int) : Block
      {
         var _loc2_:Block = null;
         for each(_loc2_ in AllBlockTypes)
         {
            if(param1 == _loc2_.block_numer)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private static function InitTileChache() : void
      {
         var _loc6_:Tile = null;
         var _loc1_:int = 0;
         var _loc2_:int = int(AllBlockTypes.length);
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            _loc4_ = int(AllBlockTypes[_loc1_].sprite_names.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc5_ = 0;
               while(_loc5_ < 30)
               {
                  var _loc9_:int = int(chache_size + 1);
                  chache_size = _loc9_;
                  _loc5_++;
               }
               _loc3_++;
            }
            _loc1_++;
         }
         TilesChache = new Vector.<Tile>(chache_size,true);
         var _loc7_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            _loc4_ = int(AllBlockTypes[_loc1_].sprite_names.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc5_ = 0;
               while(_loc5_ < 30)
               {
                  _loc6_ = new Tile(AllBlockTypes[_loc1_].sprite_names_int[_loc3_],AllBlockTypes[_loc1_].block_numer,0,0);
                  TilesChache[_loc7_] = _loc6_;
                  _loc7_++;
                  _loc5_++;
               }
               _loc3_++;
            }
            _loc1_++;
         }
      }
      
      public static function GetFromChache() : Tile
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < chache_elements)
         {
            if(TilesChache[_loc1_]._rendered == false)
            {
               return TilesChache[_loc1_];
            }
            _loc1_++;
         }
         return null;
      }
      
      public static function ClearChache() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < chache_elements)
         {
            TilesChache[_loc1_].Destroy();
            TilesChache[_loc1_] = null;
            _loc1_++;
         }
         TilesChache = null;
         chache_elements = 0;
         TilesChache = new Vector.<Tile>(chache_size,true);
      }
      
      public static function AddToChache(param1:Tile) : void
      {
         TilesChache[chache_elements] = param1;
         var _loc3_:int = int(chache_elements + 1);
         chache_elements = _loc3_;
      }
      
      public function FillWithWatchers() : void
      {
         var _loc1_:BlockWatcherTypes = new BlockWatcherTypes();
         e_TreeS_grass.AddWatcher(BlockWatcherTypes._leaTreeWatcher);
         e_TreeS_ground.AddWatcher(BlockWatcherTypes._baoTreeWatcher);
         e_TreeS_sand.AddWatcher(BlockWatcherTypes._palmTreeWatcher);
         e_Papirus_S.AddWatcher(BlockWatcherTypes._PapirusWatcher);
         e_BerriesStrubYoung.AddWatcher(BlockWatcherTypes._berriesStrub1Watcher);
         e_BerriesStrubNoBerries.AddWatcher(BlockWatcherTypes._berriesStrub2Watcher);
         e_MushroomTreeS.AddWatcher(BlockWatcherTypes._mushTreeWatcher);
         e_seeds_wheat.AddWatcher(BlockWatcherTypes._wheatWatcher);
         e_seeds_carrot.AddWatcher(BlockWatcherTypes._carrotWatcher);
         e_seeds_latuk.AddWatcher(BlockWatcherTypes._latukWatcher);
         e_seeds_potato.AddWatcher(BlockWatcherTypes._potatoWatcher);
         e_seeds_corn.AddWatcher(BlockWatcherTypes._cornWatcher);
      }
   }
}

