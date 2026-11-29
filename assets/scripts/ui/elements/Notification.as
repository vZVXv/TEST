package ui.elements
{
   import starling.core.Starling;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.Event;
   import starling.events.TouchEvent;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.RenderTexture;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.Events.Events;
   import system.Events.NotificationAnswer;
   import system.text_fonts;
   import ui.game_ui;
   import visual.screen;
   
   public class Notification extends Sprite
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
      
      public static const _type_no_buttons:int = 0;
      
      public static const _type_ok_cancel_buttons:int = 1;
      
      public static const _type_cancel_button:int = 2;
      
      private static var textures_loaded:Boolean = false;
      
      private var _texture_image:Texture;
      
      private var _image:Image;
      
      private var text_field:TextField;
      
      internal var _width:int;
      
      internal var _height:int;
      
      internal var _X:int;
      
      internal var _Y:int;
      
      internal var _text:String;
      
      public var time_exist:Number = 0;
      
      public var time_max:Number = 3;
      
      private var _position:String;
      
      private var _black_bg:Image;
      
      private var _btn_ok:button;
      
      private var _btn_cancel:button;
      
      private var _btn_ok_name:String = "NotificationOK";
      
      private var _btn_cancel_name:String = "NotificationCalcel";
      
      private var _type:int = 0;
      
      private var _requestID:String = "";
      
      public var progressBar:progressbar_notify;
      
      public function Notification(param1:NotificationParams)
      {
         var texture_text_shif_x:int;
         var shift_x:int;
         var shift_y:int;
         var img_arrow:Image = null;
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
         var img_img:Image = null;
         var data:NotificationParams = param1;
         super();
         if(textures_loaded == false)
         {
            this.LoadTextures();
         }
         this._texture_image = data._texture;
         this.touchable = false;
         this._type = data._btn_types;
         this._width = data._width;
         this._X = data._X;
         this._Y = data._Y;
         this._text = data._text;
         this.time_max = data._duration;
         this._requestID = data._requestID;
         if(this._type == _type_ok_cancel_buttons)
         {
            this._btn_ok = new button(button.type_ok,-1,this._btn_ok_name);
            this._btn_cancel = new button(button.type_cancel,-1,this._btn_cancel_name);
         }
         else if(this._type == _type_cancel_button)
         {
            this._btn_cancel = new button(button.type_cancel,-1,this._btn_cancel_name);
            this.progressBar = new progressbar_notify(this._width - 16 - this._btn_cancel.width);
         }
         texture_text_shif_x = 0;
         if(this._texture_image != null)
         {
            texture_text_shif_x = this._texture_image.width + 5;
         }
         this.text_field = new TextField(this._width - 10 - texture_text_shif_x,1000,this._text);
         this.text_field.format.horizontalAlign = "left";
         this.text_field.format.verticalAlign = "top";
         this.text_field.format.size = 7 + text_fonts.FontSizeExtra;
         this.text_field.format.font = text_fonts.Common_name;
         this.text_field.format.color = 3355443;
         this.text_field.autoSize = TextFieldAutoSize.VERTICAL;
         if(this._texture_image != null)
         {
            this.text_field.x = this._texture_image.width + 10;
         }
         else
         {
            this.text_field.x = 5;
         }
         this.text_field.y = 6 + 4;
         if(this.text_field.height < 14)
         {
            this.text_field.autoSize = TextFieldAutoSize.BOTH_DIRECTIONS;
         }
         if(this._texture_image != null)
         {
            this._width = Math.max(this._width,this.text_field.width + this._texture_image.width + 5 + 8);
            this._height = Math.max(this.text_field.height + 8,14);
            this._height = Math.max(this._height,this._texture_image.height + 10);
         }
         else
         {
            this._width = Math.max(20,this.text_field.width + 8);
            this._height = Math.max(this.text_field.height + 8,14);
         }
         if(this._type != _type_no_buttons)
         {
            this._height += this._btn_cancel.height + 6;
            this._black_bg = new Image(_texture_black_bg);
            this._black_bg.textureSmoothing = TextureSmoothing.NONE;
            this._black_bg.width = screen.width;
            this._black_bg.height = screen.height;
            this._black_bg.touchable = true;
            this.touchable = true;
            Starling.current.stage.addEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         }
         this.CalcPosition();
         img_arrow = new Image(_texture_arrow);
         img_arrow.textureSmoothing = TextureSmoothing.NONE;
         _texture = new RenderTexture(this._width,this._height + img_arrow.height + 6,false);
         img_l_t = new Image(_texture_l_t);
         img_l_t.textureSmoothing = TextureSmoothing.NONE;
         img_l_t.y += 6;
         img_l_b = new Image(_texture_l_b);
         img_l_b.textureSmoothing = TextureSmoothing.NONE;
         img_l_b.y = this._height - img_l_b.height;
         img_l_b.y += 6;
         img_l = new Image(_texture_l);
         img_l.textureSmoothing = TextureSmoothing.NONE;
         img_l.y = img_l_t.height;
         img_l.height = img_l_b.y - img_l.y;
         img_l.y += 6;
         img_r_t = new Image(_texture_r_t);
         img_r_t.textureSmoothing = TextureSmoothing.NONE;
         img_r_t.x = this._width - img_r_t.width;
         img_r_t.y += 6;
         img_t = new Image(_texture_t);
         img_t.textureSmoothing = TextureSmoothing.NONE;
         img_t.x = img_l_t.width;
         img_t.width = img_r_t.x - img_t.x;
         img_t.y += 6;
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
         if(this._texture_image != null)
         {
            img_img = new Image(this._texture_image);
            img_img.textureSmoothing = TextureSmoothing.NONE;
            img_img.x = 6;
            img_img.y = 6 + 5;
         }
         shift_x = img_arrow.width / 2;
         shift_y = img_arrow.height;
         switch(this._position)
         {
            case "UP_":
               img_arrow.rotation = Math.PI;
               img_arrow.x = this._width / 2 + img_arrow.width / 2;
               img_arrow.y = img_arrow.height / 2 + 6;
               shift_x *= -1;
               shift_y *= -1;
               break;
            case "BOTTOM_":
               img_arrow.x = this._width / 2 - img_arrow.width / 2;
               img_arrow.y = this._height - 3 + 6;
               break;
            case "UP_LEFT":
               img_arrow.rotation = Math.PI;
               img_arrow.x = img_arrow.width + img_t.x;
               img_arrow.y = img_arrow.height / 2 + 6;
               shift_x *= -1;
               shift_y *= -1;
               break;
            case "BOTTOM_LEFT":
               img_arrow.y = this._height - 3 + 6;
               img_arrow.x = img_b.x;
               break;
            case "UP_RIGHT":
               img_arrow.x = img_r_t.x;
               img_arrow.rotation = Math.PI;
               img_arrow.y = img_arrow.height / 2 + 6;
               shift_x *= -1;
               shift_y *= -1;
               break;
            case "BOTTOM_RIGHT":
               img_arrow.y = this._height - 3 + 6;
               img_arrow.x = img_r_t.x - img_arrow.width;
         }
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
            _texture.draw(text_field);
            if(_texture_image != null)
            {
               _texture.draw(img_img);
            }
         });
         if(this._black_bg != null)
         {
            addChild(this._black_bg);
            this._black_bg.x = -data._X;
            this._black_bg.y = 0;
            this._black_bg.alpha = 0.5;
            this._black_bg.addEventListener(TouchEvent.TOUCH,this.onTouch);
         }
         this._image = new Image(_texture);
         this._image.textureSmoothing = TextureSmoothing.NONE;
         addChild(this._image);
         this._image.x = -(img_arrow.x + shift_x);
         this._image.y = -(img_arrow.y + shift_y);
         if(this._btn_ok != null)
         {
            this._btn_ok.x = 5 + this._image.x;
            this._btn_ok.y = this._height - 3 - this._btn_ok.height;
            addChild(this._btn_ok);
         }
         if(this._btn_cancel != null)
         {
            this._btn_cancel.x = this._width - 5 - this._btn_cancel.width + this._image.x;
            this._btn_cancel.y = this._height - 3 - this._btn_cancel.height;
            addChild(this._btn_cancel);
            if(this.progressBar != null)
            {
               this.progressBar.x = this._image.x + 8;
               this.progressBar.y = this._btn_cancel.y + this._btn_cancel.height / 2;
               addChild(this.progressBar);
            }
         }
      }
      
      private function CalcPosition() : void
      {
         this.x = this._X;
         this.y = this._Y;
         this._position = "";
         if(this._Y < screen.height / 2)
         {
            this._position += "UP_";
         }
         else
         {
            this._position += "BOTTOM_";
         }
         if(this._X < this._width / 2)
         {
            this._position += "LEFT";
         }
         if(this._X > screen.width - this._width / 2)
         {
            this._position += "RIGHT";
         }
      }
      
      private function OnButtonEndTouch(param1:Event, param2:String) : *
      {
         switch(param2)
         {
            case this._btn_ok_name:
               Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_ANSWER,true,new NotificationAnswer(this._requestID,NotificationAnswer._type_ok));
               this.time_max = 0;
               break;
            case this._btn_cancel_name:
               if(this.progressBar != null)
               {
                  this.progressBar.Destroy();
                  this.progressBar = null;
               }
               Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_ANSWER,true,new NotificationAnswer(this._requestID,NotificationAnswer._type_cancel));
               this.time_max = 0;
         }
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function LoadTextures() : void
      {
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
         _texture_black_bg = game_ui.atlas.getTexture("black_dot");
         textures_loaded = true;
      }
      
      public function Destroy() : void
      {
         if(this.progressBar != null)
         {
            Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_ANSWER,true,new NotificationAnswer(this._requestID,NotificationAnswer._type_ok));
         }
         removeEventListeners();
         Starling.current.stage.removeEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         this.text_field = null;
         this._texture_image = null;
         if(this._btn_ok != null)
         {
            this._btn_ok.Destroy();
            this._btn_ok = null;
         }
         if(this._btn_cancel != null)
         {
            this._btn_cancel.Destroy();
            this._btn_cancel = null;
         }
         if(this._black_bg != null)
         {
            this._black_bg.removeEventListeners();
            removeChild(this._black_bg,true);
            this._black_bg = null;
         }
         if(this.progressBar != null)
         {
            this.progressBar.Destroy();
            this.progressBar = null;
         }
         removeChild(this._image,true);
         this._image = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
   }
}

