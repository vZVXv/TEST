package system.Events
{
   import objects.blockwatchers.BlockWatcherType;
   
   public class WatcherAddRequest
   {
      
      public var _X:int;
      
      public var _Y:int;
      
      public var _BLOCK_WATCHER:BlockWatcherType;
      
      public function WatcherAddRequest(param1:int, param2:int, param3:BlockWatcherType)
      {
         super();
         this._X = param1;
         this._Y = param2;
         this._BLOCK_WATCHER = param3;
      }
   }
}

