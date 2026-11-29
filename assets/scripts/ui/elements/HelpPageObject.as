package ui.elements
{
   import starling.textures.Texture;
   
   public class HelpPageObject
   {
      
      public var _texture:Texture;
      
      public var _text:String;
      
      public function HelpPageObject(param1:Texture, param2:String)
      {
         super();
         this._texture = param1;
         this._text = param2;
      }
   }
}

