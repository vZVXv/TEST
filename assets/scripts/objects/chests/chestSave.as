package objects.chests
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   import ui.inventoryItem;
   import world.Universe;
   
   public class chestSave implements IExternalizable
   {
      
      public var _capacity:int;
      
      public var _x:int;
      
      public var _y:int;
      
      public var _id:Vector.<int>;
      
      public var _count:Vector.<int>;
      
      public var _durability:Vector.<int>;
      
      public var _res_type:Vector.<int>;
      
      public var _res_seeds:Vector.<int>;
      
      public function chestSave()
      {
         super();
      }
      
      public function InsertChest(param1:chest) : void
      {
         this._x = param1._x;
         this._y = param1._y;
         this._capacity = param1._capacity;
         var _loc2_:int = 0;
         var _loc3_:int = int(param1._items.length);
         this._id = new Vector.<int>();
         this._count = new Vector.<int>();
         this._durability = new Vector.<int>();
         this._res_type = new Vector.<int>();
         this._res_seeds = new Vector.<int>();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this._id.push(param1._items[int(_loc2_)]._id);
            this._count.push(param1._items[int(_loc2_)]._count);
            this._res_type.push(param1._items[int(_loc2_)]._res_type._id);
            this._durability.push(param1._items[int(_loc2_)]._durability);
            this._res_seeds.push(param1._items[int(_loc2_)]._seed);
            _loc2_++;
         }
      }
      
      public function GetItems() : chest
      {
         var _loc3_:inventoryItem = null;
         var _loc1_:chest = new chest();
         var _loc2_:Vector.<inventoryItem> = new Vector.<inventoryItem>();
         var _loc4_:int = 0;
         var _loc5_:int = int(this._id.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = new inventoryItem();
            _loc3_.Load(this._res_type[int(_loc4_)],this._count[int(_loc4_)],this._id[int(_loc4_)],this._durability[int(_loc4_)],this._res_seeds[int(_loc4_)]);
            _loc3_._redraw_request = true;
            _loc2_.push(_loc3_);
            _loc4_++;
         }
         _loc1_._x = this._x;
         _loc1_._y = this._y;
         _loc1_._capacity = this._capacity;
         _loc1_._items = _loc2_;
         return _loc1_;
      }
      
      public function Print() : void
      {
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeInt(this._capacity);
         param1.writeInt(this._x);
         param1.writeInt(this._y);
         param1.writeObject(this._id);
         param1.writeObject(this._count);
         param1.writeObject(this._res_type);
         param1.writeObject(this._durability);
         param1.writeObject(this._res_seeds);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this._capacity = param1.readInt();
         this._x = param1.readInt();
         this._y = param1.readInt();
         this._id = param1.readObject();
         this._count = param1.readObject();
         this._res_type = param1.readObject();
         this._durability = param1.readObject();
         if(Universe.gameSaveVersion >= 1000010)
         {
            this._res_seeds = param1.readObject();
         }
         else
         {
            _loc2_ = int(this._durability.length);
            this._res_seeds = new Vector.<int>();
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               this._res_seeds.push(0);
               _loc3_++;
            }
         }
      }
   }
}

