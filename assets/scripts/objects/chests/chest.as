package objects.chests
{
   import objects.resources.EquipmentType;
   import objects.resources.ResourceTypes;
   import objects.resources.ToolType;
   import ui.inventoryItem;
   
   public class chest
   {
      
      public var _capacity:int = 12;
      
      public var _items:Vector.<inventoryItem>;
      
      public var _x:int = 0;
      
      public var _y:int = 0;
      
      public function chest()
      {
         super();
         this._items = new Vector.<inventoryItem>(this._capacity,true);
         var _loc1_:int = 0;
         while(_loc1_ < this._items.length)
         {
            this._items[_loc1_] = new inventoryItem();
            this._items[_loc1_].New(ResourceTypes.res_Wood,0);
            _loc1_++;
         }
      }
      
      public function Destroy() : void
      {
         if(this._items == null)
         {
            return;
         }
         var _loc1_:int = 0;
         while(_loc1_ < this._items.length)
         {
            this._items[_loc1_] = null;
            _loc1_++;
         }
         this._items = null;
      }
      
      public function CheckHasFreePlace() : Boolean
      {
         if(this._items == null)
         {
            return false;
         }
         var _loc1_:int = 0;
         while(_loc1_ < this._items.length)
         {
            if(this._items[_loc1_] == null || this._items[_loc1_]._count < 1)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function PutIn(param1:inventoryItem, param2:int = -1) : Boolean
      {
         var _loc4_:int = 0;
         if(this._items == null)
         {
            return false;
         }
         var _loc3_:int = -1;
         if(this._capacity != 1)
         {
            _loc4_ = 0;
            for(; _loc4_ < this._items.length; _loc4_++)
            {
               if(!(this._items[_loc4_] == null || this._items[_loc4_]._count < 1))
               {
                  if(param1._res_type._equipmentType != EquipmentType.NOT_EQUIPMENT)
                  {
                     break;
                  }
                  if(this._items[_loc4_]._res_type._id == param1._res_type._id)
                  {
                     if(this._items[_loc4_]._res_type._toolType != ToolType.NOT_A_TOOL)
                     {
                        if(!(this._items[_loc4_]._durability == this._items[_loc4_]._res_type._tool_durability || param1._durability == param1._res_type._tool_durability))
                        {
                           continue;
                        }
                        _loc3_ = Math.min(this._items[_loc4_]._durability,param1._durability);
                        this._items[_loc4_]._durability = _loc3_;
                     }
                     if(this._items[_loc4_].Add(param1._count))
                     {
                        if(_loc3_ > 0)
                        {
                           this._items[_loc4_]._durability = _loc3_;
                        }
                        return true;
                     }
                  }
               }
            }
         }
         if(param2 >= 0 && (this._items[param2] == null || this._items[param2]._count < 1))
         {
            this._items[param2] = param1;
            this._items[param2]._redraw_request = true;
            return true;
         }
         _loc4_ = 0;
         while(_loc4_ < this._items.length)
         {
            if(this._items[_loc4_] == null || this._items[_loc4_]._count < 1)
            {
               this._items[_loc4_] = param1;
               this._items[_loc4_]._redraw_request = true;
               return true;
            }
            _loc4_++;
         }
         return false;
      }
   }
}

