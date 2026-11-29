package purchases
{
   public class purchaseType
   {
      
      public static var _Names:Vector.<String>;
      
      public static var _Types:Vector.<Object>;
      
      public static const AllRecipes:purchaseType = new purchaseType("full_craftbook_purchase");
      
      public static const LongDay:purchaseType = new purchaseType("long_day_purchase");
      
      public static const UnlockedSettings:purchaseType = new purchaseType("unlocked_settings_purchase");
      
      public static const Support:purchaseType = new purchaseType("support_purchase");
      
      public static const StartKit:purchaseType = new purchaseType("start_kit_purchase");
      
      public static var global_id:int = 0;
      
      private static var _enumCreated:Boolean = false;
      
      _enumCreated = true;
      
      private var _typeName:String;
      
      public var _id:int;
      
      public function purchaseType(param1:String)
      {
         super();
         if(_enumCreated)
         {
            throw new Error("The enum is already created.");
         }
         this._typeName = param1;
         if(_Names == null)
         {
            _Names = new Vector.<String>();
         }
         _Names.push(this._typeName);
         this._id = global_id;
         var _loc3_:int = int(global_id + 1);
         global_id = _loc3_;
         if(_Types == null)
         {
            _Types = new Vector.<Object>();
         }
         _Types.push(this);
      }
      
      public function get Name() : String
      {
         return this._typeName;
      }
   }
}

