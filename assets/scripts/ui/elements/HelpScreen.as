package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.text_fonts;
   import ui.game_ui;
   
   public class HelpScreen extends Sprite
   {
      
      private var _width:int = 0;
      
      private var _height:int = 0;
      
      private var _image:Image;
      
      private var _text:TextField;
      
      public var _pages:Vector.<HelpPageObject>;
      
      public var _selectedPage:int = 0;
      
      public function HelpScreen(param1:int, param2:int)
      {
         super();
         this._width = param1;
         this._height = param2;
         this._pages = new Vector.<HelpPageObject>();
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_walk_screen"),lang.help[0]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_hit_screen"),lang.help[1]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_quick_slot"),lang.help[2]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_build"),lang.help[3]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_dig"),lang.help[4]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_use"),lang.help[5]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_sleep"),lang.help[6]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_monsters"),lang.help[7]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_craft"),lang.help[8]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_animals"),lang.help[10]));
         this._pages.push(new HelpPageObject(game_ui.atlas.getTexture("help_farm"),lang.help[11]));
         this.SetPage(0);
      }
      
      public function Destroy() : void
      {
         this._pages = null;
         if(this._text != null)
         {
            removeChild(this._text,true);
         }
         if(this._image != null)
         {
            removeChild(this._image,true);
         }
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function SetText(param1:String) : void
      {
         if(this._text != null)
         {
            removeChild(this._text,true);
         }
         var _loc2_:int = this._width;
         if(this._image != null)
         {
            _loc2_ = this._width - this._image.width - 5;
         }
         else
         {
            this._text.width = this._width;
         }
         this._text = new TextField(_loc2_,this._height,param1);
         this._text.format.horizontalAlign = "left";
         this._text.format.verticalAlign = "top";
         this._text.format.size = 6 + text_fonts.FontSizeExtra;
         this._text.format.font = text_fonts.Common_name;
         this._text.format.color = 3355443;
         this._text.x = 0;
         this._text.touchable = false;
         this._text.y = 0;
         addChild(this._text);
      }
      
      public function SetImage(param1:Texture) : void
      {
         if(this._image != null)
         {
            removeChild(this._image,true);
         }
         this._image = new Image(param1);
         this._image.touchable = false;
         this._image.textureSmoothing = TextureSmoothing.NONE;
         this._image.x = this._width - this._image.width;
         addChild(this._image);
      }
      
      public function Set(param1:HelpPageObject) : void
      {
         this.SetImage(param1._texture);
         this.SetText(param1._text);
      }
      
      public function SetPage(param1:int) : void
      {
         this._selectedPage = param1;
         this.Set(this._pages[this._selectedPage]);
      }
   }
}

