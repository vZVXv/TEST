package objects.creatures
{
   import flash.geom.Point;
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   import system.Rndm;
   import visual.screen;
   import world.WorldSettings;
   
   public class AborigineCreature extends CreatureBase
   {
      
      public static var TribeCenter:Point;
      
      public static var TradeItemsForMask:Vector.<ResourceType>;
      
      public static var TradeItemsForSkin:Vector.<ResourceType>;
      
      public static var TribeCenterSearched:Boolean = false;
      
      private static var distanceTribeMax:int = 3;
      
      public function AborigineCreature(param1:CreatureType)
      {
         super(param1);
         if(TradeItemsForMask == null)
         {
            TradeItemsForMask = new Vector.<ResourceType>();
            TradeItemsForMask.push(ResourceTypes.res_Recipe,ResourceTypes.res_Obsidian,ResourceTypes.equip_ring_dark);
            TradeItemsForSkin = new Vector.<ResourceType>();
            TradeItemsForSkin.push(ResourceTypes.res_FishSilver,ResourceTypes.res_Banana,ResourceTypes.res_Cocos,ResourceTypes.res_FishGreen,ResourceTypes.res_Honey_piece);
         }
      }
      
      public static function GetRandomItemTradeMask() : ResourceType
      {
         if(WorldSettings.creatures_mosters == 0)
         {
            return ResourceTypes.res_Obsidian;
         }
         if(TradeItemsForMask.length < 1)
         {
            return null;
         }
         var _loc1_:int = Rndm.integer(0,TradeItemsForMask.length);
         return TradeItemsForMask[int(_loc1_)];
      }
      
      public static function GetRandomItemTradeSkin() : ResourceType
      {
         if(TradeItemsForSkin.length < 1)
         {
            return null;
         }
         var _loc1_:int = Rndm.integer(0,TradeItemsForSkin.length);
         return TradeItemsForSkin[int(_loc1_)];
      }
      
      public static function GetRandomItemTradeBook() : ResourceType
      {
         var _loc1_:int = Rndm.integer(0,1);
         if(WorldSettings.creatures_mosters == 1)
         {
            if(_loc1_ == 0)
            {
               return ResourceTypes.res_Recipe;
            }
            return ResourceTypes.resource_Mithril;
         }
         return ResourceTypes.resource_Mithril;
      }
      
      public function PlaceInTribe() : Boolean
      {
         if(TribeCenterSearched == false)
         {
            TribeCenter = Manager.FindTribeCenter();
            TribeCenterSearched = true;
         }
         if(TribeCenter == null)
         {
            return false;
         }
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 50;
         while(_loc3_ < _loc4_)
         {
            _loc3_++;
            _loc1_ = Rndm.integer(TribeCenter.x - distanceTribeMax,TribeCenter.x + distanceTribeMax);
            _loc2_ = Rndm.integer(TribeCenter.y - distanceTribeMax,TribeCenter.y + distanceTribeMax);
            if(CheckCanFitSpace(_loc1_,_loc2_,Type.ground_water_type) && Manager.CheckCellFree(_loc1_,_loc2_))
            {
               SetPosition(_loc1_,_loc2_);
               return true;
            }
         }
         return false;
      }
      
      override public function FindNextPointToMove() : void
      {
         var _loc3_:Point = null;
         Directions.sort(randomSort);
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(_loc3_ in Directions)
         {
            _loc1_ = X + _loc3_.x;
            _loc2_ = Y + _loc3_.y;
            MoveDirectionSelected = _loc3_;
            if((this.CheckTribeDistance(_loc1_,_loc2_) || this.CheckTribeDistance2(_loc1_,_loc2_,X,Y)) && CheckCanFitSpace(_loc1_,_loc2_,Type.ground_water_type) && Manager.CheckCellFree(_loc1_,_loc2_))
            {
               X_dest = _loc1_;
               Y_dest = _loc2_;
               X_dest_real = X_dest * screen.grid_size + ShiftX;
               Y_dest_real = Y_dest * screen.grid_size + ShiftY;
               return;
            }
         }
         Running = false;
      }
      
      private function CheckTribeDistance(param1:int, param2:int) : Boolean
      {
         if(TribeCenter == null)
         {
            if(TribeCenterSearched == false)
            {
               TribeCenter = Manager.FindTribeCenter();
               TribeCenterSearched = true;
            }
            return true;
         }
         var _loc3_:int = Math.abs(TribeCenter.x - param1);
         var _loc4_:int = Math.abs(TribeCenter.y - param2);
         if(distanceTribeMax < Math.sqrt(Math.pow(_loc3_,2) + Math.pow(_loc4_,2)))
         {
            return false;
         }
         return true;
      }
      
      private function CheckTribeDistance2(param1:int, param2:int, param3:int, param4:int) : Boolean
      {
         var _loc5_:int = Math.abs(TribeCenter.x - param1);
         var _loc6_:int = Math.abs(TribeCenter.y - param2);
         var _loc7_:int = Math.sqrt(Math.pow(_loc5_,2) + Math.pow(_loc6_,2));
         var _loc8_:int = Math.abs(TribeCenter.x - param3);
         var _loc9_:int = Math.abs(TribeCenter.y - param4);
         var _loc10_:int = Math.sqrt(Math.pow(_loc8_,2) + Math.pow(_loc9_,2));
         if(_loc7_ <= _loc10_)
         {
            return true;
         }
         return false;
      }
   }
}

