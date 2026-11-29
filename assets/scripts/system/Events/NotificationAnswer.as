package system.Events
{
   public class NotificationAnswer
   {
      
      public static const _type_ok:int = 0;
      
      public static const _type_cancel:int = 1;
      
      public var _id:String;
      
      public var _answer:int;
      
      public function NotificationAnswer(param1:String, param2:int)
      {
         super();
         this._id = param1;
         this._answer = param2;
      }
   }
}

