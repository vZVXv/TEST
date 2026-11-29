package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.text_fonts;
   import visual.screen;
   
   public class purchaseDiscription extends Sprite
   {
      
      public var _button:button;
      
      private var _image:Image;
      
      private var _text_:TextField;
      
      private var _width:int;
      
      private var _xbutton:int;
      
      public function purchaseDiscription(param1:int, param2:int)
      {
         super();
         this._width = param1;
         this._xbutton = param2;
      }
      
      public function Destroy() : void
      {
         this.DeleteTextAndIcon();
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      private function DeleteTextAndIcon() : void
      {
         if(this._image != null)
         {
            removeChild(this._image,true);
            this._image = null;
         }
         if(this._text_ != null)
         {
            removeChild(this._text_,true);
            this._text_ = null;
         }
         if(this._button != null)
         {
            this._button.Destroy();
            this._button = null;
         }
      }
      
      public function Set(param1:Texture, param2:String, param3:Boolean = true) : void
      {
         var _loc4_:int = 0;
         this.DeleteTextAndIcon();
         _loc4_ = 10;
         this._image = new Image(param1);
         this._image.scaleX = 2;
         this._image.scaleY = 2;
         this._image.x = (this._width - this._image.width) / 2;
         this._image.y = _loc4_;
         this._image.textureSmoothing = TextureSmoothing.NONE;
         _loc4_ += this._image.height;
         addChild(this._image);
         var _loc5_:TextField = new TextField(this._width - 20,screen.height - _loc4_,param2);
         _loc5_.text = param2;
         _loc5_.y = _loc4_ - 5;
         _loc5_.x = 0;
         _loc5_.format.horizontalAlign = "left";
         _loc5_.format.verticalAlign = "top";
         _loc5_.format.size = 8 + text_fonts.FontSizeExtra;
         _loc5_.format.font = text_fonts.Common_name;
         _loc5_.format.color = 16777215;
         _loc5_.touchable = false;
         this._text_ = _loc5_;
         addChild(this._text_);
         this._button = new button(button.type_menu_long_blue_btn,-1,"ActivationPurchaseBTN");
         this._button.y = screen.height - this._button.height - 20 - 20;
         this._button.x = this._xbutton;
         addChild(this._button);
      }
   }
}

