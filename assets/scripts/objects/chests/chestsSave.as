package objects.chests
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   import objects.resources.ResourceTypes;
   import ui.inventoryItem;
   
   public class chestsSave implements IExternalizable
   {
      
      public var _chests:Vector.<chestSave>;
      
      public function chestsSave()
      {
         super();
         this._chests = new Vector.<chestSave>();
      }
      
      public function Print() : void
      {
      }
      
      public function InsertData(param1:Vector.<chest>) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:chestSave = null;
         this._chests = new Vector.<chestSave>();
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = int(param1[int(_loc4_)]._items.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               if(param1[int(_loc4_)]._items[int(_loc6_)] == null)
               {
                  param1[int(_loc4_)]._items[int(_loc6_)] = new inventoryItem();
                  param1[int(_loc4_)]._items[int(_loc6_)]._res_type = ResourceTypes.res_Wood;
                  _loc3_++;
               }
               _loc6_++;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc7_ = new chestSave();
            _loc7_.InsertChest(param1[_loc4_]);
            this._chests.push(_loc7_);
            _loc4_++;
         }
      }
      
      public function GetData() : Vector.<chest>
      {
         var _loc3_:chest = null;
         if(this._chests == null)
         {
            return null;
         }
         var _loc1_:Vector.<chest> = new Vector.<chest>();
         var _loc2_:int = 0;
         while(_loc2_ < this._chests.length)
         {
            _loc3_ = this._chests[_loc2_].GetItems();
            if(_loc3_ != null)
            {
               _loc1_.push(_loc3_);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeObject(this._chests);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._chests = param1.readObject();
      }
   }
}

