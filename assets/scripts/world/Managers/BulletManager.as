package world.Managers
{
   import objects.GameObject;
   import objects.creatures.DamageType;
   import starling.core.Starling;
   import starling.events.Event;
   import system.Events.*;
   import visual.Effects.Bullet.Bullet;
   import visual.Effects.Bullet.BulletInfo;
   import visual.Effects.Bullet.BulletType;
   import visual.Effects.Bullet.BulletTypes;
   
   public class BulletManager extends IVisualManager
   {
      
      public function BulletManager()
      {
         super();
         VisualObjectsList = new Vector.<GameObject>();
         BulletTypes.MakeTypes();
         Starling.current.stage.addEventListener(Events.BULLET_FIRE,this.OnBulletAdded);
      }
      
      public function Unload() : void
      {
         var _loc1_:GameObject = null;
         Starling.current.stage.removeEventListener(Events.BULLET_FIRE,this.OnBulletAdded);
         for each(_loc1_ in VisualObjectsList)
         {
            _loc1_.Destroy();
            _loc1_ = null;
         }
         VisualObjectsList = null;
      }
      
      private function OnBulletAdded(param1:Event, param2:BulletInfo) : *
      {
         this.AddBullet(param2._type,param2._X,param2._Y,param2._X_dest,param2._Y_dest,param2._type._damageType);
         Game.SoundManager.play_fireball();
      }
      
      public function AddBullet(param1:BulletType, param2:int, param3:int, param4:int, param5:int, param6:DamageType, param7:int = 0) : void
      {
         var _loc8_:Bullet = null;
         _loc8_ = Bullet.GetBullet(param1,param2,param3,param4,param5);
         _loc8_.Rotate();
         _loc8_._custom_damage_type = param6;
         _loc8_._custom_damage = param7;
         VisualObjectsList.push(_loc8_);
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc3_:GameObject = null;
         if(VisualObjectsList == null)
         {
            return;
         }
         var _loc2_:int = 0;
         for each(_loc3_ in VisualObjectsList)
         {
            if(_loc3_.KillMe == true && _loc3_._rendered == false)
            {
               VisualObjectsList.splice(_loc2_,1);
               _loc3_.Destroy();
               _loc3_ = null;
               break;
            }
            if(!(_loc3_.KillMe == true || _loc3_._rendered == false))
            {
               _loc3_.Update(param1);
               _loc2_++;
            }
         }
      }
   }
}

