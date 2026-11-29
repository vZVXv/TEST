package ui
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class inventorySave implements IExternalizable
   {
      
      public var _global_id:int;
      
      public var _id:Vector.<int>;
      
      public var _count:Vector.<int>;
      
      public var _durability:Vector.<int>;
      
      public var _res_type:Vector.<int>;
      
      public var _res_seeds:Vector.<int>;
      
      public var _quickItems_links:Vector.<int>;
      
      public var _equip_id:Vector.<int>;
      
      public var _equip_count:Vector.<int>;
      
      public var _equip_durability:Vector.<int>;
      
      public var _equip_res_type:Vector.<int>;
      
      public var _equip_res_seeds:Vector.<int>;
      
      public function inventorySave()
      {
         super();
      }
      
      public function InsertItems(param1:Vector.<inventoryItem>, param2:Vector.<inventoryItem>, param3:Vector.<inventoryItem>) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = int(param1.length);
         this._global_id = inventoryItem._global_id;
         this._id = new Vector.<int>();
         this._count = new Vector.<int>();
         this._durability = new Vector.<int>();
         this._res_type = new Vector.<int>();
         this._res_seeds = new Vector.<int>();
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            this._id.push(param1[int(_loc4_)]._id);
            this._count.push(param1[int(_loc4_)]._count);
            this._res_type.push(param1[int(_loc4_)]._res_type._id);
            this._durability.push(param1[int(_loc4_)]._durability);
            this._res_seeds.push(param1[int(_loc4_)]._seed);
            _loc4_++;
         }
         this._quickItems_links = new Vector.<int>();
         _loc5_ = int(param2.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            this._quickItems_links.push(param2[int(_loc4_)]._id);
            _loc4_++;
         }
         this._equip_id = new Vector.<int>();
         this._equip_count = new Vector.<int>();
         this._equip_durability = new Vector.<int>();
         this._equip_res_type = new Vector.<int>();
         this._equip_res_seeds = new Vector.<int>();
         _loc5_ = int(param3.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            this._equip_id.push(param3[int(_loc4_)]._id);
            this._equip_count.push(param3[int(_loc4_)]._count);
            this._equip_res_type.push(param3[int(_loc4_)]._res_type._id);
            this._equip_durability.push(param3[int(_loc4_)]._durability);
            this._equip_res_seeds.push(param3[int(_loc4_)]._seed);
            _loc4_++;
         }
      }
      
      public function GetItems() : Vector.<inventoryItem>
      {
         var _loc2_:inventoryItem = null;
         var _loc1_:Vector.<inventoryItem> = new Vector.<inventoryItem>();
         inventoryItem._global_id = this._global_id;
         var _loc3_:int = 0;
         var _loc4_:int = int(this._id.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = new inventoryItem();
            _loc2_.Load(this._res_type[int(_loc3_)],this._count[int(_loc3_)],this._id[int(_loc3_)],this._durability[int(_loc3_)],this._res_seeds[int(_loc3_)]);
            _loc2_._redraw_request = true;
            inventoryItem._redraw_request_global = true;
            _loc1_.push(_loc2_);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function GetEquipItems() : Vector.<inventoryItem>
      {
         var _loc2_:inventoryItem = null;
         var _loc1_:Vector.<inventoryItem> = new Vector.<inventoryItem>();
         inventoryItem._global_id = this._global_id;
         var _loc3_:int = 0;
         var _loc4_:int = int(this._equip_id.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = new inventoryItem();
            _loc2_.Load(this._equip_res_type[int(_loc3_)],this._equip_count[int(_loc3_)],this._equip_id[int(_loc3_)],this._equip_durability[int(_loc3_)],this._equip_res_seeds[int(_loc3_)]);
            _loc2_._redraw_request = true;
            inventoryItem._redraw_request_global = true;
            _loc1_.push(_loc2_);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function Print() : void
      {
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeInt(this._global_id);
         param1.writeObject(this._id);
         param1.writeObject(this._count);
         param1.writeObject(this._res_type);
         param1.writeObject(this._quickItems_links);
         param1.writeObject(this._durability);
         param1.writeObject(this._res_seeds);
         param1.writeObject(this._equip_id);
         param1.writeObject(this._equip_count);
         param1.writeObject(this._equip_res_type);
         param1.writeObject(this._equip_res_seeds);
         param1.writeObject(this._equip_durability);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._global_id = param1.readInt();
         this._id = param1.readObject();
         this._count = param1.readObject();
         this._res_type = param1.readObject();
         this._quickItems_links = param1.readObject();
         this._durability = param1.readObject();
         this._res_seeds = param1.readObject();
         this._equip_id = param1.readObject();
         this._equip_count = param1.readObject();
         this._equip_res_type = param1.readObject();
         this._equip_res_seeds = param1.readObject();
         this._equip_durability = param1.readObject();
      }
   }
}

