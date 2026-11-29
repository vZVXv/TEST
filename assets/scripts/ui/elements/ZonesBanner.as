package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.TouchEvent;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.RenderTexture;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.text_fonts;
   import ui.game_ui;
   import visual.screen;
   
   public class ZonesBanner extends Sprite
   {
      
      private static var _texture_l_t:Texture;
      
      private static var _texture_l:Texture;
      
      private static var _texture_l_b:Texture;
      
      private static var _texture_t:Texture;
      
      private static var _texture_r_t:Texture;
      
      private static var _texture_r:Texture;
      
      private static var _texture_r_b:Texture;
      
      private static var _texture_b:Texture;
      
      private static var _texture_c:Texture;
      
      private static var _texture_arrow:Texture;
      
      private static var _texture_black_bg:Texture;
      
      private static var textures_loaded:Boolean = false;
      
      private var _texture_image:Texture;
      
      private var _image:Image;
      
      private var text_field:TextField;
      
      private var _txt_caption:TextField;
      
      private var _txt_discription:TextField;
      
      private var _bar:zones_bar;
      
      private var _catch_btn:button;
      
      private var _black_bg:Image;
      
      private var _elements:Sprite;
      
      public function ZonesBanner()
      {
         var _width:int;
         var _height:int;
         var _catch_btn:button;
         var _texture:RenderTexture = null;
         var img_l_t:Image = null;
         var img_l_b:Image = null;
         var img_l:Image = null;
         var img_r_t:Image = null;
         var img_t:Image = null;
         var img_r_b:Image = null;
         var img_r:Image = null;
         var img_b:Image = null;
         var img_c:Image = null;
         super();
         this.LoadTextures();
         this._black_bg = new Image(_texture_black_bg);
         this._black_bg.width = screen.width;
         this._black_bg.height = screen.height;
         this._black_bg.x = 0;
         this._black_bg;
         this._black_bg.y = 0;
         this._black_bg.alpha = 0.6;
         this._black_bg.addEventListener(TouchEvent.TOUCH,this.onTouch);
         addChild(this._black_bg);
         this._elements = new Sprite();
         addChild(this._elements);
         _width = Math.max(screen.width / 2,120);
         _height = Math.max(screen.height / 2,100);
         _texture = new RenderTexture(_width,_height,false);
         img_l_t = new Image(_texture_l_t);
         img_l_t.textureSmoothing = TextureSmoothing.NONE;
         img_l_b = new Image(_texture_l_b);
         img_l_b.textureSmoothing = TextureSmoothing.NONE;
         img_l_b.y = _height - img_l_b.height;
         img_l = new Image(_texture_l);
         img_l.textureSmoothing = TextureSmoothing.NONE;
         img_l.y = img_l_t.height;
         img_l.height = img_l_b.y - img_l.y;
         img_r_t = new Image(_texture_r_t);
         img_r_t.textureSmoothing = TextureSmoothing.NONE;
         img_r_t.x = _width - img_r_t.width;
         img_t = new Image(_texture_t);
         img_t.textureSmoothing = TextureSmoothing.NONE;
         img_t.x = img_l_t.width;
         img_t.width = img_r_t.x - img_t.x;
         img_r_b = new Image(_texture_r_b);
         img_r_b.textureSmoothing = TextureSmoothing.NONE;
         img_r_b.y = img_l_b.y;
         img_r_b.x = img_r_t.x + 1;
         img_r = new Image(_texture_r);
         img_r.textureSmoothing = TextureSmoothing.NONE;
         img_r.x = img_r_t.x;
         img_r.y = img_r_t.y + img_r_t.height;
         img_r.height = img_r_b.y - img_r_t.y;
         img_b = new Image(_texture_b);
         img_b.textureSmoothing = TextureSmoothing.NONE;
         img_b.x = img_l_b.width;
         img_b.y = img_l_b.y;
         img_b.width = img_r_b.x - img_l_b.x - 2;
         img_c = new Image(_texture_c);
         img_c.textureSmoothing = TextureSmoothing.NONE;
         img_c.x = img_t.x;
         img_c.y = img_l.y;
         img_c.height = img_l_b.y - img_l_t.y;
         img_c.width = img_r_b.x - 2;
         _texture.drawBundled(function():void
         {
            _texture.draw(img_c);
            _texture.draw(img_l);
            _texture.draw(img_t);
            _texture.draw(img_r);
            _texture.draw(img_b);
            _texture.draw(img_l_t);
            _texture.draw(img_l_b);
            _texture.draw(img_r_t);
            _texture.draw(img_r_b);
         });
         this._image = new Image(_texture);
         this._image.textureSmoothing = TextureSmoothing.NONE;
         this._elements.addChild(this._image);
         this._txt_caption = new TextField(this._image.width - 10,8,lang.menu[92]);
         this._txt_caption.format.horizontalAlign = "center";
         this._txt_caption.format.verticalAlign = "center";
         this._txt_caption.format.size = 8 + text_fonts.FontSizeExtra;
         this._txt_caption.format.font = text_fonts.Common_name;
         this._txt_caption.format.color = 4605510;
         this._txt_caption.autoSize = TextFieldAutoSize.VERTICAL;
         this._txt_caption.x = 5;
         this._txt_caption.y = 10;
         this._elements.addChild(this._txt_caption);
         this._txt_discription = new TextField(this._image.width - 10,6,lang.menu[93]);
         this._txt_discription.format.horizontalAlign = "center";
         this._txt_discription.format.verticalAlign = "center";
         this._txt_discription.format.size = 6 + text_fonts.FontSizeExtra;
         this._txt_discription.format.font = text_fonts.Common_name;
         this._txt_discription.format.color = 4605510;
         this._txt_discription.autoSize = TextFieldAutoSize.VERTICAL;
         this._txt_discription.x = 5;
         this._txt_discription.y = this._txt_caption.y + this._txt_caption.height + 7;
         this._elements.addChild(this._txt_discription);
         this._bar = new zones_bar(_width - 16,(_width - 16) / 4);
         this._bar.x = (this._image.width - this._bar.width) / 2;
         this._bar.y = Math.max((this._image.height - this._bar.height) / 2,this._txt_discription.y + this._txt_discription.height + 5);
         this._elements.addChild(this._bar);
         _catch_btn = new button(button.type_red,-1,"CatchBTN");
         _catch_btn.ShowText(lang.menu[91],8,16777215);
         _catch_btn.x = (this._image.width - _catch_btn.width) / 2;
         _catch_btn.y = this._bar.y + this._bar.height / 2 + (this._image.height - this._bar.y - this._bar.height) / 2 - _catch_btn.height / 2;
         this._elements.addChild(_catch_btn);
         this._elements.x = (screen.width - this._elements.width) / 2;
         this._elements.y = (screen.height - this._elements.height) / 2;
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         param1.stopPropagation();
      }
      
      public function GetResult() : Boolean
      {
         var _loc1_:Boolean = false;
         if(this._bar != null)
         {
            _loc1_ = this._bar.CheckFloatInArea();
            if(_loc1_)
            {
               Game.SoundManager.play_result_success();
            }
            else
            {
               Game.SoundManager.play_result_fail();
            }
            return _loc1_;
         }
         return false;
      }
      
      public function Update(param1:Number) : *
      {
         if(this._bar != null)
         {
            this._bar.Update(param1);
         }
      }
      
      public function Destroy() : void
      {
         if(this._black_bg != null)
         {
            this._black_bg.removeEventListeners();
            removeChild(this._black_bg,true);
            this._black_bg = null;
         }
         if(this._catch_btn != null)
         {
            this._catch_btn.Destroy();
         }
         this._catch_btn = null;
         if(this._txt_caption != null)
         {
            this._elements.removeChild(this._txt_caption,true);
            this._txt_caption = null;
         }
         if(this._txt_discription != null)
         {
            this._elements.removeChild(this._txt_discription,true);
            this._txt_discription = null;
         }
         if(this._bar != null)
         {
            this._bar.Destroy();
            this._bar = null;
         }
         if(this._image != null)
         {
            this._elements.removeChild(this._image,true);
            this._image = null;
         }
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      private function LoadTextures() : void
      {
         if(textures_loaded)
         {
            return;
         }
         _texture_black_bg = game_ui.atlas.getTexture("black_dot");
         _texture_l_t = game_ui.atlas.getTexture("popup_l_t");
         _texture_l = game_ui.atlas.getTexture("popup_l");
         _texture_l_b = game_ui.atlas.getTexture("popup_l_b");
         _texture_t = game_ui.atlas.getTexture("popup_t");
         _texture_r_t = game_ui.atlas.getTexture("popup_r_t");
         _texture_r = game_ui.atlas.getTexture("popup_r");
         _texture_r_b = game_ui.atlas.getTexture("popup_r_b");
         _texture_b = game_ui.atlas.getTexture("popup_b");
         _texture_c = game_ui.atlas.getTexture("popup_c");
         _texture_arrow = game_ui.atlas.getTexture("popup_arrow");
         textures_loaded = true;
      }
   }
}

