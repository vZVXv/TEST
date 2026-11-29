package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   
   public class progress_bar_2 extends Sprite
   {
      
      private var stages:int = 0;
      
      private var images:Vector.<Image>;
      
      private var textures:Vector.<Texture>;
      
      public function progress_bar_2(param1:Vector.<String>)
      {
         super();
         var _loc2_:int = 0;
         this.stages = param1.length;
         this.images = new Vector.<Image>(this.stages,true);
         this.textures = new Vector.<Texture>(this.stages,true);
         this.touchable = false;
         _loc2_ = 0;
         while(_loc2_ < this.stages)
         {
            this.textures[int(_loc2_)] = Game.AM.getTexture(param1[int(_loc2_)]);
            this.images[int(_loc2_)] = new Image(this.textures[int(_loc2_)]);
            addChild(this.images[int(_loc2_)]);
            this.images[int(_loc2_)].touchable = false;
            this.images[int(_loc2_)].textureSmoothing = TextureSmoothing.NONE;
            this.images[int(_loc2_)].visible = false;
            _loc2_++;
         }
      }
      
      public function Set(param1:int, param2:int) : void
      {
         if(param1 > param2)
         {
            this.SetVisible(this.stages - 1);
            return;
         }
         if(param1 < 0)
         {
            this.SetVisible(-1);
            return;
         }
         var _loc3_:Number = param2 / this.stages;
         var _loc4_:* = int(Math.floor(param1 / _loc3_));
         if(_loc4_ == this.stages)
         {
            _loc4_--;
         }
         this.SetVisible(_loc4_);
      }
      
      private function SetVisible(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.stages)
         {
            if(param1 == _loc2_)
            {
               this.images[int(_loc2_)].visible = true;
            }
            else
            {
               this.images[int(_loc2_)].visible = false;
            }
            _loc2_++;
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.stages)
         {
            removeChild(this.images[int(_loc1_)]);
            this.images[int(_loc1_)].dispose();
            this.images[int(_loc1_)] = null;
            this.textures[int(_loc1_)].dispose();
            this.textures[int(_loc1_)] = null;
            _loc1_++;
         }
         if(parent != null)
         {
            removeFromParent(true);
         }
      }
   }
}

