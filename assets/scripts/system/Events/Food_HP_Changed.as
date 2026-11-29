package system.Events
{
   public class Food_HP_Changed
   {
      
      public static var _type_hp:int = 0;
      
      public static var _type_food:int = 1;
      
      public var _type:int = 0;
      
      public var _value:Number = 0;
      
      public var _valueMax:Number = 0;
      
      public function Food_HP_Changed(param1:int, param2:Number, param3:Number)
      {
         super();
         this._type = param1;
         this._value = param2;
         this._valueMax = param3;
      }
   }
}

