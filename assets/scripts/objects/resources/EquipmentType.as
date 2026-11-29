package objects.resources
{
   public class EquipmentType
   {
      
      public static const NOT_EQUIPMENT:EquipmentType = new EquipmentType("not_equipment");
      
      public static const ARMOR:EquipmentType = new EquipmentType("armor");
      
      public static const HAT:EquipmentType = new EquipmentType("hat");
      
      public static const RING:EquipmentType = new EquipmentType("ring");
      
      private static var _enumCreated:Boolean = false;
      
      _enumCreated = true;
      
      private var _typeName:String;
      
      public function EquipmentType(param1:String)
      {
         super();
         if(_enumCreated)
         {
            throw new Error("The enum is already created.");
         }
         this._typeName = param1;
      }
      
      public function get Name() : String
      {
         return this._typeName;
      }
   }
}

