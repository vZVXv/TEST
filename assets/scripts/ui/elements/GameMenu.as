package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.TouchEvent;
   import starling.events.TouchPhase;
   import starling.textures.Texture;
   import ui.game_ui;
   import visual.Render;
   import visual.screen;
   
   public class GameMenu extends Sprite
   {
      
      private static var _texture_black_bg:Texture;
      
      public static var _btn_save_name:String = "Menu_SaveBTN";
      
      public static var _btn_settins_name:String = "Menu_SettingsBTN";
      
      public static var _btn_exit_name:String = "Menu_QuitBTN";
      
      private var _black_bg:Image;
      
      private var _settings_btn:button;
      
      private var _save_btn:button;
      
      private var _exit_btn:button;
      
      internal var btns:Vector.<button>;
      
      public function GameMenu()
      {
         super();
         if(_texture_black_bg == null)
         {
            _texture_black_bg = game_ui.atlas.getTexture("black_dot");
         }
         this._black_bg = new Image(_texture_black_bg);
         this._black_bg.width = screen.width;
         this._black_bg.height = screen.height;
         this._black_bg.x = 0;
         this._black_bg.y = 0;
         this._black_bg.alpha = 0.6;
         this._black_bg.addEventListener(TouchEvent.TOUCH,this.onTouch);
         addChild(this._black_bg);
         this.btns = new Vector.<button>();
         this._save_btn = new button(button.type_menu_long_btn,-1,"Menu_SaveBTN");
         this._save_btn.ShowText(lang.menu[0],12);
         this.btns.push(this._save_btn);
         this._exit_btn = new button(button.type_menu_long_btn,-1,"Menu_QuitBTN");
         this._exit_btn.ShowText(lang.menu[2],12);
         this.btns.push(this._exit_btn);
         var _loc1_:int = 5;
         var _loc2_:int = (screen.height - this.btns.length * this._save_btn.height - _loc1_ * this.btns.length) / 2;
         var _loc3_:int = 0;
         while(_loc3_ < this.btns.length)
         {
            addChild(this.btns[_loc3_]);
            this.btns[_loc3_].x = screen.width / 2 - this._save_btn.width / 2;
            this.btns[_loc3_].y = _loc2_ + _loc3_ * this._save_btn.height + _loc3_ * _loc1_;
            _loc3_++;
         }
      }
      
      public function Destroy() : void
      {
         this._black_bg.removeEventListeners();
         removeChild(this._black_bg,true);
         this._black_bg = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.btns.length)
         {
            this.btns[_loc1_].Destroy();
            this.btns[_loc1_] = null;
            _loc1_++;
         }
         this._settings_btn = null;
         this._save_btn = null;
         this._exit_btn = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
         else
         {
            this.dispose();
         }
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         param1.stopPropagation();
         if(param1.touches[0].phase == TouchPhase.ENDED)
         {
            this.HIDE();
         }
      }
      
      public function SHOW() : void
      {
         this.visible = true;
         Render._paused_menu = true;
      }
      
      public function HIDE() : void
      {
         this.visible = false;
         Render._paused_menu = false;
      }
   }
}

