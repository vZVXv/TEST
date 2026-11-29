package visual.Effects
{
   import objects.GameObject;
   import starling.display.Image;
   import starling.text.TextField;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.text_fonts;
   
   public class ResourcePickup extends GameObject
   {
      
      private var _text:TextField;
      
      private var _img:Image;
      
      private var _delay:Number = 0;
      
      private var _downMoving:int = 1;
      
      internal var speed:int = 1;
      
      public function ResourcePickup(param1:String, param2:Texture, param3:int, param4:int, param5:uint = 4294901760, param6:Number = 0, param7:Boolean = false)
      {
         super(param3,param4);
         this._delay = param6 + 0.1;
         x += 0;
         y -= Settings.tile_size / 2;
         if(param7)
         {
            this._downMoving = -1;
         }
         this._text = new TextField(param1.length * 8 + 2,10,param1);
         this._text.format.horizontalAlign = "left";
         this._text.format.size = 6 + text_fonts.FontSizeExtra;
         this._text.format.font = text_fonts.Common_name;
         this._text.format.color = param5;
         this._text.x = 16;
         this._text.alpha = 0;
         this._text.touchable = false;
         addChild(this._text);
         this._img = new Image(param2);
         this._img.textureSmoothing = TextureSmoothing.NONE;
         this._img.touchable = false;
         this._img.alpha = 0;
         if(param1 == "")
         {
            this._img.x = Settings.tile_size / 2 - param2.width / 2;
         }
         addChild(this._img);
      }
      
      override public function Destroy() : void
      {
         if(this._text != null)
         {
            removeChild(this._text,true);
            this._text = null;
         }
         if(this._img != null)
         {
            removeChild(this._img,true);
            this._img = null;
         }
         if(parent != null)
         {
            removeChild(this,true);
         }
         KillMe = true;
         super.Destroy();
      }
      
      override public function Update(param1:Number) : void
      {
         if(this._delay > 0)
         {
            this._delay -= param1;
            if(this._delay <= 0)
            {
               this._text.alpha = 1;
               this._img.alpha = 1;
            }
            return;
         }
         if(this._text != null)
         {
            this._text.alpha -= param1 * this.speed;
            this._text.y -= param1 * 10 * this.speed * this._downMoving;
            this._img.alpha -= param1 * this.speed;
            this._img.y -= param1 * 10 * this.speed * this._downMoving;
            if(this._text.alpha <= 0)
            {
               this.Destroy();
               return;
            }
            return;
         }
      }
   }
}

