package objects.blockwatchers
{
   import objects.blocks.BlockTypes;
   
   public class BlockWatcherTypes
   {
      
      public static var _wheatWatcher:BlockWatcherType;
      
      public static var _carrotWatcher:BlockWatcherType;
      
      public static var _mushTreeWatcher:BlockWatcherType;
      
      public static var _baoTreeWatcher:BlockWatcherType;
      
      public static var _leaTreeWatcher:BlockWatcherType;
      
      public static var _palmTreeWatcher:BlockWatcherType;
      
      public static var _berriesStrub1Watcher:BlockWatcherType;
      
      public static var _berriesStrub2Watcher:BlockWatcherType;
      
      public static var _PapirusWatcher:BlockWatcherType;
      
      public static var _potatoWatcher:BlockWatcherType;
      
      public static var _cornWatcher:BlockWatcherType;
      
      public static var _latukWatcher:BlockWatcherType;
      
      public static var allTypes:Vector.<BlockWatcherType>;
      
      private static var _inited:Boolean = false;
      
      public static var globalTimerMultiplier:Number = 8;
      
      public function BlockWatcherTypes()
      {
         super();
         if(_inited)
         {
            return;
         }
         allTypes = new Vector.<BlockWatcherType>();
         var _loc1_:Vector.<int> = Vector.<int>([BlockTypes.e_seeds_wheat.block_numer,BlockTypes.i_Wheat1.block_numer,BlockTypes.i_Wheat2.block_numer,BlockTypes.i_Wheat3.block_numer]);
         _wheatWatcher = new BlockWatcherType(_loc1_,100 * globalTimerMultiplier);
         var _loc2_:Vector.<int> = Vector.<int>([BlockTypes.e_Papirus_S.block_numer,BlockTypes.e_Papirus_M.block_numer]);
         _PapirusWatcher = new BlockWatcherType(_loc2_,120);
         var _loc3_:Vector.<int> = Vector.<int>([BlockTypes.e_TreeS_ground.block_numer,BlockTypes.e_TreeM_ground.block_numer,BlockTypes.e_Tree_ground.block_numer]);
         _baoTreeWatcher = new BlockWatcherType(_loc3_,120);
         var _loc4_:Vector.<int> = Vector.<int>([BlockTypes.e_TreeS_grass.block_numer,BlockTypes.e_TreeM_grass.block_numer,BlockTypes.e_Tree_grass.block_numer]);
         _leaTreeWatcher = new BlockWatcherType(_loc4_,120);
         var _loc5_:Vector.<int> = Vector.<int>([BlockTypes.e_TreeS_sand.block_numer,BlockTypes.e_TreeM_sand.block_numer,BlockTypes.e_Tree_sand.block_numer]);
         _palmTreeWatcher = new BlockWatcherType(_loc5_,120);
         var _loc6_:Vector.<int> = Vector.<int>([BlockTypes.e_BerriesStrubYoung.block_numer,BlockTypes.e_BerriesStrubNoBerries.block_numer]);
         _berriesStrub1Watcher = new BlockWatcherType(_loc6_,120);
         var _loc7_:Vector.<int> = Vector.<int>([BlockTypes.e_BerriesStrubNoBerries.block_numer,BlockTypes.e_BerriesStrub.block_numer]);
         _berriesStrub2Watcher = new BlockWatcherType(_loc7_,120);
         var _loc8_:Vector.<int> = Vector.<int>([BlockTypes.e_seeds_carrot.block_numer,BlockTypes.i_Carrot1.block_numer,BlockTypes.i_Carrot2.block_numer,BlockTypes.i_Carrot3.block_numer]);
         _carrotWatcher = new BlockWatcherType(_loc8_,120 * globalTimerMultiplier);
         var _loc9_:Vector.<int> = Vector.<int>([BlockTypes.e_MushroomTreeS.block_numer,BlockTypes.e_MushroomTreeM.block_numer,BlockTypes.e_MushroomTree.block_numer]);
         _mushTreeWatcher = new BlockWatcherType(_loc9_,120 * globalTimerMultiplier);
         var _loc10_:Vector.<int> = Vector.<int>([BlockTypes.e_seeds_corn.block_numer,BlockTypes.e_Corn_s.block_numer,BlockTypes.e_Corn_m.block_numer,BlockTypes.e_Corn_x.block_numer]);
         _cornWatcher = new BlockWatcherType(_loc10_,160 * globalTimerMultiplier);
         var _loc11_:Vector.<int> = Vector.<int>([BlockTypes.e_seeds_potato.block_numer,BlockTypes.e_Potato_s.block_numer,BlockTypes.e_Potato_m.block_numer,BlockTypes.e_Potato_x.block_numer]);
         _potatoWatcher = new BlockWatcherType(_loc11_,140 * globalTimerMultiplier);
         var _loc12_:Vector.<int> = Vector.<int>([BlockTypes.e_seeds_latuk.block_numer,BlockTypes.e_Latuk_s.block_numer,BlockTypes.e_Latuk_m.block_numer,BlockTypes.e_Latuk_x.block_numer]);
         _latukWatcher = new BlockWatcherType(_loc12_,100 * globalTimerMultiplier);
         _inited = true;
      }
      
      public static function GetTypeByID(param1:int) : BlockWatcherType
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(allTypes.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(allTypes[int(_loc2_)]._id == param1)
            {
               return allTypes[int(_loc2_)];
            }
            _loc2_++;
         }
         return null;
      }
   }
}

