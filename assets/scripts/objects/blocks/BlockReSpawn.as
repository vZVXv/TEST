package objects.blocks
{
   public class BlockReSpawn
   {
      
      public var _block:Block;
      
      public var _blockNumber_ground:int = 0;
      
      public var _maxCount:int = 0;
      
      public var _isUnderground:Boolean = false;
      
      public function BlockReSpawn(param1:Block, param2:int, param3:int, param4:Boolean)
      {
         super();
         this._block = param1;
         this._blockNumber_ground = param2;
         this._maxCount = param3;
         this._isUnderground = param4;
      }
   }
}

