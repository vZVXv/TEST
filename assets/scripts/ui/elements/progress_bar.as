package ui.elements
{
   import flash.geom.Rectangle;
   import starling.display.Image;
   import starling.events.Event;
   import starling.textures.RenderTexture;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import ui.game_ui;
   
   public class progress_bar extends Image
   {
      
      public static var icon_heart:String = "icon_heart";
      
      public static var icon_food:String = "icon_food";
      
      public var _maxValue:int = 10;
      
      public var _value:int = this._maxValue;
      
      private var _texture:RenderTexture;
      
      private var _icon:String;
      
      private var img:Image;
      
      private var img_texture:Texture;
      
      private var img_width:int;
      
      private var img_height:int;
      
      private var margin:int;
      
      private var image:*;
      
      private var _clip_mask:Rectangle;
      
      public function progress_bar(param1:String, param2:int = 10)
      {
         this._icon = param1;
         this._maxValue = param2;
         this.DrawTexture();
         super(this._texture);
         Game.AM.addEventListener(Event.TEXTURES_RESTORED,this.OnTextureRestore);
      }
      
      private function OnTextureRestore() : void
      {
         this.ForceDispose();
         this.DrawTexture(true);
         this.SetValue(this._value,true);
      }
      
      private function ForceDispose() : void
      {
         if(this.img != null)
         {
            this.img.dispose();
            this.img = null;
         }
         this._texture.dispose();
         this._texture = null;
      }
      
      private function DrawTexture(param1:Boolean = false) : void
      {
         var x_cur:int = 0;
         var redraw:Boolean = param1;
         x_cur = 0;
         this.margin = -2;
         if(this.img_texture == null)
         {
            this.img_texture = game_ui.atlas.getTexture(this._icon);
         }
         this.img_width = this.img_texture.width;
         this.img_height = this.img_texture.height;
         this._clip_mask = new Rectangle(0,0,(this.img_width + this.margin) * this._maxValue,this.img_height);
         this.img = new Image(this.img_texture);
         this.img.textureSmoothing = TextureSmoothing.NONE;
         this._texture = new RenderTexture(this._clip_mask.width,this.img_height,false);
         this._texture.drawBundled(function():void
         {
            var _loc1_:int = 0;
            while(_loc1_ < _maxValue)
            {
               img.x = x_cur;
               x_cur += margin + img.width;
               _texture.draw(img);
               _loc1_++;
            }
         });
         if(redraw)
         {
            this.texture = this._texture;
         }
      }
      
      public function SetValue(param1:Number, param2:Boolean = false) : void
      {
         if(this._value == param1 && param2 == false)
         {
            return;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(param1 > this._maxValue)
         {
            param1 = this._maxValue;
         }
         this._value = param1;
         this._clip_mask.width = (this.img_width + this.margin) * param1;
         setVertexPosition;
         setVertexPosition(0,this._clip_mask.left,this._clip_mask.top);
         setVertexPosition(1,this._clip_mask.right,this._clip_mask.top);
         setVertexPosition(2,this._clip_mask.left,this._clip_mask.bottom);
         setVertexPosition(3,this._clip_mask.right,this._clip_mask.bottom);
         var _loc3_:Number = 1 / this._texture.width;
         var _loc4_:Number = 1 / this._texture.height;
         setTexCoords(0,0,0);
         setTexCoords(1,this._clip_mask.right * _loc3_,0);
         setTexCoords(2,0,this._clip_mask.bottom * _loc4_);
         setTexCoords(3,this._clip_mask.right * _loc3_,this._clip_mask.bottom * _loc4_);
         setVertexDataChanged();
      }
      
      public function Destroy() : void
      {
         Game.AM.removeEventListener(Event.TEXTURES_RESTORED,this.OnTextureRestore);
         this._texture.dispose();
         this._texture = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
         super.dispose();
      }
   }
}

