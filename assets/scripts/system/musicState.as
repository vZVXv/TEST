package system
{
   public class musicState
   {
      
      public static const NORMAL_DAY:musicState = new musicState("normal_day");
      
      public static const NORMAL_NIGHT:musicState = new musicState("normal_night");
      
      public static const ACTION:musicState = new musicState("action");
      
      public static const UNKNOW:musicState = new musicState("unknow");
      
      private static var _enumCreated:Boolean = false;
      
      _enumCreated = true;
      
      private var _typeName:String;
      
      public function musicState(param1:String)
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

