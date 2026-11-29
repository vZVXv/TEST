package objects.creatures
{
   public class DamageType
   {
      
      public static const COMMON:DamageType = new DamageType("common");
      
      public static const FIRE:DamageType = new DamageType("fire");
      
      public static const POISON:DamageType = new DamageType("poison");
      
      public static const FROST:DamageType = new DamageType("frost");
      
      public static const DARK:DamageType = new DamageType("dark");
      
      public static const MAGIC:DamageType = new DamageType("magic");
      
      public static const WEB:DamageType = new DamageType("web");
      
      private static var _enumCreated:Boolean = false;
      
      _enumCreated = true;
      
      private var _typeName:String;
      
      public function DamageType(param1:String)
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

