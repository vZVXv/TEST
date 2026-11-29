package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import system.text_fonts;
   import ui.game_ui;
   
   public class TextBox extends Sprite
   {
      
      internal var black_bg_img:Image;
      
      public var _button:button;
      
      public var text:TextField;
      
      public var text_pre:TextField;
      
      public function TextBox(param1:int, param2:String, param3:String, param4:String)
      {
         super();
         var _loc5_:int = 5;
         this._button = new button(button.type_craft_item,-1,param4);
         this._button.ShowText(". . .",8);
         this.black_bg_img = new Image(game_ui.atlas.getTexture("black_dot"));
         this.black_bg_img.alpha = 0.7;
         this.black_bg_img.width = param1;
         this.black_bg_img.height = this._button.height;
         addChild(this.black_bg_img);
         addChild(this._button);
         this.text_pre = new TextField(50,this._button.height,param2);
         this.text_pre.autoSize = TextFieldAutoSize.NONE;
         this.text_pre.format.horizontalAlign = "center";
         this.text_pre.format.verticalAlign = "center";
         this.text_pre.format.size = 8 + text_fonts.FontSizeExtra;
         this.text_pre.format.font = text_fonts.Common_name;
         this.text_pre.format.color = 16756481;
         this.text_pre.x = 0;
         this.text_pre.y = 0;
         addChild(this.text_pre);
         this.text = new TextField(param1 - this._button.width - _loc5_ - this.text_pre.width,this._button.height,param3);
         this.text.autoSize = TextFieldAutoSize.NONE;
         this.text.format.horizontalAlign = "center";
         this.text.format.verticalAlign = "center";
         this.text.format.size = 8 + text_fonts.FontSizeExtra;
         this.text.format.font = text_fonts.Common_name;
         this.text.format.color = 16777215;
         this.text.x = this.text_pre.width;
         this.text.y = 0;
         addChild(this.text);
         this._button.x = param1 - this._button.width;
      }
      
      public function Destory() : void
      {
         removeChild(this.text_pre,true);
         this.text_pre = null;
         removeChild(this._button,true);
         this._button = null;
         removeChild(this.text,true);
         this.text = null;
         removeChild(this.black_bg_img,true);
         this.black_bg_img = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
   }
}

