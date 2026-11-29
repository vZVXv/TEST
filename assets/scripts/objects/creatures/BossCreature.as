package objects.creatures
{
   import flash.geom.Point;
   import sys.PathFinder;
   import system.Events.Events;
   import visual.Effects.Bullet.BulletInfo;
   import visual.screen;
   import world.Managers.TimeManager;
   
   public class BossCreature extends CreatureBase
   {
      
      public function BossCreature(param1:CreatureType)
      {
         super(param1);
      }
      
      override public function Attack(param1:Number) : void
      {
         super.Attack(param1);
      }
      
      override public function UpdateHunter(param1:Number) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:int = 0;
         var _loc4_:* = undefined;
         var _loc5_:Point = null;
         if(Type._distanceAttack == false)
         {
            super.UpdateHunter(param1);
            return;
         }
         if(X == X_dest_long_path && Y == Y_dest_long_path)
         {
            UpdateNeutral(param1);
         }
         if(X == -1 || Y == -1 || TargetCreature == null || TargetCreature.killed)
         {
            UpdateNeutral(param1);
            return;
         }
         if(TimeManager.time_hour < 21 && TimeManager.time_hour > 6 && Type._nightCreature == true)
         {
            this.Hit(10,null);
         }
         if(_idleFindPathTime > _idleFindPathTimeMax)
         {
            _idleFindPathTime = 0;
            _idleFindPath = false;
         }
         if(_idleFindPath)
         {
            _idleFindPathTime += param1;
            return;
         }
         _loc2_ = PathFinder.getStupidPath(X,Y,X_dest_long_path,Y_dest_long_path,this);
         if(_loc2_ == null || _loc2_.length == 0)
         {
            _idleFindPath = true;
            return;
         }
         _loc3_ = 0;
         _loc3_ = Math.sqrt(Math.pow(X - TargetCreature.X,2) + Math.pow(Y - TargetCreature.Y,2));
         if(_loc2_.length > 1)
         {
            _loc4_ = _loc2_[1];
            if(_loc4_.x != X || _loc4_.y != Y)
            {
               _loc5_ = new Point(_loc4_.x - X,_loc4_.y - Y);
               SetTrueDirection(_loc5_);
               if(_loc3_ > 3 && CheckCanFitSpace(_loc4_.x,_loc4_.y,Type.ground_water_type) && Manager.CheckCellFree(_loc4_.x,_loc4_.y))
               {
                  X_dest = _loc4_.x;
                  Y_dest = _loc4_.y;
                  X_dest_real = X_dest * screen.grid_size + ShiftX;
                  Y_dest_real = Y_dest * screen.grid_size + ShiftY;
                  Idle = false;
                  Running = true;
               }
               else
               {
                  Attacking = true;
                  SelectSprites(true);
                  X_dest_long_path = X;
                  Y_dest_long_path = Y;
                  dispatchEventWith(Events.BULLET_FIRE,true,new BulletInfo(Type._bulletType,X,Y,TargetCreature.X,TargetCreature.Y));
               }
            }
         }
         hit_self = false;
      }
      
      override public function Hit(param1:int, param2:CreatureBase) : void
      {
         var _loc3_:int = HP;
         super.Hit(param1,param2);
         if(HP <= HP_max * 2 / 3 && _loc3_ > HP_max * 2 / 3)
         {
            this.SpawnAcolyte(0);
            if(Type._teleportates)
            {
               this.Teleport();
            }
         }
         if(HP <= HP_max * 1 / 3 && _loc3_ > HP_max * 1 / 3)
         {
            this.SpawnAcolyte(1);
            if(Type._teleportates)
            {
               this.Teleport();
            }
         }
      }
      
      public function SpawnAcolyte(param1:int) : void
      {
         if(Type._acolytes != null)
         {
            if(param1 > Type._acolytes.length - 1)
            {
               return;
            }
            Manager.SpawnBaseAcolyte(this.X,this.Y,Type._acolytes[int(param1)],2);
         }
      }
      
      public function Teleport() : void
      {
         Game.SoundManager.play_teleport();
         dispatchEventWith(Events.TELEPORT_EFFECT,true,new Point(X,Y));
         var _loc1_:Point = Manager.FindTeleportPoint(this.X,this.Y,5,Type.ground_water_type);
         SetPosition(_loc1_.x,_loc1_.y);
         dispatchEventWith(Events.TELEPORT_EFFECT,true,new Point(_loc1_.x,_loc1_.y));
      }
   }
}

