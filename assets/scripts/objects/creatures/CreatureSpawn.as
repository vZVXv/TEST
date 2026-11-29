package objects.creatures
{
   public class CreatureSpawn
   {
      
      public var _type:CreatureType;
      
      public var _max_count:int;
      
      public var _growth:int;
      
      public function CreatureSpawn(param1:CreatureType, param2:int, param3:int)
      {
         super();
         this._type = param1;
         this._max_count = param2;
         this._growth = param3;
      }
   }
}

