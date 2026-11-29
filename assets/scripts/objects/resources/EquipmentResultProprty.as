package objects.resources
{
   public class EquipmentResultProprty
   {
      
      public var _type:EquipmentPropertyType;
      
      public var _value:int;
      
      public var _tag:int;
      
      public function EquipmentResultProprty(param1:int, param2:EquipmentPropertyType)
      {
         super();
         this._value = param1;
         this._type = param2;
         this._tag = 0;
      }
   }
}

