package objects.creatures
{
   public class CreatureAttackPoint
   {
      
      public var _X_attacked:int;
      
      public var _Y_attacked:int;
      
      public var _damage:int;
      
      public var _damage_type:DamageType;
      
      public function CreatureAttackPoint(param1:int, param2:int, param3:int, param4:DamageType)
      {
         super();
         this._X_attacked = param1;
         this._Y_attacked = param2;
         this._damage = param3;
         this._damage_type = param4;
      }
   }
}

