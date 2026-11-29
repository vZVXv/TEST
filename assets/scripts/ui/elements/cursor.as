package ui.elements
{
   import objects.resources.ResourceType;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.TextureSmoothing;
   
   public class cursor extends Sprite
   {
      
      private var img:Image;
      
      public function cursor()
      {
         super();
      }
      
      public function SetResource(param1:ResourceType) : *
      {
         if(this.img != null)
         {
            removeChild(this.img,true);
            this.img = null;
         }
         this.img = new Image(param1._texture);
         addChild(this.img);
         this.img.x = -this.img.width * 1.5;
         this.img.y = -this.img.height * 1.5;
         this.img.textureSmoothing = TextureSmoothing.NONE;
         this.img.scaleX = 3;
         this.img.scaleY = this.img.scaleX;
      }
      
      public function UnsetResource() : void
      {
         if(this.img != null)
         {
            removeChild(this.img,true);
            this.img = null;
         }
      }
      
      public function Destroy() : void
      {
         if(this.img != null)
         {
            removeChild(this.img,true);
            this.img = null;
         }
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
   }
}

