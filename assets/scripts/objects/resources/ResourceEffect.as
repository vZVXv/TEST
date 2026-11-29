package objects.resources
{
   public class ResourceEffect
   {
      
      public static var _e_hp:int = 0;
      
      public static var _e_food:int = 1;
      
      public static var _e_damage:int = 2;
      
      public static var _e_night_vision:int = 3;
      
      public static var _e_speed:int = 4;
      
      public static var _e_strength:int = 5;
      
      public static var _e_recipe:int = 6;
      
      public static var _e_invisible:int = 7;
      
      private static var _global_id:int = 0;
      
      public var _effectType:int = 0;
      
      public var _percent:Number = 0;
      
      public var _value:int = 0;
      
      public var _maxDuration:Number = 10;
      
      public var _spentTime:Number = 0;
      
      public var _id:int = 0;
      
      public function ResourceEffect(param1:int, param2:int, param3:int)
      {
         super();
         this._id = _global_id;
         var _loc5_:int = int(_global_id + 1);
         _global_id = _loc5_;
         this._effectType = param1;
         this._percent = param2;
         this._value = param3;
      }
   }
}

