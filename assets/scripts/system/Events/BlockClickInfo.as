package system.Events
{
   public class BlockClickInfo
   {
      
      public var BLOCK_X_POS:int = 0;
      
      public var BLOCK_Y_POS:int = 0;
      
      public var TIME_HOLD:int = 0;
      
      public var WALKABLE:Boolean = false;
      
      public var DISTANCE:int = 0;
      
      public function BlockClickInfo(param1:int, param2:int, param3:int, param4:Boolean = false)
      {
         super();
         this.BLOCK_X_POS = param1;
         this.BLOCK_Y_POS = param2;
         this.TIME_HOLD = param3;
         this.WALKABLE = param4;
      }
   }
}

