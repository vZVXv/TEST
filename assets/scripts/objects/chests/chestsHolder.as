package objects.chests
{
   import objects.resources.ResourceType;
   import ui.inventoryItem;
   import world.Map;
   
   public class chestsHolder
   {
      
      public var _chests:Vector.<chest>;
      
      public var _chest_active:chest;
      
      internal var chests_temp:Vector.<chest>;
      
      public function chestsHolder()
      {
         super();
         this._chests = new Vector.<chest>();
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         if(this._chests == null)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < this._chests.length)
         {
            this._chests[_loc1_].Destroy();
            this._chests[_loc1_] = null;
            _loc1_++;
         }
         if(this.chests_temp != null)
         {
            _loc1_ = 0;
            while(_loc1_ < this.chests_temp.length)
            {
               this.chests_temp[_loc1_] = null;
               _loc1_++;
            }
         }
         this.chests_temp = null;
         this._chests = null;
         this._chest_active = null;
      }
      
      public function AddChest(param1:int, param2:int, param3:int, param4:Boolean = false) : *
      {
         if(this._chests == null)
         {
            return;
         }
         var _loc5_:chest = new chest();
         _loc5_._x = param1;
         _loc5_._y = param2;
         _loc5_._capacity = param3;
         if(param4)
         {
            _loc5_._capacity = 1;
         }
         this._chests.push(_loc5_);
      }
      
      public function CheckChestInCell(param1:int, param2:int) : int
      {
         var _loc3_:int = int(this._chests.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(this._chests[int(_loc4_)]._x == param1 && this._chests[int(_loc4_)]._y == param2)
            {
               return _loc4_;
            }
            _loc4_++;
         }
         return -1;
      }
      
      public function FindChestTypeAndPlaceItem(param1:int, param2:int, param3:int, param4:int, param5:int, param6:ResourceType) : Boolean
      {
         var _loc9_:inventoryItem = null;
         this.chests_temp = this.SearchChest(param1,param2,param3,param4,param5);
         var _loc7_:int = int(this.chests_temp.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            if(this.chests_temp[int(_loc8_)].CheckHasFreePlace())
            {
               _loc9_ = new inventoryItem();
               _loc9_.New(param6,1,false);
               this.chests_temp[int(_loc8_)].PutIn(_loc9_);
               return true;
            }
            _loc8_++;
         }
         return false;
      }
      
      public function SearchChest(param1:int, param2:int, param3:int, param4:int, param5:int) : Vector.<chest>
      {
         var _loc6_:chest = null;
         this.chests_temp = new Vector.<chest>();
         var _loc7_:int = int(this._chests.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc6_ = this._chests[int(_loc8_)];
            if(_loc6_._x >= param1 && _loc6_._x <= param3 && _loc6_._y >= param2 && _loc6_._y <= param4)
            {
               if(param5 == -1)
               {
                  this.chests_temp.push(_loc6_);
               }
               else if(param5 == Map._Map.block_numer[int(_loc6_._x)][int(_loc6_._y)])
               {
                  this.chests_temp.push(_loc6_);
               }
            }
            _loc8_++;
         }
         _loc6_ = null;
         return this.chests_temp;
      }
      
      public function RemoveChest(param1:int) : void
      {
         this._chests.splice(param1,1);
      }
      
      public function CheckChestIsEmpty(param1:int) : Boolean
      {
         var _loc2_:int = int(this._chests[param1]._items.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._chests[int(param1)]._items[int(_loc3_)] != null && this._chests[int(param1)]._items[int(_loc3_)]._count > 0)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      public function SetActiveChest(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         if(this._chests == null)
         {
            return;
         }
         var _loc3_:int = 0;
         while(_loc3_ < this._chests.length)
         {
            if(this._chests[_loc3_]._x == param1 && this._chests[_loc3_]._y == param2)
            {
               this._chest_active = this._chests[_loc3_];
               while(_loc4_ < 12)
               {
                  if(this._chests[_loc3_]._items[_loc4_] != null)
                  {
                     this._chests[_loc3_]._items[_loc4_]._redraw_request = true;
                  }
                  _loc4_++;
               }
               inventoryItem._redraw_request_global = true;
               return;
            }
            _loc3_++;
         }
         this._chest_active = null;
      }
      
      public function Load(param1:chestsSave) : void
      {
         this._chests = param1.GetData();
      }
      
      public function Save() : chestsSave
      {
         var _loc1_:chestsSave = new chestsSave();
         _loc1_.InsertData(this._chests);
         return _loc1_;
      }
   }
}

