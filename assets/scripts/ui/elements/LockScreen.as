package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.TouchEvent;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import system.text_fonts;
   import ui.game_ui;
   import visual.screen;
   
   public class LockScreen extends Sprite
   {
      
      internal var black_bg_img:Image;
      
      internal var _process_text:TextField;
      
      public function LockScreen(param1:String)
      {
         super();
         this.black_bg_img = new Image(game_ui.atlas.getTexture("black_dot"));
         this.black_bg_img.width = screen.width;
         this.black_bg_img.height = screen.height;
         this._process_text = new TextField(screen.width,screen.height,param1);
         this._process_text.format.horizontalAlign = "center";
         this._process_text.format.verticalAlign = "center";
         this._process_text.format.size = 9 + text_fonts.FontSizeExtra;
         this._process_text.format.font = text_fonts.Common_name;
         this._process_text.format.color = 4294967295;
         this._process_text.autoSize = TextFieldAutoSize.VERTICAL;
         this._process_text.x = 0;
         this._process_text.touchable = false;
         this._process_text.y = screen.height / 2 - this._process_text.height / 2;
         addChild(this.black_bg_img);
         addChild(this._process_text);
         this.black_bg_img.addEventListener(TouchEvent.TOUCH,this.onTouch);
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         param1.stopPropagation();
      }
      
      public function Destroy() : void
      {
         this.black_bg_img.removeEventListener(TouchEvent.TOUCH,this.onTouch);
         removeChild(this.black_bg_img,true);
         this.black_bg_img = null;
         removeChild(this._process_text,true);
         this._process_text = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
   }
}

