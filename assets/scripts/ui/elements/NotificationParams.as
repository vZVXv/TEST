package ui.elements
{
   import starling.textures.Texture;
   
   public class NotificationParams
   {
      
      public var _X:int;
      
      public var _Y:int;
      
      public var _width:int;
      
      public var _text:String;
      
      public var _header:String;
      
      public var _duration:int = 1;
      
      public var _texture:Texture;
      
      public var _btn_types:int = 0;
      
      public var _requestID:String;
      
      public function NotificationParams(param1:int, param2:int, param3:int, param4:int, param5:String, param6:String, param7:Texture = null, param8:int = 1, param9:String = "")
      {
         super();
         this._X = param1;
         this._Y = param2;
         this._width = param3;
         this._text = param5;
         this._duration = param8;
         this._texture = param7;
         this._btn_types = param4;
         this._header = param6;
         this._requestID = param9;
      }
   }
}

