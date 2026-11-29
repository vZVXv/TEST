package objects.resources
{
   import system.Rndm;
   
   public class EquipmentProperties
   {
      
      public static var _armor:EquipmentPropertyType;
      
      public static var _magic_armor:EquipmentPropertyType;
      
      public static var _resist_fire:EquipmentPropertyType;
      
      public static var _resist_poison:EquipmentPropertyType;
      
      public static var _resist_cold:EquipmentPropertyType;
      
      public static var _resist_dark:EquipmentPropertyType;
      
      public static var _damage:EquipmentPropertyType;
      
      public static var _damage_fire:EquipmentPropertyType;
      
      public static var _damage_poison:EquipmentPropertyType;
      
      public static var _damage_cold:EquipmentPropertyType;
      
      public static var _damage_dark:EquipmentPropertyType;
      
      public static var _dodge:EquipmentPropertyType;
      
      public static var _critical:EquipmentPropertyType;
      
      public static var _critical_chance:EquipmentPropertyType;
      
      public static var _inited:Boolean = false;
      
      public var properties:Vector.<EquipmentProperty>;
      
      public function EquipmentProperties()
      {
         super();
         this.properties = new Vector.<EquipmentProperty>();
         if(_inited)
         {
            return;
         }
         _armor = new EquipmentPropertyType(lang.menu[63]);
         _magic_armor = new EquipmentPropertyType(lang.menu[64]);
         _resist_fire = new EquipmentPropertyType(lang.menu[65]);
         _resist_poison = new EquipmentPropertyType(lang.menu[66]);
         _resist_cold = new EquipmentPropertyType(lang.menu[67]);
         _resist_dark = new EquipmentPropertyType(lang.menu[68]);
         _damage = new EquipmentPropertyType(lang.menu[69]);
         _damage_fire = new EquipmentPropertyType(lang.menu[70]);
         _damage_poison = new EquipmentPropertyType(lang.menu[71]);
         _damage_cold = new EquipmentPropertyType(lang.menu[72]);
         _damage_dark = new EquipmentPropertyType(lang.menu[73]);
         _dodge = new EquipmentPropertyType(lang.menu[74]);
         _critical = new EquipmentPropertyType(lang.menu[75]);
         _critical_chance = new EquipmentPropertyType(lang.menu[76]);
         _inited = true;
      }
      
      public function AddProperty(param1:EquipmentProperty) : void
      {
         this.properties.push(param1);
      }
      
      public function getDiscription(param1:int) : Vector.<String>
      {
         var _loc2_:Vector.<EquipmentResultProprty> = this.getRandom(param1);
         var _loc3_:EquipmentResultProprties = new EquipmentResultProprties();
         _loc3_.AddProperties(_loc2_);
         var _loc4_:Vector.<String> = _loc3_.GetDiscription();
         _loc3_.Clear();
         _loc3_ = null;
         _loc2_ = null;
         return _loc4_;
      }
      
      public function getRandom(param1:int) : Vector.<EquipmentResultProprty>
      {
         var _loc2_:Vector.<EquipmentResultProprty> = new Vector.<EquipmentResultProprty>();
         var _loc3_:uint = Rndm.seed;
         var _loc4_:uint = Rndm.pointer;
         Rndm.seed = uint(param1);
         Rndm.reset();
         var _loc5_:int = int(this.properties.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            if(this.properties[int(_loc6_)]._isRandom)
            {
               if(this.properties[int(_loc6_)]._chanceExist >= Rndm.integer(0,100))
               {
                  _loc2_.push(new EquipmentResultProprty(Rndm.integer(this.properties[int(_loc6_)]._value_from,this.properties[int(_loc6_)]._value_to),this.properties[int(_loc6_)]._type));
               }
            }
            else
            {
               _loc2_.push(new EquipmentResultProprty(this.properties[int(_loc6_)]._value,this.properties[int(_loc6_)]._type));
            }
            _loc6_++;
         }
         Rndm.seed = _loc3_;
         Rndm.pointer = _loc4_;
         return _loc2_;
      }
   }
}

