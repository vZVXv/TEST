package visual.Effects
{
   import objects.resources.ResourceType;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   
   public class Emotion extends Sprite
   {
      
      private static var emotion_love:Texture;
      
      private static var emotion_sad:Texture;
      
      public static var _emotion_love:int = 0;
      
      public static var _emotion_sad:int = 1;
      
      private var texturesInited:Boolean = false;
      
      private var _image:Image;
      
      public function Emotion(param1:int)
      {
         super();
         this.InitTextures();
         switch(param1)
         {
            case _emotion_love:
               this._image = new Image(emotion_love);
               break;
            case _emotion_sad:
               this._image = new Image(emotion_sad);
         }
         if(this._image != null)
         {
            addChild(this._image);
            this._image.textureSmoothing = TextureSmoothing.NONE;
         }
         else
         {
            this.Destroy();
         }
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
            removeChild(this,true);
         }
      }
      
      public function Update(param1:Number) : Boolean
      {
         if(this._image != null)
         {
            this._image.alpha -= param1;
            this._image.y -= param1 * 10;
            if(this._image.alpha <= 0)
            {
               this.Destroy();
               return true;
            }
            return false;
         }
         return true;
      }
      
      private function InitTextures() : void
      {
         if(this.texturesInited)
         {
            return;
         }
         emotion_love = ResourceType.atlas.getTexture("loveHeart");
         emotion_sad = ResourceType.atlas.getTexture("sadSmile");
         this.texturesInited = true;
      }
   }
}

