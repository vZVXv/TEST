package objects.resources
{
   import system.Rndm;
   
   public class Craft
   {
      
      public static var _receipts_mode_hand:Vector.<CraftReceipt>;
      
      public static var _receipts_mode_workbench:Vector.<CraftReceipt>;
      
      public static var _receipts_mode_alchemy:Vector.<CraftReceipt>;
      
      public static var _receipts_mode_stove:Vector.<CraftReceipt>;
      
      public static var _receipts_mode_anvil:Vector.<CraftReceipt>;
      
      public static var _receipts_mode_camp:Vector.<CraftReceipt>;
      
      public static var _AllReceipts:Vector.<CraftReceipt>;
      
      public static var _mode_EQUIPMENT:uint = -777;
      
      public static var _mode_hand:uint = 0;
      
      public static var _mode_workbench:uint = 1;
      
      public static var _mode_alchemy:uint = 2;
      
      public static var _mode_stove:uint = 3;
      
      public static var _mode_anvil:uint = 4;
      
      public static var _mode_camp:uint = 5;
      
      public static var _craftTimeShort:int = 3;
      
      public static var _craftTimeMiddle:int = 4;
      
      public static var _craftTimeLong:int = 5;
      
      public var _mode:uint = 0;
      
      public function Craft()
      {
         super();
         _receipts_mode_hand = new Vector.<CraftReceipt>();
         _receipts_mode_workbench = new Vector.<CraftReceipt>();
         _receipts_mode_alchemy = new Vector.<CraftReceipt>();
         _receipts_mode_stove = new Vector.<CraftReceipt>();
         _receipts_mode_anvil = new Vector.<CraftReceipt>();
         _receipts_mode_camp = new Vector.<CraftReceipt>();
         _AllReceipts = new Vector.<CraftReceipt>();
         this.MakeHandReceipts();
         this.MakeWorkbenchReceipts();
         this.MakeStoveReceipts();
         this.MakeAlchemyReceipts();
         this.MakeAnvilReceipts();
         this.MakeCampReceipts();
         this.MakeExtra();
      }
      
      public static function RecipesDiscovered() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(_AllReceipts.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_AllReceipts[int(_loc3_)]._visible == true)
            {
               _loc1_++;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function GetAllUnknow() : Vector.<int>
      {
         var _loc1_:Vector.<int> = new Vector.<int>();
         var _loc2_:int = int(_AllReceipts.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_AllReceipts[int(_loc3_)]._visible == false)
            {
               _loc1_.push(_loc3_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function GetRandomUnknown() : CraftReceipt
      {
         var _loc1_:Vector.<int> = GetAllUnknow();
         if(_loc1_.length < 1)
         {
            return null;
         }
         var _loc2_:int = Rndm.integer(0,_loc1_.length - 1);
         return _AllReceipts[int(_loc1_[int(_loc2_)])];
      }
      
      public function Unload() : void
      {
         this.UnloadSingle(_receipts_mode_hand);
         _receipts_mode_hand = null;
         this.UnloadSingle(_receipts_mode_workbench);
         _receipts_mode_workbench = null;
         this.UnloadSingle(_receipts_mode_alchemy);
         _receipts_mode_alchemy = null;
         this.UnloadSingle(_receipts_mode_stove);
         _receipts_mode_stove = null;
         this.UnloadSingle(_receipts_mode_anvil);
         _receipts_mode_anvil = null;
         this.UnloadSingle(_receipts_mode_camp);
         _receipts_mode_camp = null;
         CraftReceipt._global_id = 0;
      }
      
      private function UnloadSingle(param1:Vector.<CraftReceipt>) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         _loc3_ = int(param1.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            param1[_loc2_].Destroy();
            param1[_loc2_] = null;
            _loc2_++;
         }
         param1 = null;
         if(_AllReceipts != null)
         {
            _loc2_ = 0;
            _loc3_ = int(_AllReceipts.length);
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _AllReceipts[_loc2_] = null;
               _loc2_++;
            }
            _AllReceipts = null;
         }
      }
      
      private function MakeExtra() : void
      {
         var _loc2_:CraftReceipt = null;
         var _loc1_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_animalfood._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_animalfood._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc2_ = this.addReceipt("Feeder",_mode_workbench,_loc1_,ResourceTypes.res_Cratch,"",1);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc3_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,-1,-1,-1]);
         var _loc4_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Iron helm",_mode_anvil,_loc3_,ResourceTypes.equip_hat_iron,"",1);
         _loc2_.AddAltCombo(_loc4_);
         _loc2_._CraftTime = _craftTimeMiddle;
         var _loc5_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,-1,ResourceTypes.res_Titan_ingot._id,-1,-1,-1]);
         var _loc6_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,-1,ResourceTypes.res_Titan_ingot._id]);
         _loc2_ = this.addReceipt("Titanium helm",_mode_anvil,_loc5_,ResourceTypes.equip_hat_titan,"",1);
         _loc2_.AddAltCombo(_loc6_);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc7_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,-1,ResourceTypes.res_Obsidian_ingot._id,-1,-1,-1]);
         var _loc8_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,-1,ResourceTypes.res_Obsidian_ingot._id]);
         _loc2_ = this.addReceipt("Gold helm",_mode_anvil,_loc7_,ResourceTypes.equip_hat_gold,"",1);
         _loc2_.AddAltCombo(_loc8_);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc9_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Iron armor",_mode_anvil,_loc9_,ResourceTypes.equip_armor_iron,"",1);
         _loc2_._CraftTime = _craftTimeMiddle;
         var _loc10_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan_ingot._id,-1,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id]);
         _loc2_ = this.addReceipt("Iron armor",_mode_anvil,_loc10_,ResourceTypes.equip_armor_titan,"",1);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc11_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian_ingot._id,-1,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id]);
         _loc2_ = this.addReceipt("Iron armor",_mode_anvil,_loc11_,ResourceTypes.equip_armor_gold,"",1);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc12_:Vector.<int> = Vector.<int>([ResourceTypes.res_Poison._id,ResourceTypes.resource_bone._id]);
         _loc2_ = this.addReceipt("Poison ring",_mode_workbench,_loc12_,ResourceTypes.equip_ring_poison,"",1,false);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc13_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalBlue._id,ResourceTypes.res_Titan_ingot._id]);
         _loc2_ = this.addReceipt("Frost ring",_mode_anvil,_loc13_,ResourceTypes.equip_ring_frost,"",1,false);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc14_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalRed._id,ResourceTypes.res_Obsidian_ingot._id]);
         _loc2_ = this.addReceipt("Fire ring",_mode_anvil,_loc14_,ResourceTypes.equip_ring_fire,"",1,false);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc15_:Vector.<int> = Vector.<int>([ResourceTypes.res_mushroom_red._id,ResourceTypes.res_Flask._id]);
         _loc2_ = this.addReceipt("Flask Red",_mode_alchemy,_loc15_,ResourceTypes.res_Flask_red,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc16_:Vector.<int> = Vector.<int>([ResourceTypes.res_mushroom_blue._id,ResourceTypes.res_Flask._id]);
         _loc2_ = this.addReceipt("Flask Blue",_mode_alchemy,_loc16_,ResourceTypes.res_Flask_blue,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc17_:Vector.<int> = Vector.<int>([ResourceTypes.res_mushroom_green._id,ResourceTypes.res_Flask._id]);
         _loc2_ = this.addReceipt("Flask Yellow",_mode_alchemy,_loc17_,ResourceTypes.res_Flask_yellow,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc18_:Vector.<int> = Vector.<int>([ResourceTypes.res_slimeEye._id,ResourceTypes.res_Flask._id]);
         _loc2_ = this.addReceipt("Flask Pink",_mode_alchemy,_loc18_,ResourceTypes.res_Flask_pink,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc19_:Vector.<int> = Vector.<int>([ResourceTypes.resource_potato._id,ResourceTypes.resource_potato._id,ResourceTypes.resource_potato._id]);
         _loc2_ = this.addReceipt("Potato coocked",_mode_camp,_loc19_,ResourceTypes.resource_potatoCoocked,"",1,false);
         _loc2_._CraftTime = _craftTimeLong;
         _receipts_mode_stove.push(_loc2_);
         _loc2_._only_in_full_version = true;
         var _loc20_:Vector.<int> = Vector.<int>([ResourceTypes.resource_chiken._id]);
         _loc2_ = this.addReceipt("Chicken coocked",_mode_camp,_loc20_,ResourceTypes.resource_chikenCoocked,"",1,false);
         _loc2_._CraftTime = _craftTimeLong;
         _receipts_mode_stove.push(_loc2_);
         var _loc21_:Vector.<int> = Vector.<int>([ResourceTypes.resource_salat._id,ResourceTypes.resource_krabMeat._id,ResourceTypes.resource_corn._id]);
         _loc2_ = this.addReceipt("Salad",_mode_alchemy,_loc21_,ResourceTypes.resource_dish_cornSalat,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc22_:Vector.<int> = Vector.<int>([ResourceTypes.resource_chikenCoocked._id,ResourceTypes.resource_potatoCoocked._id]);
         _loc2_ = this.addReceipt("ChickenWithPotato",_mode_alchemy,_loc22_,ResourceTypes.resource_dish_potatoChiken,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc23_:Vector.<int> = Vector.<int>([ResourceTypes.res_Meat_cooked._id,ResourceTypes.resource_potatoCoocked._id]);
         _loc2_ = this.addReceipt("ChickenWithPotato",_mode_alchemy,_loc23_,ResourceTypes.resource_dish_potatoMeat,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc24_:Vector.<int> = Vector.<int>([ResourceTypes.res_Mushroom_cooked._id,ResourceTypes.resource_potatoCoocked._id]);
         _loc2_ = this.addReceipt("MeatWithPotato",_mode_alchemy,_loc24_,ResourceTypes.resource_dish_potatoMushr,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc25_:Vector.<int> = Vector.<int>([ResourceTypes.resource_chiken._id,ResourceTypes.res_apple._id]);
         _loc2_ = this.addReceipt("ChickenWithApples",_mode_camp,_loc25_,ResourceTypes.resource_dish_chickenApple,"",1,false);
         _loc2_._CraftTime = _craftTimeLong;
         _receipts_mode_stove.push(_loc2_);
         _loc2_._only_in_full_version = true;
         var _loc26_:Vector.<int> = Vector.<int>([ResourceTypes.resource_egg._id,ResourceTypes.resource_egg._id]);
         _loc2_ = this.addReceipt("EggsWithMushrooms",_mode_camp,_loc26_,ResourceTypes.resource_dish_eggs,"",1,false);
         _loc2_._CraftTime = _craftTimeMiddle;
         _receipts_mode_stove.push(_loc2_);
         _loc2_._only_in_full_version = true;
         var _loc27_:Vector.<int> = Vector.<int>([ResourceTypes.resource_dish_eggs._id,ResourceTypes.res_Mushroom_cooked._id]);
         _loc2_ = this.addReceipt("EggsWithMushrooms",_mode_alchemy,_loc27_,ResourceTypes.resource_dish_eggMushr,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc28_:Vector.<int> = Vector.<int>([ResourceTypes.resource_dish_eggs._id,ResourceTypes.res_Meat_cooked._id]);
         _loc2_ = this.addReceipt("EggsWithMeat",_mode_alchemy,_loc28_,ResourceTypes.resource_dish_eggBecon,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc29_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,-1,-1]);
         _loc2_ = this.addReceipt("Watercan",_mode_anvil,_loc29_,ResourceTypes.tool_watercan_iron,"",1,true);
         var _loc30_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id]);
         _loc2_.AddAltCombo(_loc30_);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc31_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wheat._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Coop",_mode_workbench,_loc31_,ResourceTypes.resource_coop,"",1,true);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc32_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_MetalPart._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,-1]);
         _loc2_ = this.addReceipt("compass",_mode_anvil,_loc32_,ResourceTypes.resource_compass,"",1,true);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc33_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_paper._id,-1,ResourceTypes.res_paper._id,ResourceTypes.resource_compass._id,ResourceTypes.res_paper._id,-1,ResourceTypes.res_paper._id,-1]);
         _loc2_ = this.addReceipt("map",_mode_workbench,_loc33_,ResourceTypes.resource_map,"",1,true);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc34_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,-1,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,-1,-1,-1]);
         _loc2_ = this.addReceipt("WatercanGold",_mode_anvil,_loc34_,ResourceTypes.tool_watercan_gold,"",1,true);
         var _loc35_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,-1,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id]);
         _loc2_.AddAltCombo(_loc35_);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc36_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,-1,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,-1,-1,-1]);
         var _loc37_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,-1,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id]);
         _loc2_ = this.addReceipt("WatercanTitan",_mode_anvil,_loc36_,ResourceTypes.tool_watercan_titan,"",1,true);
         _loc2_.AddAltCombo(_loc37_);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc38_:Vector.<int> = Vector.<int>([-1,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,-1,ResourceTypes.resource_spider_web._id,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_spider_web._id,-1]);
         _loc2_ = this.addReceipt("bow_elder",_mode_workbench,_loc38_,ResourceTypes.tool_bow_elder,"",1,true);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc39_:Vector.<int> = Vector.<int>([-1,ResourceTypes.resource_bone._id,ResourceTypes.resource_bone._id,ResourceTypes.resource_bone._id,-1,ResourceTypes.res_Rope._id,ResourceTypes.resource_bone._id,ResourceTypes.res_Rope._id,-1]);
         _loc2_ = this.addReceipt("bow_bone",_mode_workbench,_loc39_,ResourceTypes.tool_bow_bone,"",1,true);
         var _loc40_:Vector.<int> = Vector.<int>([-1,ResourceTypes.resource_bone._id,ResourceTypes.resource_bone._id,ResourceTypes.resource_bone._id,-1,ResourceTypes.resource_spider_silk._id,ResourceTypes.resource_bone._id,ResourceTypes.resource_spider_silk._id,-1]);
         _loc2_.AddAltCombo(_loc40_);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc41_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Rope._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Rope._id,-1]);
         _loc2_ = this.addReceipt("bow_bone",_mode_workbench,_loc41_,ResourceTypes.tool_bow_wood,"",1,true);
         var _loc42_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.resource_spider_silk._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.resource_spider_silk._id,-1]);
         _loc2_.AddAltCombo(_loc42_);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc43_:Vector.<int> = Vector.<int>([ResourceTypes.res_MetalPart._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.resource_feather._id]);
         _loc2_ = this.addReceipt("arrow_iron",_mode_workbench,_loc43_,ResourceTypes.resource_arrow_iron,"",10,true);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc44_:Vector.<int> = Vector.<int>([ResourceTypes.resource_bone._id,-1,-1,-1,ResourceTypes.resource_bone._id,-1,-1,-1,ResourceTypes.resource_feather._id]);
         _loc2_ = this.addReceipt("arrow_bone",_mode_workbench,_loc44_,ResourceTypes.resource_arrow_bone,"",10,true);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc45_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.resource_feather._id]);
         _loc2_ = this.addReceipt("arrow_wood",_mode_workbench,_loc45_,ResourceTypes.resource_arrow_wood,"",10,true);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc46_:Vector.<int> = Vector.<int>([ResourceTypes.resource_spider_part._id,-1,ResourceTypes.resource_spider_part._id,ResourceTypes.resource_spider_part._id,ResourceTypes.resource_spider_part._id,ResourceTypes.resource_spider_part._id,ResourceTypes.resource_spider_part._id,ResourceTypes.resource_spider_part._id,ResourceTypes.resource_spider_part._id]);
         _loc2_ = this.addReceipt("armor_spider",_mode_workbench,_loc46_,ResourceTypes.armor_spider,"",1,true);
         _loc2_._CraftTime = _craftTimeLong;
         _loc2_._only_in_full_version = true;
         var _loc47_:Vector.<int> = Vector.<int>([ResourceTypes.resource_eti_claw._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.resource_eti_claw._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,-1,-1,-1]);
         var _loc48_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.resource_eti_claw._id,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.resource_eti_claw._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("noordi_helm",_mode_anvil,_loc47_,ResourceTypes.helm_noordi,"",1,true);
         _loc2_.AddAltCombo(_loc48_);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc49_:Vector.<int> = Vector.<int>([ResourceTypes.resource_old_wood._id,ResourceTypes.resource_leaf_forest._id,ResourceTypes.resource_leaf_forest._id]);
         _loc2_ = this.addReceipt("ring_elder",_mode_workbench,_loc49_,ResourceTypes.resource_ring_goblin_wood,"",1,false);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc50_:Vector.<int> = Vector.<int>([ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,-1,ResourceTypes.resource_old_wood._id,-1,-1,-1]);
         var _loc51_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,-1,ResourceTypes.resource_old_wood._id]);
         _loc2_ = this.addReceipt("elder_helm",_mode_workbench,_loc50_,ResourceTypes.resource_heml_goblin_wood,"",1,true);
         _loc2_.AddAltCombo(_loc51_);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc52_:Vector.<int> = Vector.<int>([ResourceTypes.resource_Mithril._id]);
         _loc2_ = this.addReceipt("Mithril Ingot",_mode_stove,_loc52_,ResourceTypes.resource_Mithril_ingot,"",5,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc53_:Vector.<int> = Vector.<int>([ResourceTypes.resource_Mithril_ingot._id,-1,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.resource_Mithril_ingot._id]);
         _loc2_ = this.addReceipt("Mithril armor",_mode_anvil,_loc53_,ResourceTypes.armor_Mithril,"",1);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc54_:Vector.<int> = Vector.<int>([ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.resource_Mithril_ingot._id,-1,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,-1,-1,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Mithril Pickaxe",_mode_anvil,_loc54_,ResourceTypes.tool_pickaxeMithril);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc55_:Vector.<int> = Vector.<int>([ResourceTypes.resource_Mithril_ingot._id,-1,-1,-1,ResourceTypes.res_Iron_ingot._id,-1,-1,-1,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Mithril  Shovel",_mode_anvil,_loc55_,ResourceTypes.tool_shovelMithril);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc56_:Vector.<int> = Vector.<int>([ResourceTypes.resource_Mithril_ingot._id,-1,-1,ResourceTypes.resource_Mithril_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,-1,-1,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Mithril Axe",_mode_anvil,_loc56_,ResourceTypes.tool_AxeMithril);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc57_:Vector.<int> = Vector.<int>([ResourceTypes.resource_Mithril_ingot._id,-1,-1,-1,ResourceTypes.resource_Mithril_ingot._id,-1,-1,-1,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Mithril  Sword",_mode_anvil,_loc57_,ResourceTypes.tool_swordMithril);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc58_:Vector.<int> = Vector.<int>([ResourceTypes.resource_pumpkin._id,ResourceTypes.res_Torch._id]);
         _loc2_ = this.addReceipt("Pumpkin",_mode_workbench,_loc58_,ResourceTypes.resource_hwpumpkin,"",1,false);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc59_:Vector.<int> = Vector.<int>([-1,ResourceTypes.resource_fir_brench._id,-1,ResourceTypes.resource_fir_brench._id,ResourceTypes.resource_supercrystal._id,ResourceTypes.resource_fir_brench._id,-1,ResourceTypes.res_Wood._id,-1]);
         _loc2_ = this.addReceipt("fir_ne",_mode_workbench,_loc59_,ResourceTypes.resource_fir_ne,"");
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeLong;
         var _loc60_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalBlue._id,ResourceTypes.res_crystalRed._id]);
         _loc2_ = this.addReceipt("supercrystal",_mode_workbench,_loc60_,ResourceTypes.resource_supercrystal,"",1,false);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc61_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_crystalBlue._id,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("bluetorch",_mode_anvil,_loc61_,ResourceTypes.resource_bluetorch,"",1,false);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc62_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalRed._id,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("redtorch",_mode_anvil,_loc62_,ResourceTypes.resource_redtorch,"",1,false);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc63_:Vector.<int> = Vector.<int>([ResourceTypes.resource_supercrystal._id,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("redbluetorch",_mode_anvil,_loc63_,ResourceTypes.resource_blueredtorch,"",1,false);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc64_:Vector.<int> = Vector.<int>([ResourceTypes.res_Honey_pot._id,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("ledenec",_mode_stove,_loc64_,ResourceTypes.resource_nestick,"",1,false);
         _loc2_._only_in_full_version = true;
         _loc2_._CraftTime = _craftTimeMiddle;
      }
      
      private function MakeCampReceipts() : void
      {
         var _loc1_:Vector.<int> = null;
         var _loc2_:CraftReceipt = null;
         _loc1_ = Vector.<int>([ResourceTypes.res_Meat._id]);
         _loc2_ = this.addReceipt("Meat Cooked",_mode_camp,_loc1_,ResourceTypes.res_Meat_cooked,"",1);
         _receipts_mode_stove.push(_loc2_);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc1_ = Vector.<int>([ResourceTypes.res_rabbitMeat._id]);
         _loc2_ = this.addReceipt("Rabbit meat Cooked",_mode_camp,_loc1_,ResourceTypes.res_rabbitCookedMeat,"",1);
         _receipts_mode_stove.push(_loc2_);
         _loc2_._CraftTime = _craftTimeMiddle;
         var _loc3_:Vector.<int> = Vector.<int>([ResourceTypes.res_Mushroom._id]);
         var _loc4_:Vector.<int> = Vector.<int>([ResourceTypes.res_mushroom_blue._id]);
         var _loc5_:Vector.<int> = Vector.<int>([ResourceTypes.res_mushroom_green._id]);
         var _loc6_:Vector.<int> = Vector.<int>([ResourceTypes.res_mushroom_red._id]);
         var _loc7_:Vector.<int> = Vector.<int>([ResourceTypes.res_mushroom_wood._id]);
         _loc2_ = this.addReceipt("Mushroom Cooked",_mode_camp,_loc3_,ResourceTypes.res_Mushroom_cooked,"",1);
         _loc2_.AddAltCombo(_loc4_);
         _loc2_.AddAltCombo(_loc5_);
         _loc2_.AddAltCombo(_loc6_);
         _loc2_.AddAltCombo(_loc7_);
         _receipts_mode_stove.push(_loc2_);
         _loc2_._CraftTime = _craftTimeMiddle;
         var _loc8_:Vector.<int> = Vector.<int>([ResourceTypes.res_FishGreen._id]);
         _loc2_ = this.addReceipt("Fish Cooked",_mode_camp,_loc8_,ResourceTypes.res_FishCooked2,"",1);
         _receipts_mode_stove.push(_loc2_);
         _loc2_._CraftTime = _craftTimeMiddle;
         var _loc9_:Vector.<int> = Vector.<int>([ResourceTypes.res_FishSilver._id]);
         _loc2_ = this.addReceipt("Fish Cooked",_mode_camp,_loc9_,ResourceTypes.res_FishCooked,"",1);
         _receipts_mode_stove.push(_loc2_);
         _loc2_._CraftTime = _craftTimeMiddle;
      }
      
      private function MakeAnvilReceipts() : void
      {
         var _loc2_:CraftReceipt = null;
         var _loc1_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Metal part",_mode_anvil,_loc1_,ResourceTypes.res_MetalPart,"",8,false);
         _loc2_._only_in_full_version = true;
         var _loc3_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_MetalPart._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1]);
         var _loc4_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_MetalPart._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id]);
         _loc2_ = this.addReceipt("Iron door",_mode_anvil,_loc3_,ResourceTypes.res_ironDoor,"",1);
         _loc2_.AddAltCombo(_loc4_);
         _loc2_._CraftTime = _craftTimeMiddle;
         _loc2_._only_in_full_version = true;
         var _loc5_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         this.addReceipt("Iron Pickaxe",_mode_anvil,_loc5_,ResourceTypes.tool_Pickaxe_iron);
         var _loc6_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         this.addReceipt("Iron Shovel",_mode_anvil,_loc6_,ResourceTypes.tool_Shovel_iron);
         var _loc7_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,-1,-1,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         this.addReceipt("Iron Axe",_mode_anvil,_loc7_,ResourceTypes.tool_Axe_iron);
         var _loc8_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,-1,-1,-1,ResourceTypes.res_Iron_ingot._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         this.addReceipt("Iron Sword",_mode_anvil,_loc8_,ResourceTypes.tool_Sword_iron);
         var _loc9_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Titan_ingot._id,-1,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Titanium Pickaxe",_mode_anvil,_loc9_,ResourceTypes.tool_Pickaxe_titan);
         _loc2_._only_in_full_version = true;
         var _loc10_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan_ingot._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Titanium Shovel",_mode_anvil,_loc10_,ResourceTypes.tool_Shovel_titan);
         _loc2_._only_in_full_version = true;
         var _loc11_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan_ingot._id,-1,-1,ResourceTypes.res_Titan_ingot._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Titanium Axe",_mode_anvil,_loc11_,ResourceTypes.tool_Axe_titan);
         _loc2_._only_in_full_version = true;
         var _loc12_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan_ingot._id,-1,-1,-1,ResourceTypes.res_Titan_ingot._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Titanium Sword",_mode_anvil,_loc12_,ResourceTypes.tool_Sword_titan);
         _loc2_._only_in_full_version = true;
         var _loc13_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Obsidian_ingot._id,-1,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Gold Pickaxe",_mode_anvil,_loc13_,ResourceTypes.tool_Pickaxe_obsidian);
         _loc2_._only_in_full_version = true;
         var _loc14_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian_ingot._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Gold Shovel",_mode_anvil,_loc14_,ResourceTypes.tool_Shovel_obsidian);
         _loc2_._only_in_full_version = true;
         var _loc15_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian_ingot._id,-1,-1,ResourceTypes.res_Obsidian_ingot._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Gold Axe",_mode_anvil,_loc15_,ResourceTypes.tool_Axe_obsidian);
         _loc2_._only_in_full_version = true;
         var _loc16_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian_ingot._id,-1,-1,-1,ResourceTypes.res_Obsidian_ingot._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Gold Sword",_mode_anvil,_loc16_,ResourceTypes.tool_Sword_obsidian);
         _loc2_._only_in_full_version = true;
         var _loc17_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalRed._id,ResourceTypes.res_crystalRed._id,-1,ResourceTypes.res_crystalRed._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Crystal red Pickaxe",_mode_anvil,_loc17_,ResourceTypes.tool_Pickaxe_magma);
         _loc2_._only_in_full_version = true;
         var _loc18_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalRed._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Crystal red  Shovel",_mode_anvil,_loc18_,ResourceTypes.tool_Shovel_magma);
         _loc2_._only_in_full_version = true;
         var _loc19_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalRed._id,-1,-1,ResourceTypes.res_crystalRed._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Crystal red  Axe",_mode_anvil,_loc19_,ResourceTypes.tool_Axe_magma);
         _loc2_._only_in_full_version = true;
         var _loc20_:Vector.<int> = Vector.<int>([ResourceTypes.res_crystalRed._id,-1,-1,-1,ResourceTypes.res_crystalRed._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Crystal red  Sword",_mode_anvil,_loc20_,ResourceTypes.tool_Sword_magma);
         _loc2_._only_in_full_version = true;
         var _loc21_:int = int(_receipts_mode_anvil.length);
         var _loc22_:int = 0;
         while(_loc22_ < _loc21_)
         {
            if(_receipts_mode_anvil[int(_loc22_)] != null)
            {
               _receipts_mode_anvil[int(_loc22_)]._CraftTime = _craftTimeShort;
            }
            _loc22_++;
         }
      }
      
      private function MakeAlchemyReceipts() : void
      {
         var _loc2_:CraftReceipt = null;
         var _loc1_:Vector.<int> = Vector.<int>([ResourceTypes.res_Pot._id,ResourceTypes.res_Honey_piece._id]);
         _loc2_ = this.addReceipt("Honey Pot",_mode_alchemy,_loc1_,ResourceTypes.res_Honey_pot,"",1,false);
         _loc2_._only_in_full_version = true;
         var _loc3_:Vector.<int> = Vector.<int>([ResourceTypes.res_Pot._id,ResourceTypes.res_Berries._id]);
         _loc2_ = this.addReceipt("Jam Pot",_mode_alchemy,_loc3_,ResourceTypes.res_jam,"",1,false);
         _loc2_._only_in_full_version = true;
         var _loc4_:Vector.<int> = Vector.<int>([ResourceTypes.res_apple._id,ResourceTypes.res_Wheat._id,ResourceTypes.res_Grass._id]);
         _loc2_ = this.addReceipt("Animal food",_mode_alchemy,_loc4_,ResourceTypes.res_animalfood,"",1,false);
         _loc2_._only_in_full_version = true;
      }
      
      private function MakeStoveReceipts() : void
      {
         var _loc2_:CraftReceipt = null;
         var _loc1_:Vector.<int> = Vector.<int>([ResourceTypes.res_Sand._id]);
         _loc2_ = this.addReceipt("Glass",_mode_stove,_loc1_,ResourceTypes.res_Glass,"",1,false);
         _loc2_._CraftTime = _craftTimeLong;
         var _loc3_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron._id]);
         _loc2_ = this.addReceipt("Iron Ingot",_mode_stove,_loc3_,ResourceTypes.res_Iron_ingot,"",7,false);
         _loc2_._CraftTime = _craftTimeShort;
         var _loc4_:Vector.<int> = Vector.<int>([ResourceTypes.res_Titan._id]);
         _loc2_ = this.addReceipt("Titan Ingot",_mode_stove,_loc4_,ResourceTypes.res_Titan_ingot,"",6,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc5_:Vector.<int> = Vector.<int>([ResourceTypes.res_Obsidian._id]);
         _loc2_ = this.addReceipt("Dark Ingot",_mode_stove,_loc5_,ResourceTypes.res_Obsidian_ingot,"",5,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc6_:Vector.<int> = Vector.<int>([ResourceTypes.res_Flour._id,ResourceTypes.res_Flour._id,ResourceTypes.res_Flour._id]);
         _loc2_ = this.addReceipt("Bread",_mode_stove,_loc6_,ResourceTypes.res_Bread,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc7_:Vector.<int> = Vector.<int>([ResourceTypes.res_bark._id,-1,-1,ResourceTypes.res_Glass._id,-1,-1,ResourceTypes.res_Glass._id,-1,-1]);
         _loc2_ = this.addReceipt("Flask",_mode_stove,_loc7_,ResourceTypes.res_Flask,"",1,false);
         _loc2_._CraftTime = _craftTimeShort;
         _loc2_._only_in_full_version = true;
         var _loc8_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wood._id]);
         _loc2_ = this.addReceipt("Coal",_mode_stove,_loc8_,ResourceTypes.res_Coal,"",1,false);
         _loc2_._CraftTime = _craftTimeLong;
      }
      
      private function MakeHandReceipts() : void
      {
         var _loc2_:CraftReceipt = null;
         var _loc1_:Vector.<int> = Vector.<int>([ResourceTypes.res_Branch._id]);
         _loc2_ = this.addReceipt("Stick",_mode_hand,_loc1_,ResourceTypes.res_Stick,"",3);
         _loc2_._visible = true;
         var _loc3_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wood._id]);
         _loc2_ = this.addReceipt("Wood Plank",_mode_hand,_loc3_,ResourceTypes.res_Wooden_plank,"",3);
         _loc2_._visible = true;
         var _loc4_:Vector.<int> = Vector.<int>([ResourceTypes.res_Coal._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,-1]);
         _loc2_ = this.addReceipt("Torch",_mode_hand,_loc4_,ResourceTypes.res_Torch,"",1,false);
         _loc2_._visible = true;
         var _loc5_:Vector.<int> = Vector.<int>([-1,-1,-1,-1,ResourceTypes.res_Grass._id,-1,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id]);
         var _loc6_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Grass._id,-1,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,-1,-1,-1]);
         _loc2_ = this.addReceipt("Campfire",_mode_hand,_loc5_,ResourceTypes.res_Campfire,"");
         _loc2_.AddAltCombo(_loc6_);
         _loc2_._visible = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc7_:Vector.<int> = Vector.<int>([-1,-1,-1,-1,ResourceTypes.res_Coal._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Stone._id]);
         _loc2_ = this.addReceipt("Campfire Ench",_mode_hand,_loc7_,ResourceTypes.res_CampfireStones,"");
         _loc2_._visible = true;
         _loc2_._CraftTime = _craftTimeMiddle;
         var _loc8_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Wood Pickaxe",_mode_hand,_loc8_,ResourceTypes.tool_Pickaxe_wood);
         _loc2_._visible = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc9_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Wood Shovel",_mode_hand,_loc9_,ResourceTypes.tool_Shovel_wood);
         _loc2_._CraftTime = _craftTimeShort;
         var _loc10_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,-1,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Wood Axe",_mode_hand,_loc10_,ResourceTypes.tool_Axe_wood);
         _loc2_._visible = true;
         _loc2_._CraftTime = _craftTimeShort;
         var _loc11_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Wood Hammer",_mode_hand,_loc11_,ResourceTypes.tool_Hammer_wood);
         _loc2_._CraftTime = _craftTimeShort;
         var _loc12_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,-1,-1,-1,ResourceTypes.res_Wooden_plank._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Wood Sword",_mode_hand,_loc12_,ResourceTypes.tool_Sword_wood);
         _loc2_._CraftTime = _craftTimeShort;
         var _loc13_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Wood Spear",_mode_hand,_loc13_,ResourceTypes.tool_Spear_wood);
         _loc2_._CraftTime = _craftTimeShort;
         var _loc14_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,-1,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Stick._id]);
         _loc2_ = this.addReceipt("Wood Hoe",_mode_hand,_loc14_,ResourceTypes.tool_Hoe_wood);
         _loc2_._CraftTime = _craftTimeShort;
         var _loc15_:Vector.<int> = Vector.<int>([-1,ResourceTypes.tool_Hammer_wood._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wood._id,-1,ResourceTypes.res_Wood._id]);
         _loc2_ = this.addReceipt("Workbench",_mode_hand,_loc15_,ResourceTypes.res_Workbench);
         _loc2_._visible = true;
         _loc2_._CraftTime = _craftTimeLong;
         var _loc16_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_PalmLeaf._id,ResourceTypes.res_PalmLeaf._id,ResourceTypes.res_PalmLeaf._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Wood._id,ResourceTypes.res_Stick._id]);
         var _loc17_:Vector.<int> = Vector.<int>([ResourceTypes.res_PalmLeaf._id,ResourceTypes.res_PalmLeaf._id,ResourceTypes.res_PalmLeaf._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Wood._id,ResourceTypes.res_Stick._id,-1,-1,-1]);
         _loc2_ = this.addReceipt("Simple bed",_mode_hand,_loc16_,ResourceTypes.res_BedSimple);
         _loc2_.AddAltCombo(_loc17_);
         _loc2_._visible = true;
         _loc2_._CraftTime = _craftTimeMiddle;
         var _loc18_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wheat._id]);
         this.addReceipt("Wheat grains",_mode_hand,_loc18_,ResourceTypes.res_GrainsWheat,"",1,false);
         var _loc19_:Vector.<int> = Vector.<int>([ResourceTypes.res_GrainsWheat._id,ResourceTypes.res_GrainsWheat._id,ResourceTypes.res_GrainsWheat._id]);
         this.addReceipt("Flour",_mode_hand,_loc19_,ResourceTypes.res_Flour,"",1,false);
         var _loc20_:int = int(_receipts_mode_hand.length);
         var _loc21_:int = 0;
         while(_loc21_ < _loc20_)
         {
            if(_receipts_mode_hand[int(_loc21_)] != null)
            {
               _receipts_mode_hand[int(_loc21_)]._visible = true;
            }
            _loc21_++;
         }
      }
      
      private function MakeWorkbenchReceipts() : void
      {
         var _loc5_:CraftReceipt = null;
         var _loc1_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id]);
         this.addReceipt("Stick",_mode_workbench,_loc1_,ResourceTypes.res_Stick,"",3,false);
         var _loc2_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,-1,-1]);
         var _loc3_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,-1,-1,-1,-1,-1]);
         var _loc4_:Vector.<int> = Vector.<int>([-1,-1,-1,-1,-1,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc5_ = this.addReceipt("Wooden floor",_mode_workbench,_loc2_,ResourceTypes.res_Wooden_floor,"",1);
         _loc5_.AddAltCombo(_loc3_);
         _loc5_.AddAltCombo(_loc4_);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc6_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1]);
         var _loc7_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc5_ = this.addReceipt("Wooden wall",_mode_workbench,_loc6_,ResourceTypes.res_Wooden_wall,"",1);
         _loc5_.AddAltCombo(_loc7_);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc8_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Glass._id,ResourceTypes.res_Glass._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1]);
         var _loc9_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Glass._id,ResourceTypes.res_Glass._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc5_ = this.addReceipt("Wooden wall with window",_mode_workbench,_loc8_,ResourceTypes.res_Wooden_wall_window,"",1);
         _loc5_.AddAltCombo(_loc9_);
         _loc5_._CraftTime = _craftTimeMiddle;
         _loc5_._only_in_full_version = true;
         var _loc10_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_MetalPart._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1]);
         var _loc11_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_MetalPart._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc5_ = this.addReceipt("Wooden door",_mode_workbench,_loc10_,ResourceTypes.res_Wooden_door,"",1);
         _loc5_.AddAltCombo(_loc11_);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc12_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Table",_mode_workbench,_loc12_,ResourceTypes.res_TableWood,"",1);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc13_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,-1,-1,-1,-1,-1,-1]);
         _loc5_ = this.addReceipt("Stool",_mode_workbench,_loc13_,ResourceTypes.res_Stool,"",1,false);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc14_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Fence",_mode_workbench,_loc14_,ResourceTypes.res_Fence,"",1);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc15_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,ResourceTypes.res_MetalPart._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Fence Gate",_mode_workbench,_loc15_,ResourceTypes.res_Fence_door,"",1);
         _loc5_._CraftTime = _craftTimeLong;
         var _loc16_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,-1,-1]);
         var _loc17_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,-1,-1,-1,-1,-1]);
         var _loc18_:Vector.<int> = Vector.<int>([-1,-1,-1,-1,-1,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id]);
         _loc5_ = this.addReceipt("Stone floor",_mode_workbench,_loc16_,ResourceTypes.res_Stone_floor,"",1);
         _loc5_.AddAltCombo(_loc17_);
         _loc5_.AddAltCombo(_loc18_);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc19_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1]);
         var _loc20_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id]);
         _loc5_ = this.addReceipt("Stone wall",_mode_workbench,_loc19_,ResourceTypes.res_Stone_wall,"",1);
         _loc5_.AddAltCombo(_loc20_);
         _loc5_._CraftTime = _craftTimeMiddle;
         var _loc21_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,ResourceTypes.res_Glass._id,ResourceTypes.res_Glass._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1]);
         var _loc22_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,ResourceTypes.res_Glass._id,ResourceTypes.res_Glass._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id]);
         _loc5_ = this.addReceipt("Stone wall with window",_mode_workbench,_loc21_,ResourceTypes.res_Stone_wall_window,"",1);
         _loc5_.AddAltCombo(_loc22_);
         _loc5_._CraftTime = _craftTimeMiddle;
         var _loc23_:Vector.<int> = Vector.<int>([ResourceTypes.res_papirus._id,ResourceTypes.res_papirus._id,ResourceTypes.res_papirus._id]);
         _loc5_ = this.addReceipt("Paper",_mode_workbench,_loc23_,ResourceTypes.res_paper,"",1,false);
         _loc5_._CraftTime = _craftTimeMiddle;
         _loc5_._only_in_full_version = true;
         var _loc24_:Vector.<int> = Vector.<int>([ResourceTypes.res_paper._id,ResourceTypes.res_paper._id,ResourceTypes.res_paper._id]);
         _loc5_ = this.addReceipt("Book",_mode_workbench,_loc24_,ResourceTypes.res_book,"",1,false);
         _loc5_._CraftTime = _craftTimeLong;
         _loc5_._only_in_full_version = true;
         var _loc25_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_book._id,ResourceTypes.res_book._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1]);
         var _loc26_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_book._id,ResourceTypes.res_book._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc5_ = this.addReceipt("Book shelf",_mode_workbench,_loc25_,ResourceTypes.res_Bookshelf,"",1);
         _loc5_.AddAltCombo(_loc26_);
         _loc5_._CraftTime = _craftTimeLong;
         _loc5_._only_in_full_version = true;
         var _loc27_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Stone Pickaxe",_mode_workbench,_loc27_,ResourceTypes.tool_Pickaxe_stone);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc28_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,-1,-1,-1,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Stone Shovel",_mode_workbench,_loc28_,ResourceTypes.tool_Shovel_stone);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc29_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,-1,-1,ResourceTypes.res_Stone._id,ResourceTypes.res_Stick._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Stone Axe",_mode_workbench,_loc29_,ResourceTypes.tool_Axe_stone);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc30_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,-1,-1,-1,ResourceTypes.res_Stone._id,-1,-1,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Stone Sword",_mode_workbench,_loc30_,ResourceTypes.tool_Sword_stone);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc31_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Coal._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id]);
         _loc5_ = this.addReceipt("Stove",_mode_workbench,_loc31_,ResourceTypes.res_Stove);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc32_:Vector.<int> = Vector.<int>([ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id,-1,ResourceTypes.res_Iron_ingot._id]);
         _loc5_ = this.addReceipt("Anvil",_mode_workbench,_loc32_,ResourceTypes.res_Anvil);
         _loc5_._CraftTime = _craftTimeShort;
         var _loc33_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id]);
         _loc5_ = this.addReceipt("Rope",_mode_workbench,_loc33_,ResourceTypes.res_Rope,"",1,false);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc34_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id,-1,-1,-1,-1,-1,-1]);
         var _loc35_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id,-1,-1,-1]);
         var _loc36_:Vector.<int> = Vector.<int>([-1,-1,-1,-1,-1,-1,ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id]);
         _loc5_ = this.addReceipt("Cloth",_mode_workbench,_loc34_,ResourceTypes.res_cloth,"",1);
         _loc5_.AddAltCombo(_loc35_);
         _loc5_.AddAltCombo(_loc36_);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc37_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,-1,-1,-1,-1]);
         var _loc38_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,-1]);
         _loc5_ = this.addReceipt("Pot",_mode_workbench,_loc37_,ResourceTypes.res_Pot,"",1);
         _loc5_.AddAltCombo(_loc38_);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc39_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stick._id,-1,-1,ResourceTypes.res_Rope._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_MetalPart._id,-1,ResourceTypes.res_Stick._id]);
         var _loc40_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stick._id,-1,-1,ResourceTypes.resource_spider_silk._id,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_MetalPart._id,-1,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Fishing rod",_mode_workbench,_loc39_,ResourceTypes.res_Fishingrod,"",1);
         _loc5_.AddAltCombo(_loc40_);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc41_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Pot._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wood._id,-1,ResourceTypes.res_Wood._id]);
         _loc5_ = this.addReceipt("alchemytable",_mode_workbench,_loc41_,ResourceTypes.res_AlchemyTable);
         _loc5_._CraftTime = _craftTimeLong;
         _loc5_._only_in_full_version = true;
         var _loc42_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_Coal._id,-1,-1,ResourceTypes.res_Stick._id,-1,ResourceTypes.res_Stick._id,ResourceTypes.res_Wood._id,ResourceTypes.res_Stick._id]);
         _loc5_ = this.addReceipt("Lamp",_mode_workbench,_loc42_,ResourceTypes.res_Lamp,"",1);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc43_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_MetalPart._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc5_ = this.addReceipt("Chest",_mode_workbench,_loc43_,ResourceTypes.res_Chest,"",1,true);
         _loc5_._CraftTime = _craftTimeShort;
         _loc5_._only_in_full_version = true;
         var _loc44_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id]);
         var _loc45_:Vector.<int> = Vector.<int>([ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,ResourceTypes.res_Stick._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Stick._id,-1,-1,-1]);
         _loc5_ = this.addReceipt("Bed",_mode_workbench,_loc44_,ResourceTypes.res_Bed);
         _loc5_.AddAltCombo(_loc45_);
         _loc5_._only_in_full_version = true;
         _loc5_._CraftTime = _craftTimeLong;
         var _loc46_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,-1,-1,-1]);
         var _loc47_:Vector.<int> = Vector.<int>([ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,-1,-1,-1,-1,-1,-1]);
         var _loc48_:Vector.<int> = Vector.<int>([-1,-1,-1,-1,-1,-1,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id,ResourceTypes.res_cloth._id]);
         _loc5_ = this.addReceipt("Carpet",_mode_workbench,_loc46_,ResourceTypes.res_carpet);
         _loc5_.AddAltCombo(_loc47_);
         _loc5_.AddAltCombo(_loc48_);
         _loc5_._CraftTime = _craftTimeLong;
         _loc5_._only_in_full_version = true;
         var _loc49_:Vector.<int> = Vector.<int>([ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1]);
         var _loc50_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id]);
         _loc5_ = this.addReceipt("Obsidian wall",_mode_workbench,_loc49_,ResourceTypes.res_obsidianWall);
         _loc5_.AddAltCombo(_loc50_);
         _loc5_._CraftTime = _craftTimeMiddle;
         _loc5_._only_in_full_version = true;
         var _loc51_:Vector.<int> = Vector.<int>([ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,ResourceTypes.res_Glass._id,ResourceTypes.res_Glass._id,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1]);
         var _loc52_:Vector.<int> = Vector.<int>([-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,ResourceTypes.res_Glass._id,ResourceTypes.res_Glass._id,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id]);
         _loc5_ = this.addReceipt("Obsidian wall window",_mode_workbench,_loc51_,ResourceTypes.res_obsidianWallWindow,"",1);
         _loc5_.AddAltCombo(_loc52_);
         _loc5_._CraftTime = _craftTimeMiddle;
         _loc5_._only_in_full_version = true;
         var _loc53_:Vector.<int> = Vector.<int>([-1,-1,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,-1,-1]);
         var _loc54_:Vector.<int> = Vector.<int>([ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,-1,-1,-1,-1,-1,-1]);
         var _loc55_:Vector.<int> = Vector.<int>([-1,-1,-1,-1,-1,-1,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id,ResourceTypes.res_darkStone._id]);
         _loc5_ = this.addReceipt("Obsidian floor",_mode_workbench,_loc53_,ResourceTypes.res_obsidianFloor,"",1);
         _loc5_.AddAltCombo(_loc54_);
         _loc5_.AddAltCombo(_loc55_);
         _loc5_._CraftTime = _craftTimeMiddle;
         _loc5_._only_in_full_version = true;
         var _loc56_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,ResourceTypes.res_Flower_blue._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_grassDirt._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id]);
         _loc5_ = this.addReceipt("Flowerbed blue",_mode_workbench,_loc56_,ResourceTypes.res_flowerBedBlue,"",1);
         _loc5_._CraftTime = _craftTimeLong;
         _loc5_._only_in_full_version = true;
         var _loc57_:Vector.<int> = Vector.<int>([ResourceTypes.res_Stone._id,ResourceTypes.res_Flower_red._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_grassDirt._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id,ResourceTypes.res_Stone._id]);
         _loc5_ = this.addReceipt("Flowerbed red",_mode_workbench,_loc57_,ResourceTypes.res_flowerBedRed,"",1);
         _loc5_._CraftTime = _craftTimeLong;
         _loc5_._only_in_full_version = true;
         var _loc58_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id]);
         _loc5_ = this.addReceipt("box",_mode_workbench,_loc58_,ResourceTypes.res_box,"",1);
         _loc5_._CraftTime = _craftTimeMiddle;
         var _loc59_:Vector.<int> = Vector.<int>([ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,-1,ResourceTypes.res_Wooden_plank._id,-1]);
         _loc5_ = this.addReceipt("box",_mode_workbench,_loc59_,ResourceTypes.res_barrel,"",1);
         _loc5_._CraftTime = _craftTimeLong;
         _loc5_._only_in_full_version = true;
         var _loc60_:int = int(_receipts_mode_hand.length);
         var _loc61_:int = 0;
         while(_loc61_ < _loc60_ - 2)
         {
            if(_receipts_mode_hand[int(_loc61_)] != null)
            {
               _receipts_mode_workbench.push(_receipts_mode_hand[int(_loc61_)]);
            }
            _loc61_++;
         }
      }
      
      private function addReceipt(param1:String, param2:uint, param3:*, param4:ResourceType, param5:String = "", param6:int = 1, param7:Boolean = true) : CraftReceipt
      {
         var _loc8_:CraftReceipt = new CraftReceipt(param1,param2,param3,param4,param5,param6,param7);
         switch(param2)
         {
            case _mode_hand:
               _receipts_mode_hand.push(_loc8_);
               break;
            case _mode_workbench:
               _receipts_mode_workbench.push(_loc8_);
               break;
            case _mode_alchemy:
               _receipts_mode_alchemy.push(_loc8_);
               break;
            case _mode_stove:
               _receipts_mode_stove.push(_loc8_);
               break;
            case _mode_camp:
               _receipts_mode_camp.push(_loc8_);
               break;
            case _mode_anvil:
               _receipts_mode_anvil.push(_loc8_);
         }
         _AllReceipts.push(_loc8_);
         return _loc8_;
      }
      
      public function Save() : RecipesSave
      {
         var _loc1_:RecipesSave = new RecipesSave();
         _loc1_.InsertRecipes(_AllReceipts);
         return _loc1_;
      }
      
      public function Load(param1:RecipesSave) : void
      {
         param1.LoadRecipes(_AllReceipts);
      }
      
      public function CheckResourceCombo(param1:*) : CraftResult
      {
         var _loc2_:Vector.<CraftReceipt> = null;
         switch(this._mode)
         {
            case _mode_hand:
               _loc2_ = _receipts_mode_hand;
               break;
            case _mode_workbench:
               _loc2_ = _receipts_mode_workbench;
               break;
            case _mode_alchemy:
               _loc2_ = _receipts_mode_alchemy;
               break;
            case _mode_stove:
               _loc2_ = _receipts_mode_stove;
               break;
            case _mode_anvil:
               _loc2_ = _receipts_mode_anvil;
               break;
            case _mode_camp:
               _loc2_ = _receipts_mode_camp;
         }
         var _loc3_:String = CraftReceipt.CraftReceiptStr(param1);
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = int(_loc2_.length);
         var _loc10_:int = int(param1.length);
         var _loc11_:int = 0;
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = false;
         var _loc14_:Vector.<Boolean> = new Vector.<Boolean>(9,true);
         _loc7_ = 0;
         while(_loc7_ < 9)
         {
            _loc14_[int(_loc7_)] = false;
            _loc7_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc9_)
         {
            if(_loc4_ == 3)
            {
            }
            if(_loc2_[_loc4_]._positionMean == true)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc2_[int(_loc4_)]._resource_ids_str_l)
               {
                  if(_loc2_[_loc4_]._resource_ids_str[int(_loc8_)] == _loc3_)
                  {
                     return new CraftResult(_loc2_[int(_loc4_)]._result_res,_loc2_[int(_loc4_)]._result_count,_loc2_[int(_loc4_)]);
                  }
                  _loc8_++;
               }
            }
            else
            {
               _loc12_ = true;
               _loc11_ = int(_loc2_[_loc4_]._resource_ids.length);
               _loc6_ = 0;
               while(_loc6_ < _loc11_)
               {
                  if(_loc2_[int(_loc4_)]._resource_ids[int(_loc6_)] != -1)
                  {
                     _loc13_ = false;
                     _loc5_ = 0;
                     while(_loc5_ < _loc10_)
                     {
                        if(_loc14_[int(_loc5_)] != true)
                        {
                           if(param1[int(_loc5_)] != -1)
                           {
                              if(_loc2_[int(_loc4_)]._resource_ids[int(_loc6_)] == param1[int(_loc5_)])
                              {
                                 _loc13_ = true;
                                 _loc14_[int(_loc5_)] = true;
                                 break;
                              }
                           }
                        }
                        _loc5_++;
                     }
                     if(_loc13_ == false)
                     {
                        _loc12_ = false;
                        break;
                     }
                  }
                  _loc6_++;
               }
               _loc5_ = 0;
               while(_loc5_ < _loc10_)
               {
                  if(param1[int(_loc5_)] != -1 && _loc14_[int(_loc5_)] == false)
                  {
                     _loc12_ = false;
                     break;
                  }
                  _loc5_++;
               }
               if(_loc12_)
               {
                  return new CraftResult(_loc2_[_loc4_]._result_res,_loc2_[_loc4_]._result_count,_loc2_[_loc4_]);
               }
               _loc7_ = 0;
               while(_loc7_ < 9)
               {
                  _loc14_[int(_loc7_)] = false;
                  _loc7_++;
               }
            }
            _loc4_++;
         }
         return null;
      }
   }
}

