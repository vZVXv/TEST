package objects.creatures
{
   public class CreatureBehavior
   {
      
      public static const _Neutral:CreatureBehavior = new CreatureBehavior("_Neutral");
      
      public static const _Defender:CreatureBehavior = new CreatureBehavior("_Defender");
      
      public static const _Monster:CreatureBehavior = new CreatureBehavior("_Monster");
      
      public static const _Pet:CreatureBehavior = new CreatureBehavior("_Pet");
      
      public static const _Manual:CreatureBehavior = new CreatureBehavior("_Manual");
      
      private static var _enumCreated:Boolean = false;
      
      _enumCreated = true;
      
      private var _typeName:String;
      
      public function CreatureBehavior(param1:String)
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

