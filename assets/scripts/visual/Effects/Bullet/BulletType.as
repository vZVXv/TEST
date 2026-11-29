package visual.Effects.Bullet
{
   import objects.creatures.DamageType;
   
   public class BulletType
   {
      
      private static var _global_id:int = 0;
      
      public var _id:int = 0;
      
      public var _sprite:String = "";
      
      public var _speed:int = 1;
      
      public var _damageType:DamageType = DamageType.COMMON;
      
      public var _damage:int = 1;
      
      public function BulletType(param1:String, param2:int, param3:DamageType, param4:int)
      {
         super();
         this._id = _global_id;
         var _loc6_:int = int(_global_id + 1);
         _global_id = _loc6_;
         this._sprite = param1;
         this._speed = param2;
         this._damageType = param3;
         this._damage = param4;
      }
   }
}

