package objects.resources
{
   public class EquipmentResultProprties
   {
      
      public var props:Vector.<EquipmentResultProprty>;
      
      public function EquipmentResultProprties()
      {
         super();
         this.props = new Vector.<EquipmentResultProprty>();
      }
      
      public function AddProperties(param1:Vector.<EquipmentResultProprty>) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = int(this.props.length);
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               if(this.props[int(_loc4_)]._type._id == param1[int(_loc5_)]._type._id)
               {
                  this.props[int(_loc4_)]._value = this.props[int(_loc4_)]._value + param1[int(_loc5_)]._value;
                  param1[int(_loc5_)]._tag = 1;
                  break;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            if(param1[int(_loc5_)]._tag == 0)
            {
               this.props.push(param1[int(_loc5_)]);
            }
            _loc5_++;
         }
      }
      
      public function Clear() : void
      {
         var _loc1_:int = int(this.props.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.props.pop();
            _loc2_++;
         }
      }
      
      public function GetProperty(param1:EquipmentPropertyType) : int
      {
         var _loc2_:int = int(this.props.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1._id == this.props[int(_loc3_)]._type._id)
            {
               return this.props[int(_loc3_)]._value;
            }
            _loc3_++;
         }
         return 0;
      }
      
      public function GetDiscription() : Vector.<String>
      {
         this.props.sort(this.SortEquipmentResult);
         var _loc1_:Vector.<String> = new Vector.<String>();
         var _loc2_:int = int(this.props.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.push(String(this.props[int(_loc3_)]._type._name + ": " + this.props[int(_loc3_)]._value));
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function SortEquipmentResult(param1:EquipmentResultProprty, param2:EquipmentResultProprty) : int
      {
         return param1._type._id - param2._type._id;
      }
   }
}

