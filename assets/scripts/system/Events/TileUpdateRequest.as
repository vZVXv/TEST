package system.Events
{
   public class TileUpdateRequest
   {
      
      public var _X:int;
      
      public var _Y:int;
      
      public var _BLOCK_TYPE_ID:int;
      
      public function TileUpdateRequest(param1:int, param2:int, param3:int)
      {
         super();
         this._X = param1;
         this._Y = param2;
         this._BLOCK_TYPE_ID = param3;
      }
   }
}

