package objects.creatures
{
   import flash.geom.Point;
   
   public class CreatureTypeCounter
   {
      
      public var _type:CreatureType;
      
      public var _counter:int;
      
      public var _pos:Vector.<Point>;
      
      public function CreatureTypeCounter(param1:CreatureType, param2:int)
      {
         super();
         this._pos = new Vector.<Point>();
         this._type = param1;
         this._counter = param2;
      }
      
      public function Destroy() : void
      {
         this._counter = 0;
         this._type = null;
         var _loc1_:int = int(this._pos.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this._pos[_loc2_] = null;
            _loc2_++;
         }
         this._pos = null;
      }
   }
}

