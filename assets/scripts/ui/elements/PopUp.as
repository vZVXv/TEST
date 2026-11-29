package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.text.TextField;
   import starling.text.TextFieldAutoSize;
   import starling.textures.RenderTexture;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.text_fonts;
   import ui.game_ui;
   import visual.screen;
   
   public class PopUp extends Sprite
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
      
      private static var textures_loaded:Boolean = false;
      
      private var _image:Image;
      
      private var text_fields:Vector.<TextField>;
      
      internal var _width:int;
      
      internal var _height:int;
      
      internal var _X:int;
      
      internal var _Y:int;
      
      internal var _text:String;
      
      public var time_exist:Number = 0;
      
      public var time_max:Number = 5;
      
      private var _position:String;
      
      public function PopUp(param1:int = 100, param2:int = 50, param3:int = 100, param4:String = "")
      {
         var y_shift:int;
         var len:int;
         var shift_x:int;
         var shift_y:int;
         var textRows:Array = null;
         var i:int = 0;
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
         var _width_temp:int = 0;
         var text_field:TextField = null;
         var X:int = param1;
         var Y:int = param2;
         var width:int = param3;
         var text:String = param4;
         super();
         if(textures_loaded == false)
         {
            this.LoadTextures();
         }
         this.touchable = false;
         this._width = width;
         this._X = X;
         this._Y = Y;
         this._text = text;
         textRows = this._text.split("/n");
         i = 0;
         while(i < textRows.length)
         {
            _width_temp = (textRows[i] as String).length * 6 + 8;
            if(this._width < _width_temp)
            {
               this._width = _width_temp;
            }
            i++;
         }
         this._width += 6;
         this.text_fields = new Vector.<TextField>();
         y_shift = 6 + 4;
         len = int(textRows.length);
         i = 0;
         while(i < len)
         {
            text_field = new TextField(this._width,1000,textRows[int(i)]);
            text_field.format.horizontalAlign = "center";
            text_field.format.verticalAlign = "top";
            if(i == 0)
            {
               text_field.format.size = 7 + text_fonts.FontSizeExtra;
               text_field.format.color = 3355443;
               if(len > 3)
               {
                  text_field.format.color = 15237125;
               }
               else if(len > 2)
               {
                  text_field.format.color = 2001853;
               }
            }
            else
            {
               text_field.format.size = 6 + text_fonts.FontSizeExtra;
               text_field.format.color = 5592405;
            }
            text_field.format.font = text_fonts.Common_name;
            text_field.autoSize = TextFieldAutoSize.VERTICAL;
            text_field.x = 4;
            text_field.y = y_shift;
            y_shift += text_field.height - 1;
            this.text_fields.push(text_field);
            i++;
         }
         this._width = Math.max(25,this._width + 8);
         this._height = Math.max(y_shift,14);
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
            _texture.draw(img_arrow);
            var _loc1_:int = 0;
            while(_loc1_ < textRows.length)
            {
               _texture.draw(text_fields[_loc1_]);
               _loc1_++;
            }
         });
         this._image = new Image(_texture);
         this._image.textureSmoothing = TextureSmoothing.NONE;
         addChild(this._image);
         this._image.x = -(img_arrow.x + shift_x);
         this._image.y = -(img_arrow.y + shift_y);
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
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.text_fields.length)
         {
            this.text_fields[int(_loc1_)].dispose();
            this.text_fields[int(_loc1_)] = null;
            _loc1_++;
         }
         this.text_fields = null;
         removeChild(this._image,true);
         this._image = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
   }
}

