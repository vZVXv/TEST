package visual.Effects
{
   import objects.GameObject;
   import sys.Animation;
   import ui.game_ui;
   
   public class TeleportEffect extends GameObject
   {
      
      private static var Chache:Vector.<TeleportEffect>;
      
      private static const timeElapsed_step:Number = 1 / Settings.sprite_fps;
      
      private static const maxFrames:int = 3;
      
      public var anim:Animation;
      
      private var timeElapsed:Number = 0;
      
      private var currFrame:int = 0;
      
      public function TeleportEffect(param1:int, param2:int)
      {
         super(param1,param2);
         this.anim = new Animation(game_ui.atlas);
         this.anim.addAnimation("teleportEffect_",Settings.sprite_fps);
         this.anim.touchable = false;
         this.anim.y -= 32;
         addChild(this.anim);
         this.Init();
         Chache.push(this);
      }
      
      public static function GetTeleportEffect(param1:int, param2:int) : TeleportEffect
      {
         if(Chache == null)
         {
            Chache = new Vector.<TeleportEffect>();
         }
         var _loc3_:int = int(Chache.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(Chache[int(_loc4_)].KillMe == true)
            {
               Chache[int(_loc4_)].Init();
               Chache[int(_loc4_)].SetPosition(param1,param2);
               return Chache[int(_loc4_)];
            }
            _loc4_++;
         }
         return new TeleportEffect(param1,param2);
      }
      
      public function Init() : void
      {
         this.anim.play("teleportEffect_");
         this.timeElapsed = 0;
         this.currFrame = 0;
         this.anim.stop(0);
         KillMe = false;
      }
      
      override public function Destroy() : void
      {
         if(parent != null)
         {
            parent.removeChild(this,false);
         }
      }
      
      override public function Update(param1:Number) : void
      {
         if(KillMe == true)
         {
            return;
         }
         this.timeElapsed += param1;
         if(this.timeElapsed > timeElapsed_step)
         {
            if(this.currFrame == maxFrames - 1)
            {
               KillMe = true;
               return;
            }
            this.timeElapsed = 0;
            ++this.currFrame;
            this.anim.stop(this.currFrame);
         }
      }
   }
}

