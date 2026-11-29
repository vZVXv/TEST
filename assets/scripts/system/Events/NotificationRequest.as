package system.Events
{
   import starling.textures.Texture;
   
   public class NotificationRequest
   {
      
      public var _header:String;
      
      public var _text:String;
      
      public var _id:String;
      
      public var _texture:Texture;
      
      public function NotificationRequest(param1:String, param2:String, param3:Texture, param4:String, param5:Boolean = false)
      {
         super();
         this._header = param1;
         this._text = param2;
         this._id = param4;
         this._texture = param3;
      }
      
      public function Destroy() : void
      {
         this._texture = null;
      }
   }
}

