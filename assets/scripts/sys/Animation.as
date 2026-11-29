package sys
{
   import flash.utils.Dictionary;
   import starling.core.Starling;
   import starling.display.MovieClip;
   import starling.display.Sprite;
   import starling.textures.TextureAtlas;
   import starling.textures.TextureSmoothing;
   
   public class Animation extends Sprite
   {
      
      private var _animations:Dictionary;
      
      private var _atlas:TextureAtlas;
      
      private var _currentAnimation:String;
      
      private var _currentMC:MovieClip;
      
      public function Animation(param1:TextureAtlas)
      {
         super();
         this._animations = new Dictionary();
         this._atlas = param1;
      }
      
      public function SetTint(param1:uint) : *
      {
         this._currentMC.color = param1;
      }
      
      public function Destroy() : void
      {
         removeChild(this._animations[this._currentAnimation]);
         Starling.juggler.remove(this._animations[this._currentAnimation]);
         this._animations = null;
         this._atlas = null;
         removeFromParent(true);
      }
      
      public function play(param1:String) : void
      {
         if(this._currentAnimation == param1)
         {
            this._currentMC.play();
            return;
         }
         if(!this._animations[param1])
         {
            throw new Error("No animation called " + param1);
         }
         if(this._currentAnimation)
         {
            removeChild(this._animations[this._currentAnimation]);
            Starling.juggler.remove(this._animations[this._currentAnimation]);
         }
         addChild(this._animations[param1]);
         this._currentMC = this._animations[param1];
         this._currentMC.play();
         Starling.juggler.add(this._animations[param1]);
         this._currentAnimation = param1;
      }
      
      public function stop(param1:int = -1) : void
      {
         this._currentMC.stop();
         if(param1 != -1 && this._currentMC.numFrames > param1)
         {
            this._currentMC.currentFrame = param1;
         }
      }
      
      public function addAnimation(param1:String, param2:Number = 0) : void
      {
         var _loc3_:MovieClip = new MovieClip(this._atlas.getTextures(param1),param2);
         _loc3_.textureSmoothing = TextureSmoothing.NONE;
         this._animations[param1] = _loc3_;
      }
      
      public function SetFps(param1:String, param2:Number = 0) : void
      {
         (this._animations[param1] as MovieClip).fps = param2;
      }
   }
}

