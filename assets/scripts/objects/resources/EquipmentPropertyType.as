package objects.resources
{
   public class EquipmentPropertyType
   {
      
      public static var _global_id:int = 0;
      
      public var _name:String;
      
      public var _id:int;
      
      public function EquipmentPropertyType(param1:String)
      {
         super();
         this._name = param1;
         this._id = _global_id;
         var _loc3_:int = int(_global_id + 1);
         _global_id = _loc3_;
      }
   }
}

