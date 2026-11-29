package visual.Effects.Bullet
{
   import objects.GameObject;
   import objects.creatures.CreatureAttackPoint;
   import objects.creatures.DamageType;
   import starling.display.Image;
   import sys.MathE;
   import system.Events.Events;
   import visual.screen;
   
   public class Bullet extends GameObject
   {
      
      public static var Chache:Vector.<Bullet> = new Vector.<Bullet>();
      
      public var _type:BulletType;
      
      public var _X_dest:int = 0;
      
      public var _Y_dest:int = 0;
      
      public var _custom_damage:int = 0;
      
      public var _custom_damage_type:DamageType = DamageType.COMMON;
      
      private var _img:Image;
      
      public function Bullet(param1:BulletType, param2:int, param3:int, param4:int, param5:int)
      {
         if(Chache == null)
         {
            BulletTypes.MakeTypes();
            Chache = new Vector.<Bullet>();
         }
         this._type = param1;
         this._X_dest = param4;
         this._Y_dest = param5;
         super(param2,param3);
         this._img = new Image(Game.AM.getTexture(this._type._sprite));
         this.x += screen.grid_size / 2 - this._img.width / 2;
         this.y += screen.grid_size / 2 - this._img.height / 2;
         addChild(this._img);
         this._img.x = -this._img.width / 2;
         this._img.y = -this._img.height / 2;
         addChild(this._img);
         this.pivotX = this._img.width / 2;
         this.pivotY = this._img.height / 2;
         Chache.push(this);
      }
      
      public static function GetBullet(param1:BulletType, param2:int, param3:int, param4:int, param5:int) : Bullet
      {
         var _loc8_:Bullet = null;
         var _loc6_:int = int(Chache.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            if(Chache[int(_loc7_)].KillMe == true && Chache[int(_loc7_)]._type._id == param1._id)
            {
               _loc8_ = Chache[int(_loc7_)];
               _loc8_.Init();
               _loc8_.SetPosition(param2,param3);
               _loc8_.x += screen.grid_size / 2;
               _loc8_.y += screen.grid_size / 2;
               _loc8_._X_dest = param4;
               _loc8_._Y_dest = param5;
               return _loc8_;
            }
            _loc7_++;
         }
         return new Bullet(param1,param2,param3,param4,param5);
      }
      
      public function Rotate() : void
      {
         var _loc1_:Number = MathE.GetAngle(x,y,this._X_dest * screen.grid_size + screen.grid_size / 2,this._Y_dest * screen.grid_size + screen.grid_size / 2);
         this.rotation = _loc1_ + Math.PI * 2 / 3;
      }
      
      public function Init() : void
      {
         KillMe = false;
         alpha = 1;
      }
      
      override public function Destroy() : void
      {
         if(parent != null)
         {
            parent.removeChild(this,false);
         }
      }
      
      public function DestroyReal() : void
      {
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
         if(this._img != null)
         {
            this._img.parent.removeChild(this._img,true);
            this._img = null;
         }
         super.Destroy();
      }
      
      override public function Update(param1:Number) : void
      {
         if(KillMe)
         {
            return;
         }
         if(X == this._X_dest && Y == this._Y_dest)
         {
            KillMe = true;
            if(this._custom_damage == 0)
            {
               dispatchEventWith(Events.CREATURE_ATTACK,true,new CreatureAttackPoint(X,Y,this._type._damage,this._type._damageType));
            }
            else
            {
               dispatchEventWith(Events.CREATURE_ATTACK,true,new CreatureAttackPoint(X,Y,this._custom_damage,this._custom_damage_type));
            }
         }
         var _loc2_:Number = MathE.GetAngle(x,y,this._X_dest * screen.grid_size + screen.grid_size / 2,this._Y_dest * screen.grid_size + screen.grid_size / 2);
         this.x += Math.cos(_loc2_) * this._type._speed;
         this.y += Math.sin(_loc2_) * this._type._speed;
         X = Math.floor(this.x / screen.grid_size);
         Y = Math.floor(this.y / screen.grid_size);
         DepthInvalidate = true;
      }
   }
}

