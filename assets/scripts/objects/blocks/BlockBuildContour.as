package objects.blocks
{
   import objects.GameObject;
   import starling.display.Image;
   import starling.textures.Texture;
   
   public class BlockBuildContour extends GameObject
   {
      
      public static var texture:Texture;
      
      public static var image:Image;
      
      public function BlockBuildContour()
      {
         this.touchable = false;
         super(0,0,1,1);
         if(texture == null)
         {
            texture = Block.atlas.getTexture("BuildEffect");
         }
         image = new Image(texture);
         image.y -= 34;
         addChild(image);
         image.touchable = false;
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(image != null)
         {
            removeChild(image,true);
         }
         image = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function SetHide() : void
      {
         if(image == null)
         {
            return;
         }
         image.visible = false;
         image.alpha = 0;
      }
      
      public function SetSemiTransperent() : void
      {
         if(image == null)
         {
            return;
         }
         image.visible = true;
         image.alpha = 0.5;
      }
      
      public function SetFull() : void
      {
         if(image == null)
         {
            return;
         }
         image.visible = true;
         image.alpha = 1;
      }
   }
}

