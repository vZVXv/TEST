package objects.blocks
{
   import objects.resources.ResourceType;
   import starling.core.Starling;
   import system.Events.Events;
   import system.Events.TileUpdateRequest;
   import world.Map;
   
   public class FenceType
   {
      
      public var resource:ResourceType;
      
      public var UP_RIGHT:Block;
      
      public var UP_LEFT:Block;
      
      public var BOTTOM_RIGHT:Block;
      
      public var BOTTOM_LEFT:Block;
      
      public var HORIZONTAL:Block;
      
      public var VERTICAL:Block;
      
      public var door1:Block;
      
      public var door2:Block;
      
      public var door3:Block;
      
      public var door4:Block;
      
      private var allBlocks:Vector.<Block>;
      
      private var allBlocksNoDoors:Vector.<Block>;
      
      private var tempListProcessed:Vector.<String>;
      
      public function FenceType()
      {
         super();
      }
      
      public function RegisterBlocks() : void
      {
         this.allBlocks = new Vector.<Block>(10,true);
         this.allBlocksNoDoors = new Vector.<Block>(6,true);
         this.allBlocks[0] = this.UP_RIGHT;
         this.allBlocks[1] = this.UP_LEFT;
         this.allBlocks[2] = this.BOTTOM_RIGHT;
         this.allBlocks[3] = this.BOTTOM_LEFT;
         this.allBlocks[4] = this.HORIZONTAL;
         this.allBlocks[5] = this.VERTICAL;
         this.allBlocks[6] = this.door1;
         this.allBlocks[7] = this.door2;
         this.allBlocks[8] = this.door3;
         this.allBlocks[9] = this.door4;
         this.allBlocksNoDoors[0] = this.UP_RIGHT;
         this.allBlocksNoDoors[1] = this.UP_LEFT;
         this.allBlocksNoDoors[2] = this.BOTTOM_RIGHT;
         this.allBlocksNoDoors[3] = this.BOTTOM_LEFT;
         this.allBlocksNoDoors[4] = this.HORIZONTAL;
         this.allBlocksNoDoors[5] = this.VERTICAL;
      }
      
      public function Destory() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            this.allBlocks[_loc1_] = null;
            _loc1_++;
         }
         this.allBlocks = null;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            this.allBlocksNoDoors[_loc1_] = null;
            _loc1_++;
         }
         this.allBlocksNoDoors = null;
         this.resource = null;
         this.UP_RIGHT = null;
         this.UP_LEFT = null;
         this.BOTTOM_RIGHT = null;
         this.BOTTOM_LEFT = null;
         this.HORIZONTAL = null;
         this.VERTICAL = null;
         this.door1 = null;
         this.door2 = null;
         this.door3 = null;
         this.door4 = null;
      }
      
      public function CheckType(param1:Block, param2:Boolean = true) : Boolean
      {
         var _loc3_:int = 6;
         if(param2)
         {
            _loc3_ = 10;
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2)
            {
               if(this.allBlocks[_loc4_].block_numer == param1.block_numer)
               {
                  return true;
               }
            }
            else if(this.allBlocksNoDoors[_loc4_].block_numer == param1.block_numer)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function CheckTypeID(param1:int, param2:Boolean = true) : Boolean
      {
         var _loc3_:int = 6;
         if(param2)
         {
            _loc3_ = 10;
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2)
            {
               if(this.allBlocks[_loc4_].block_numer == param1)
               {
                  return true;
               }
            }
            else if(this.allBlocksNoDoors[_loc4_].block_numer == param1)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function GetFenceCode(param1:int, param2:int) : String
      {
         var _loc5_:int = 0;
         var _loc3_:String = "";
         var _loc4_:int = -1;
         while(_loc4_ <= 1)
         {
            _loc5_ = -1;
            while(_loc5_ <= 1)
            {
               if(Math.abs(_loc4_) == 0 && Math.abs(_loc5_) == 1 || Math.abs(_loc4_) == 1 && Math.abs(_loc5_) == 0)
               {
                  if(this.CheckTypeID(Map._Map.block_numer[int(param1 + _loc4_)][int(param2 + _loc5_)]))
                  {
                     _loc3_ += "1";
                  }
                  else
                  {
                     _loc3_ += "0";
                  }
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function GetBlockByCode(param1:String) : Block
      {
         switch(param1)
         {
            case "1001":
               return this.HORIZONTAL;
            case "1000":
               return this.HORIZONTAL;
            case "0001":
               return this.HORIZONTAL;
            case "0110":
               return this.VERTICAL;
            case "0111":
               return this.VERTICAL;
            case "1110":
               return this.VERTICAL;
            case "0100":
               return this.VERTICAL;
            case "0010":
               return this.VERTICAL;
            case "1100":
               return this.BOTTOM_RIGHT;
            case "0101":
               return this.BOTTOM_LEFT;
            case "0011":
               return this.UP_LEFT;
            case "1010":
               return this.UP_RIGHT;
            default:
               return this.HORIZONTAL;
         }
      }
      
      public function ProcessFence(param1:int, param2:int, param3:Boolean, param4:int = 0) : void
      {
         var _loc6_:String = null;
         var _loc7_:Block = null;
         var _loc8_:int = 0;
         if(param3)
         {
            this.tempListProcessed = new Vector.<String>();
         }
         this.tempListProcessed.push(param1 + ";" + param2);
         if(param4 > 2)
         {
            return;
         }
         if(this.CheckTypeID(Map._Map.block_numer[int(param1)][int(param2)],false))
         {
            _loc6_ = this.GetFenceCode(param1,param2);
            _loc7_ = this.GetBlockByCode(_loc6_);
            if(Map._Map.block_numer[int(param1)][int(param2)] != _loc7_.block_numer)
            {
               Map._Map.SetBlock(param1,param2,_loc7_,-1,true);
               Starling.current.stage.dispatchEventWith(Events.TILE_UPDATE_REQUEST,true,new TileUpdateRequest(param1,param2,-1));
            }
         }
         var _loc5_:int = -1;
         while(_loc5_ <= 1)
         {
            _loc8_ = -1;
            while(_loc8_ <= 1)
            {
               if(Math.abs(_loc5_) != Math.abs(_loc8_))
               {
                  if(this.CheckTypeID(Map._Map.block_numer[int(param1 + _loc5_)][int(param2 + _loc8_)],false))
                  {
                     if(this.tempListProcessed.indexOf(param1 + _loc5_ + ";" + (param2 + _loc8_)) < 0)
                     {
                        this.ProcessFence(param1 + _loc5_,param2 + _loc8_,false,param4 + 1);
                     }
                  }
               }
               _loc8_++;
            }
            _loc5_++;
         }
      }
   }
}

