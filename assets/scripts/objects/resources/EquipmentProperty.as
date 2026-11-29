package objects.resources
{
   public class EquipmentProperty
   {
      
      public var _type:EquipmentPropertyType;
      
      public var _value:int;
      
      public var _isRandom:Boolean;
      
      public var _value_from:int;
      
      public var _value_to:int;
      
      public var _chanceExist:int;
      
      public function EquipmentProperty(param1:EquipmentPropertyType, param2:Boolean, param3:int, param4:int, param5:int, param6:int)
      {
         super();
         this._type = param1;
         this._isRandom = param2;
         this._value = param3;
         this._value_from = param4;
         this._value_to = param5;
         this._chanceExist = param6;
      }
   }
}

