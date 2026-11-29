package objects.blockwatchers
{
   public class BlockWatcherType
   {
      
      private static var _globalID:int = 0;
      
      public var _id:int = 0;
      
      public var _stages:Vector.<int>;
      
      public var _durationSec:int;
      
      public function BlockWatcherType(param1:Vector.<int>, param2:int)
      {
         super();
         this._id = _globalID;
         var _loc4_:int = int(_globalID + 1);
         _globalID = _loc4_;
         this._stages = param1;
         this._durationSec = param2;
         BlockWatcherTypes.allTypes.push(this);
      }
   }
}

