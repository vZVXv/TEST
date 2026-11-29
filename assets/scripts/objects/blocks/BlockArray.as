package objects.blocks
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   import starling.core.Starling;
   import sys.Tools;
   import system.Events.Events;
   import system.Events.WatcherAddRequest;
   
   public class BlockArray implements IExternalizable
   {
      
      public var sprite_name:Vector.<Vector.<int>>;
      
      public var sprite_name_rebuild:Vector.<Vector.<int>>;
      
      public var solidity:Vector.<Vector.<int>>;
      
      public var block_numer:Vector.<Vector.<int>>;
      
      public var block_numer_rebuild:Vector.<Vector.<int>>;
      
      public var walkable:Vector.<Vector.<Boolean>>;
      
      public var see_through:Vector.<Vector.<Boolean>>;
      
      public var fov_map:Vector.<Vector.<uint>>;
      
      public var light:Vector.<Vector.<uint>>;
      
      public var floor_Type:Vector.<Vector.<uint>>;
      
      public var highObject:Vector.<Vector.<uint>>;
      
      public var _MapDiscover:Vector.<Vector.<uint>>;
      
      public var x_size:int = 0;
      
      public var y_size:int = 0;
      
      public function BlockArray()
      {
         super();
      }
      
      public function Unload() : void
      {
         Tools.UnloadTwoDimArray(this.sprite_name);
         Tools.UnloadTwoDimArray(this.sprite_name_rebuild);
         Tools.UnloadTwoDimArray(this.solidity);
         Tools.UnloadTwoDimArray(this.block_numer);
         Tools.UnloadTwoDimArray(this.block_numer_rebuild);
         Tools.UnloadTwoDimArray(this.walkable);
         Tools.UnloadTwoDimArray(this.see_through);
         Tools.UnloadTwoDimArray(this.fov_map);
         Tools.UnloadTwoDimArray(this.light);
         Tools.UnloadTwoDimArray(this.floor_Type);
         Tools.UnloadTwoDimArray(this.highObject);
         Tools.UnloadTwoDimArray(this._MapDiscover);
         this.sprite_name = null;
         this.solidity = null;
         this.block_numer = null;
         this.block_numer_rebuild = null;
         this.walkable = null;
         this.see_through = null;
         this.fov_map = null;
         this.light = null;
         this.floor_Type = null;
         this.highObject = null;
         this._MapDiscover = null;
      }
      
      public function Init(param1:int, param2:int) : void
      {
         this.x_size = param1;
         this.y_size = param2;
         this.sprite_name = new Vector.<Vector.<int>>(param1,true);
         this.sprite_name_rebuild = new Vector.<Vector.<int>>(param1,true);
         this.solidity = new Vector.<Vector.<int>>(param1,true);
         this.block_numer = new Vector.<Vector.<int>>(param1,true);
         this.block_numer_rebuild = new Vector.<Vector.<int>>(param1,true);
         this.walkable = new Vector.<Vector.<Boolean>>(param1,true);
         this.see_through = new Vector.<Vector.<Boolean>>(param1,true);
         this.fov_map = new Vector.<Vector.<uint>>(param1,true);
         this.light = new Vector.<Vector.<uint>>(param1,true);
         this.floor_Type = new Vector.<Vector.<uint>>(param1,true);
         this.highObject = new Vector.<Vector.<uint>>(param1,true);
         this._MapDiscover = new Vector.<Vector.<uint>>(param1,true);
         var _loc3_:int = 0;
         while(_loc3_ < param1)
         {
            this.sprite_name[int(_loc3_)] = new Vector.<int>(param2,true);
            this.sprite_name_rebuild[int(_loc3_)] = new Vector.<int>(param2,true);
            this.solidity[int(_loc3_)] = new Vector.<int>(param2,true);
            this.block_numer[int(_loc3_)] = new Vector.<int>(param2,true);
            this.block_numer_rebuild[int(_loc3_)] = new Vector.<int>(param2,true);
            this.walkable[int(_loc3_)] = new Vector.<Boolean>(param2,true);
            this.see_through[int(_loc3_)] = new Vector.<Boolean>(param2,true);
            this.fov_map[int(_loc3_)] = new Vector.<uint>(param2,true);
            this.light[int(_loc3_)] = new Vector.<uint>(param2,true);
            this.floor_Type[int(_loc3_)] = new Vector.<uint>(param2,true);
            this.highObject[int(_loc3_)] = new Vector.<uint>(param2,true);
            this._MapDiscover[int(_loc3_)] = new Vector.<uint>(param2,true);
            _loc3_++;
         }
      }
      
      public function Sum(param1:BlockArray, param2:BlockArray) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < this.x_size)
         {
            this.sprite_name[int(_loc3_)] = this.sprite_name[int(_loc3_)].concat(param1.sprite_name[int(_loc3_)],param2.sprite_name[int(_loc3_)]);
            this.sprite_name_rebuild[int(_loc3_)] = this.sprite_name_rebuild[int(_loc3_)].concat(param1.sprite_name_rebuild[int(_loc3_)],param2.sprite_name_rebuild[int(_loc3_)]);
            this.solidity[int(_loc3_)] = this.solidity[int(_loc3_)].concat(param1.solidity[int(_loc3_)],param2.solidity[int(_loc3_)]);
            this.block_numer[int(_loc3_)] = this.block_numer[int(_loc3_)].concat(param1.block_numer[int(_loc3_)],param2.block_numer[int(_loc3_)]);
            this.block_numer_rebuild[int(_loc3_)] = this.block_numer_rebuild[int(_loc3_)].concat(param1.block_numer_rebuild[int(_loc3_)],param2.block_numer_rebuild[int(_loc3_)]);
            this.walkable[int(_loc3_)] = this.walkable[int(_loc3_)].concat(param1.walkable[int(_loc3_)],param2.walkable[int(_loc3_)]);
            this.see_through[int(_loc3_)] = this.see_through[int(_loc3_)].concat(param1.see_through[int(_loc3_)],param2.see_through[int(_loc3_)]);
            this.fov_map[int(_loc3_)] = this.fov_map[int(_loc3_)].concat(param1.fov_map[int(_loc3_)],param2.fov_map[int(_loc3_)]);
            this.light[int(_loc3_)] = this.light[int(_loc3_)].concat(param1.light[int(_loc3_)],param2.light[int(_loc3_)]);
            this.floor_Type[int(_loc3_)] = this.floor_Type[int(_loc3_)].concat(param1.floor_Type[int(_loc3_)],param2.floor_Type[int(_loc3_)]);
            this.highObject[int(_loc3_)] = this.highObject[int(_loc3_)].concat(param1.highObject[int(_loc3_)],param2.highObject[int(_loc3_)]);
            this._MapDiscover[int(_loc3_)] = this._MapDiscover[int(_loc3_)].concat(param1._MapDiscover[int(_loc3_)],param2._MapDiscover[int(_loc3_)]);
            _loc3_++;
         }
      }
      
      public function MakeNewDiscover() : void
      {
         this._MapDiscover = new Vector.<Vector.<uint>>(this.x_size,true);
         var _loc1_:int = 0;
         while(_loc1_ < this.x_size)
         {
            this._MapDiscover[int(_loc1_)] = new Vector.<uint>(this.y_size,true);
            _loc1_++;
         }
      }
      
      public function Print() : void
      {
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeInt(this.x_size);
         param1.writeInt(this.y_size);
         param1.writeObject(this.sprite_name);
         param1.writeObject(this.sprite_name_rebuild);
         param1.writeObject(this.solidity);
         param1.writeObject(this.block_numer);
         param1.writeObject(this.block_numer_rebuild);
         param1.writeObject(this.BoolArrayToIntArray(this.walkable));
         param1.writeObject(this.BoolArrayToIntArray(this.see_through));
         param1.writeObject(this.fov_map);
         param1.writeObject(this.light);
         param1.writeObject(this.floor_Type);
         param1.writeObject(this.highObject);
      }
      
      public function BoolArrayToIntArray(param1:Vector.<Vector.<Boolean>>) : Vector.<Vector.<int>>
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = int(param1[0].length);
         _loc4_ = 0;
         _loc5_ = 0;
         var _loc6_:* = new Vector.<Vector.<int>>(_loc2_,true);
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc6_[int(_loc4_)] = new Vector.<int>(_loc3_,true);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               if(param1[int(_loc4_)][int(_loc5_)] == true)
               {
                  _loc6_[int(_loc4_)][int(_loc5_)] = 1;
               }
               else
               {
                  _loc6_[int(_loc4_)][int(_loc5_)] = 0;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return _loc6_;
      }
      
      public function IntArrayToBoolArray(param1:Vector.<Vector.<int>>) : Vector.<Vector.<Boolean>>
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = int(param1[0].length);
         _loc4_ = 0;
         _loc5_ = 0;
         var _loc6_:* = new Vector.<Vector.<Boolean>>(_loc2_,true);
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc6_[int(_loc4_)] = new Vector.<Boolean>(_loc3_,true);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               if(param1[int(_loc4_)][int(_loc5_)] == 1)
               {
                  _loc6_[int(_loc4_)][int(_loc5_)] = true;
               }
               else
               {
                  _loc6_[int(_loc4_)][int(_loc5_)] = false;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return _loc6_;
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         var _loc2_:int = 0;
         this.x_size = param1.readInt();
         this.y_size = param1.readInt();
         var _loc3_:Vector.<Object> = param1.readObject();
         this.sprite_name = new Vector.<Vector.<int>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.sprite_name[_loc2_] = _loc3_[_loc2_] as Vector.<int>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         this.sprite_name_rebuild = new Vector.<Vector.<int>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.sprite_name_rebuild[_loc2_] = _loc3_[_loc2_] as Vector.<int>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         this.solidity = new Vector.<Vector.<int>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.solidity[_loc2_] = _loc3_[_loc2_] as Vector.<int>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         this.block_numer = new Vector.<Vector.<int>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.block_numer[_loc2_] = _loc3_[_loc2_] as Vector.<int>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         this.block_numer_rebuild = new Vector.<Vector.<int>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.block_numer_rebuild[_loc2_] = _loc3_[_loc2_] as Vector.<int>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         var _loc4_:* = new Vector.<Vector.<int>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            _loc4_[_loc2_] = _loc3_[_loc2_] as Vector.<int>;
            _loc2_++;
         }
         this.walkable = this.IntArrayToBoolArray(_loc4_);
         _loc3_ = param1.readObject();
         var _loc5_:* = new Vector.<Vector.<int>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            _loc5_[_loc2_] = _loc3_[_loc2_] as Vector.<int>;
            _loc2_++;
         }
         this.see_through = this.IntArrayToBoolArray(_loc5_);
         _loc3_ = param1.readObject();
         this.fov_map = new Vector.<Vector.<uint>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.fov_map[_loc2_] = _loc3_[_loc2_] as Vector.<uint>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         this.light = new Vector.<Vector.<uint>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.light[_loc2_] = _loc3_[_loc2_] as Vector.<uint>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         this.floor_Type = new Vector.<Vector.<uint>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.floor_Type[_loc2_] = _loc3_[_loc2_] as Vector.<uint>;
            _loc2_++;
         }
         _loc3_ = param1.readObject();
         this.highObject = new Vector.<Vector.<uint>>(this.x_size,true);
         _loc2_ = 0;
         while(_loc2_ < this.x_size)
         {
            this.highObject[_loc2_] = _loc3_[_loc2_] as Vector.<uint>;
            _loc2_++;
         }
         this.MakeNewDiscover();
      }
      
      public function SetBlock(param1:int, param2:int, param3:Block, param4:int = -1, param5:Boolean = false) : void
      {
         var _loc6_:* = undefined;
         this.sprite_name[int(param1)][int(param2)] = param3.GetSpriteNameInt();
         if(param5 == false)
         {
            if(param4 == -1)
            {
               if(param3.block_numer_rebuild != -1)
               {
                  this.block_numer_rebuild[int(param1)][int(param2)] = param3.block_numer_rebuild;
               }
            }
            else
            {
               this.block_numer_rebuild[int(param1)][int(param2)] = param4;
            }
         }
         if(param5 == false)
         {
            _loc6_ = this.FildBlockTypeRebuild(param1,param2);
            if(_loc6_ != null)
            {
               this.sprite_name_rebuild[int(param1)][int(param2)] = _loc6_.GetSpriteNameInt();
            }
         }
         this.solidity[int(param1)][int(param2)] = param3.solidity;
         this.block_numer[int(param1)][int(param2)] = param3.block_numer;
         this.walkable[int(param1)][int(param2)] = param3.walkable;
         this.see_through[int(param1)][int(param2)] = param3.see_through;
         this.light[int(param1)][int(param2)] = param3.light;
         this.floor_Type[int(param1)][int(param2)] = param3._type_floor;
         this.highObject[int(param1)][int(param2)] = param3._isHighBlock;
         if(param3.blockWatcher != null)
         {
            Starling.current.stage.dispatchEventWith(Events.WATCHER_ADD_REQUEST,true,new WatcherAddRequest(param1,param2,param3.blockWatcher));
         }
      }
      
      public function BreakBlock(param1:int, param2:int) : int
      {
         if(this.block_numer_rebuild[int(param1)][int(param2)] == BlockTypes.e_Water.block_numer)
         {
            if(this.block_numer[int(param1)][int(param2 - 1)] != BlockTypes.e_Papirus_S.block_numer && this.block_numer[int(param1)][int(param2 - 1)] != BlockTypes.e_Papirus_M.block_numer && this.block_numer[int(param1)][int(param2 - 1)] != BlockTypes.e_Water.block_numer && this.block_numer[int(param1)][int(param2 - 1)] != BlockTypes.e_Water_shadow_up.block_numer && this.block_numer[int(param1)][int(param2 - 1)] != BlockTypes.e_Water_deep.block_numer)
            {
               this.block_numer_rebuild[int(param1)][int(param2)] = BlockTypes.e_Water_shadow_up.block_numer;
            }
            if(this.block_numer[int(param1)][int(param2 + 1)] == BlockTypes.e_Water_shadow_up.block_numer)
            {
               this.block_numer[int(param1)][int(param2 + 1)] = BlockTypes.e_Water.block_numer;
            }
         }
         var _loc3_:Block = this.FildBlockTypeRebuild(param1,param2);
         if(_loc3_ != null)
         {
            this.SetBlock(param1,param2,_loc3_);
            return _loc3_.block_numer;
         }
         if(this.block_numer_rebuild[int(param1)][int(param2)] > 0)
         {
            _loc3_ = BlockTypes.GetBlockType(this.block_numer_rebuild[int(param1)][int(param2)]);
            this.SetBlock(param1,param2,_loc3_);
         }
         return -1;
      }
      
      private function FildBlockTypeRebuild(param1:int, param2:int) : Block
      {
         var _loc3_:Block = null;
         for each(_loc3_ in BlockTypes.AllBlockTypes)
         {
            if(this.block_numer_rebuild[int(param1)][int(param2)] == _loc3_.block_numer)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}

