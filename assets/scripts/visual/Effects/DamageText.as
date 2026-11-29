package visual.Effects
{
   import objects.GameObject;
   import starling.text.TextField;
   
   public class DamageText extends GameObject
   {
      
      private var _text:TextField;
      
      internal var speed:int = 1;
      
      public function DamageText(param1:String, param2:int, param3:int, param4:uint = 4294901760)
      {
         super(param2,param3);
         x += Math.random() * Settings.tile_size / 1.5 - Settings.tile_size / 3;
         y -= Settings.tile_size / 2;
         this._text = new TextField(Settings.tile_size,10,param1);
         this._text.format.horizontalAlign = "center";
         this._text.format.size = 8;
         this._text.format.font = "DS Pixel Cyr";
         this._text.format.color = param4;
         addChild(this._text);
      }
      
      override public function Destroy() : void
      {
         if(this._text != null)
         {
            removeChild(this._text,true);
            this._text = null;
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
         if(this._text != null)
         {
            this._text.alpha -= param1 * this.speed;
            this._text.y -= param1 * 10 * this.speed;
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

