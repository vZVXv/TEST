package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.TouchEvent;
   import starling.events.TouchPhase;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.Events.Events;
   import system.text_fonts;
   
   public class FlagButton extends Sprite
   {
      
      internal var btn_img:Image;
      
      internal var _btn_name:String;
      
      internal var _btn_main_text:TextField;
      
      public function FlagButton(param1:Texture, param2:String)
      {
         super();
         this._btn_name = param2;
         this.btn_img = new Image(param1);
         this.btn_img.textureSmoothing = TextureSmoothing.NONE;
         addChild(this.btn_img);
         this.ShowText(param2,8,16777215);
         this._btn_main_text.x = -5;
         this._btn_main_text.y = this.btn_img.height + 5;
         addEventListener(TouchEvent.TOUCH,this.onTouch);
      }
      
      public function Destory() : *
      {
         if(this.btn_img != null)
         {
            removeChild(this.btn_img,true);
            this.btn_img = null;
         }
         if(this._btn_main_text != null)
         {
            removeChild(this._btn_main_text,true);
            this._btn_main_text = null;
         }
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         if(this.alpha < 1)
         {
            return;
         }
         if(param1.touches[0].phase == TouchPhase.ENDED)
         {
            dispatchEventWith(Events.BUTTON_END_TOUCH,true,this._btn_name);
            if(this.btn_img != null)
            {
               this.btn_img.color = 4294967295;
            }
         }
         else if(param1.touches[0].phase == TouchPhase.BEGAN)
         {
            if(this.btn_img != null)
            {
               this.btn_img.color = 1436129689;
            }
         }
      }
      
      public function ShowText(param1:String, param2:int, param3:uint = 5063484) : void
      {
         if(this._btn_main_text != null)
         {
            removeChild(this._btn_main_text,true);
         }
         this._btn_main_text = null;
         this._btn_main_text = new TextField(this.btn_img.width + 10,this.btn_img.height,param1);
         this._btn_main_text.format.horizontalAlign = "center";
         this._btn_main_text.format.verticalAlign = "center";
         this._btn_main_text.format.size = param2 + text_fonts.FontSizeExtra;
         this._btn_main_text.format.font = text_fonts.Common_name;
         this._btn_main_text.format.color = param3;
         this._btn_main_text.autoSize = TextFieldAutoSize.VERTICAL;
         addChild(this._btn_main_text);
      }
   }
}

