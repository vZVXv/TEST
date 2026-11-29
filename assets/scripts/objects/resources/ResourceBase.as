package objects.resources
{
   import objects.GameObject;
   import starling.display.Image;
   import starling.textures.TextureSmoothing;
   import sys.Animation;
   import system.Rndm;
   
   public class ResourceBase extends GameObject
   {
      
      private static var global_id:int = 0;
      
      public var _image:Image;
      
      public var _X_dest:int = 0;
      
      public var _Y_dest:int = 0;
      
      private var anim:Animation;
      
      private var TimerMaxAlive:* = 15;
      
      private var TimerCurrent:* = 0;
      
      public var CheckMe:Boolean = true;
      
      public var _count:int = 0;
      
      public var _id:int = global_id;
      
      public var _seed:int = 0;
      
      public var _durability:int = 0;
      
      public var _res_type:ResourceType;
      
      private var angle:Number = 0;
      
      private var angle_last:Number = 0;
      
      private var _X_dest_real:int = 0;
      
      private var _Y_dest_real:int = 0;
      
      public function ResourceBase(param1:ResourceType, param2:int, param3:int, param4:int = 15, param5:int = 1, param6:int = 0, param7:int = 0)
      {
         this._res_type = param1;
         var _loc10_:int = int(global_id + 1);
         global_id = _loc10_;
         super(param2,param3);
         this._X_dest = param2;
         this._Y_dest = param3;
         this._count = param5;
         this._seed = param6;
         this._durability = param7;
         this._image = new Image(param1._texture);
         this._image.textureSmoothing = TextureSmoothing.NONE;
         addChild(this._image);
         this._image.x = Settings.tile_size / 2 - this._image.width / 2;
         this._image.y = Settings.tile_size / 2 - this._image.height / 2 - 3;
         this.anim = new Animation(ResourceType.atlas);
         this.anim.addAnimation("item_shadow_",Settings.sprite_fps);
         addChild(this.anim);
         this.anim.play("item_shadow_");
         this.anim.x = Settings.tile_size / 2 - this._image.width / 2;
         this.anim.y = Settings.tile_size / 2 - this._image.height / 2 + this._image.height / 4;
         this.anim.stop(0);
         this.TimerMaxAlive = 2 * param4 / 3 + Rndm.float(0,param4 / 3);
         var _loc8_:int = Rndm.integer(0,180);
         this.angle = _loc8_ * Math.PI / 180;
         this._image.y -= _loc8_ / 30;
      }
      
      public function MoveTo(param1:int, param2:int) : void
      {
         this._X_dest = param1;
         this._Y_dest = param2;
         this._X_dest_real = this._X_dest * Settings.tile_size;
         this._Y_dest_real = this._Y_dest * Settings.tile_size;
      }
      
      override public function SetTint(param1:uint) : void
      {
         if(this._image != null)
         {
            this._image.color = param1;
         }
      }
      
      override public function Destroy() : void
      {
         removeChild(this._image,true);
         this._image = null;
         if(this.anim != null)
         {
            this.anim.Destroy();
            removeChild(this.anim,true);
            this.anim = null;
         }
         if(parent != null)
         {
            removeFromParent(true);
         }
         super.Destroy();
      }
      
      override public function Update(param1:Number) : void
      {
         if(this.TimerMaxAlive > 0)
         {
            this.TimerCurrent += param1;
            if(this.TimerCurrent > this.TimerMaxAlive)
            {
               KillMe = true;
            }
         }
         if(this._X_dest != X || this._Y_dest != Y)
         {
            x += (this._X_dest_real - x) * 4 * param1;
            y += (this._Y_dest_real - y) * 4 * param1;
            DepthInvalidate = true;
            if(x < this._X_dest_real + 2 && x > this._X_dest_real - 2 && y < this._Y_dest_real + 2 && y > this._Y_dest_real - 2)
            {
               this.CheckMe = true;
               X = this._X_dest;
               x = X * Settings.tile_size;
               Y = this._Y_dest;
               y = Y * Settings.tile_size;
            }
         }
         this.Livitation(0.02);
      }
      
      private function Livitation(param1:Number) : void
      {
         this.angle_last = this.angle;
         this.angle += 5 * Math.PI / 180;
         if(this.angle > 2 * Math.PI)
         {
            this.angle -= 2 * Math.PI;
         }
         this._image.y -= Math.sin(this.angle) * param1 * 10;
         if(this.angle_last < Math.PI / 2 && this.angle > Math.PI / 2)
         {
            this.anim.stop(1);
         }
         if(this.angle_last < Math.PI && this.angle > Math.PI)
         {
            this.anim.stop(0);
         }
         if(this.angle_last < Math.PI * 1.5 && this.angle > Math.PI * 1.5)
         {
            this.anim.stop(1);
         }
         if(this.angle_last > Math.PI * 1.5 && this.angle < Math.PI / 2)
         {
            this.anim.stop(2);
         }
      }
   }
}

