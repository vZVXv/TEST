package ui.elements
{
   import purchases.purchaseType;
   import starling.textures.Texture;
   
   public class purchaseObject
   {
      
      public var _icon:Texture;
      
      public var _name:String;
      
      public var _text:String;
      
      public var _type:purchaseType;
      
      public function purchaseObject(param1:Texture, param2:String, param3:String, param4:purchaseType)
      {
         super();
         this._icon = param1;
         this._name = param2;
         this._text = param3;
         this._type = param4;
      }
   }
}

