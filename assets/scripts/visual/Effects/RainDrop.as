package visual.Effects
{
   import objects.resources.ResourceType;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import visual.screen;
   import world.Managers.TimeManager;
   
   public class RainDrop extends Sprite
   {
      
      private static var _txtr:Texture;
      
      private var _image:Image;
      
      private var speed_x:Number = -1.5;
      
      private var speed_y:Number = 3;
      
      private var y_destroy:int = 0;
      
      public var dieing:Boolean = false;
      
      public var endTimer:Number = 0;
      
      public function RainDrop()
      {
         super();
         this.y_destroy = Math.random() * screen.height * 1.1;
         this.y = Math.random() * screen.height;
         this.x = Math.random() * screen.width;
         if(_txtr == null)
         {
            _txtr = ResourceType.atlas.getTexture("rainDrop");
         }
         this._image = new Image(_txtr);
         this._image.textureSmoothing = TextureSmoothing.NONE;
         this._image.color = TimeManager.CurrentColor;
         addChild(this._image);
         var _loc1_:Number = Math.random();
         if(_loc1_ < 0.6)
         {
            this.speed_x += 0.5;
            this.speed_y -= 0.5;
         }
      }
      
      public function Tint(param1:uint) : void
      {
      }
      
      public function Destroy() : void
      {
         if(this._image != null)
         {
            removeChild(this._image,true);
            this._image = null;
         }
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function Update(param1:Number) : void
      {
         if(this.y > this.y_destroy)
         {
            this.y_destroy = Math.random() * screen.height * 1.1;
            this.dieing = true;
         }
         if(this.dieing)
         {
            this.endTimer += param1;
            this._image.alpha -= param1;
            if(this.endTimer > 0)
            {
               this.dieing = false;
               y = -10;
               this.endTimer = 0;
            }
            return;
         }
         if(this.x < -5)
         {
            this.x = screen.width;
         }
         this.x += this.speed_x * param1 * 60;
         this.y += this.speed_y * param1 * 60;
      }
   }
}

