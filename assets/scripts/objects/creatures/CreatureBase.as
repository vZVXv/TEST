package objects.creatures
{
   import flash.geom.Point;
   import objects.GameObject;
   import objects.blocks.Block;
   import objects.blocks.BlockTypes;
   import objects.resources.ResourceType;
   import starling.core.Starling;
   import starling.display.Image;
   import starling.display.MovieClip;
   import starling.display.Sprite;
   import starling.textures.TextureSmoothing;
   import sys.Animation;
   import sys.MathE;
   import sys.PathFinder;
   import system.Events.Events;
   import system.Rndm;
   import visual.Effects.Emotion;
   import visual.Render;
   import visual.screen;
   import world.Managers.Creatures;
   import world.Managers.TimeManager;
   import world.Map;
   
   public class CreatureBase extends GameObject
   {
      
      public static var total_creature_count:int = 0;
      
      private static var headFPS_default:* = 1 / Settings.sprite_fps * 3;
      
      private static var headFPS_walk:* = 1 / Settings.sprite_fps * 1.5;
      
      public static var PointUP:Point = new Point(0,-1);
      
      public static var PointDOWN:Point = new Point(0,1);
      
      public static var PointLEFT:Point = new Point(-1,0);
      
      public static var PointRIGHT:Point = new Point(1,0);
      
      public var Id:int = total_creature_count;
      
      public var Manager:Creatures;
      
      public var X_dest_long_path:int = -1;
      
      public var Y_dest_long_path:int = -1;
      
      public var X_dest:int = 0;
      
      public var Y_dest:int = 0;
      
      public var X_dest_real:int = 0;
      
      public var Running:Boolean = false;
      
      public var Y_dest_real:int = 0;
      
      public var HP:int = 0;
      
      public var HP_max:int = this.HP;
      
      public var Attacking:Boolean = false;
      
      public var Idle:Boolean = false;
      
      public var _FolowPlayer:* = false;
      
      public var head:Image;
      
      public var hand:Animation;
      
      public var anim:Animation;
      
      public var anim_sh:Animation;
      
      public var _tool:Sprite;
      
      public var _tool_img:Image;
      
      public var water_line:MovieClip;
      
      public var Type:CreatureType;
      
      public var TargetCreature:CreatureBase;
      
      private var _forceUpdate:Boolean = false;
      
      private var idleTimeMin:Number = 0;
      
      private var idleTimeSpent:Number = 0;
      
      private var idleTimeNeed:Number = 0;
      
      public var MoveDirectionSelected:Point;
      
      public var emotion:Emotion;
      
      public var cratchChecked:Boolean = false;
      
      public var _prop_invisible:Number = 0;
      
      public var _prop_nightVision:Number = 0;
      
      public var _prop_overpower:int = 0;
      
      private var skip_idle_neutral:int = 0;
      
      public var _idleFindPath:Boolean = false;
      
      public var _idleFindPathTime:Number = 0;
      
      public var _idleFindPathTimeMax:Number = 2;
      
      public var hit_self:Boolean = false;
      
      private var _attackTime:Number = 0;
      
      private var _attackTimeMax:Number = 0.4;
      
      private var _idleAfterAttackTime:Number = 0.5;
      
      private var _idleAfterAttack:Boolean = false;
      
      private var _base_tool_ratation:Number = 0;
      
      private var headTimer:Number = 0;
      
      private var headFPS:Number = headFPS_default;
      
      private var headState:int = 1;
      
      public var killed:Boolean = false;
      
      public var _regen_timer:Number = 0;
      
      public var _slow_timer:Number = 0;
      
      private var destFloorType:uint = 0;
      
      private var stepSoundTimer:Number = 0;
      
      private var angle:Number = 0;
      
      private var angle_last:Number = 0;
      
      protected var speed_slowing:Number = 1;
      
      public var Directions:Vector.<Point> = new Vector.<Point>();
      
      public function CreatureBase(param1:CreatureType)
      {
         var _loc2_:int = 0;
         LightRadius = 3;
         var _loc4_:int = int(total_creature_count + 1);
         total_creature_count = _loc4_;
         this.HP = param1.Health;
         this.Directions.push(PointUP);
         this.Directions.push(PointDOWN);
         this.Directions.push(PointLEFT);
         this.Directions.push(PointRIGHT);
         Light = param1.light;
         touchable = false;
         ShiftY = -8;
         super(0,0);
         this.ShiftX = this._XSize * Settings.tile_size / 2;
         this.pivotY = 0;
         this.pivotX = this.ShiftX;
         this.Type = param1;
         if(this.Type.behavior == CreatureBehavior._Monster && this.Type._nightCreature == true)
         {
            this._forceUpdate = true;
         }
         this.hand = new Animation(this.Type.texture_atlas);
         this.hand.addAnimation("hand",param1.animFPS);
         this.hand.touchable = false;
         this.hand.y = param1.sprite_shift_y;
         addChild(this.hand);
         this.hand.play("hand");
         this._tool = new Sprite();
         addChild(this._tool);
         this.SetToolDefaultPos();
         this.anim = new Animation(this.Type.texture_atlas);
         this.anim.addAnimation("walk_",param1.animFPS);
         this.anim.touchable = false;
         this.anim.y = param1.sprite_shift_y;
         addChild(this.anim);
         this.anim.play("walk_");
         if(this.Type.flying == false && this.Type.ground_water_type != CreatureType._type_only_water)
         {
            this.anim.stop(1);
         }
         this.head = new Image(this.Type.heads_textures[0]);
         this.head.textureSmoothing = TextureSmoothing.NONE;
         this.head.y = param1.sprite_shift_y + 1;
         addChild(this.head);
         if(this.Type.ground_water_type == CreatureType._type_ground_water && this.Type.flying == false)
         {
            this.water_line = new MovieClip(this.Type.texture_atlas.getTextures("water_"),Settings.sprite_fps);
            Starling.juggler.add(this.water_line);
            this.water_line.play();
            this.water_line.alpha = 0;
            this.water_line.textureSmoothing = TextureSmoothing.NONE;
            addChild(this.water_line);
         }
         if(this.Type.flying)
         {
            this.anim_sh = new Animation(ResourceType.atlas);
            this.anim_sh.addAnimation("item_shadow_",Settings.sprite_fps);
            addChild(this.anim_sh);
            this.anim_sh.play("item_shadow_");
            this.anim_sh.x = Settings.tile_size / 2 - this.anim_sh.width / 2;
            this.anim_sh.y = Settings.tile_size / 2 - this.anim_sh.height / 2 + this.anim_sh.height / 3;
            this.anim_sh.stop(0);
            _loc2_ = Rndm.integer(0,180);
            this.angle = _loc2_ * Math.PI / 180;
            this.anim.y -= _loc2_ / 30;
         }
         ++param1._population;
      }
      
      public function ChangeHead(param1:int) : void
      {
         if(this.killed || KillMe)
         {
            return;
         }
         if(this.head != null)
         {
            this.removeChild(this.head,true);
            this.head = null;
         }
         this.head = new Image(this.Type.heads_textures[param1]);
         this.head.textureSmoothing = TextureSmoothing.NONE;
         this.head.y = this.Type.sprite_shift_y + 1;
         addChild(this.head);
      }
      
      override public function SetPosition(param1:int, param2:int) : void
      {
         if(this.killed || KillMe)
         {
            return;
         }
         this.X_dest_long_path = -1;
         this.Y_dest_long_path = -1;
         super.SetPosition(param1,param2);
         this.X_dest = param1;
         this.Y_dest = param2;
      }
      
      private function SetToolXY(param1:int, param2:int) : void
      {
         if(this.killed || KillMe)
         {
            return;
         }
         this._tool.x = param1;
         this._tool.y = param2;
      }
      
      private function DestroyToolImg() : void
      {
         if(this._tool_img != null)
         {
            this._tool.removeChild(this._tool_img,true);
            this._tool_img = null;
         }
      }
      
      public function SetTool(param1:ResourceType) : *
      {
         if(this.killed || KillMe)
         {
            return;
         }
         this.DestroyToolImg();
         if(param1 == null)
         {
            return;
         }
         this._tool_img = new Image(param1._texture);
         this._tool_img.textureSmoothing = TextureSmoothing.NONE;
         this._tool_img.x = -this._tool_img.width - 1;
         this._tool_img.y = -this._tool_img.height - 1;
         this._tool.addChild(this._tool_img);
         this._tool.visible = true;
         this.SetToolDefaultPos();
      }
      
      override public function SetTint(param1:uint) : void
      {
         if(this.killed || KillMe)
         {
            return;
         }
         this.anim.SetTint(param1);
         this.head.color = param1;
         this.hand.SetTint(param1);
         if(this.anim_sh != null)
         {
            this.anim_sh.SetTint(param1);
         }
         if(this.water_line != null)
         {
            this.water_line.color = param1;
         }
         if(this._tool_img != null)
         {
            this._tool_img.color = param1;
         }
      }
      
      public function FollowPlayer() : void
      {
         if(this.killed || KillMe)
         {
            return;
         }
         if(this.emotion != null)
         {
            return;
         }
         this._FolowPlayer = !this._FolowPlayer;
         if(this._FolowPlayer == true)
         {
            this.emotion = new Emotion(Emotion._emotion_love);
         }
         else
         {
            this.emotion = new Emotion(Emotion._emotion_sad);
         }
         this.emotion.x = (this.width - this.emotion.width) / 2;
         addChild(this.emotion);
      }
      
      override public function Destroy() : void
      {
         this.TargetCreature = null;
         this.DestroyToolImg();
         removeChild(this._tool,true);
         this._tool = null;
         if(this.hand != null)
         {
            this.hand.stop(1);
            removeChild(this.hand,true);
            this.hand.Destroy();
            this.hand = null;
         }
         if(this.head != null)
         {
            removeChild(this.head,true);
            this.head = null;
         }
         if(this.emotion != null)
         {
            this.emotion.Destroy();
         }
         Visible = false;
         if(this.anim != null)
         {
            this.anim.stop(1);
            removeChild(this.anim,true);
            this.anim.Destroy();
            this.anim = null;
         }
         if(this.Type.ground_water_type == CreatureType._type_ground_water && this.Type.flying == false)
         {
            removeChild(this.water_line,true);
            this.water_line = null;
         }
         if(this.Type.flying)
         {
            removeChild(this.anim_sh,true);
            this.anim_sh = null;
         }
         removeFromParent(true);
         KillMe = true;
         --this.Type._population;
         super.Destroy();
      }
      
      public function Push() : void
      {
         if(this.Type.behavior == CreatureBehavior._Neutral || this.Type.behavior == CreatureBehavior._Defender || this.Type.behavior == CreatureBehavior._Pet)
         {
            this.skip_idle_neutral = 1;
            this.idleTimeSpent = this.idleTimeNeed;
         }
      }
      
      public function Hit(param1:int, param2:CreatureBase) : void
      {
         if(param2 != null && param2.HP > 0)
         {
            param2._prop_invisible = 0;
         }
         if(this.TargetCreature == null || this.TargetCreature.HP <= 0)
         {
            this.TargetCreature = param2;
         }
         this.HP -= param1;
         if(this.HP <= 0)
         {
            if(this.Type.sound_die_ != "")
            {
               Game.SoundManager.playSoundID(this.Type.sound_die_,this.Type.sound_vloume);
            }
         }
         dispatchEventWith(Events.CREATURE_HITTED,true,this);
         if(this.Type.behavior == CreatureBehavior._Neutral)
         {
            this.skip_idle_neutral = 10;
            this.idleTimeSpent = this.idleTimeNeed;
         }
         if(this.Type.sound_damaged_ != "")
         {
            Game.SoundManager.playSoundID(this.Type.sound_damaged_,this.Type.sound_vloume);
         }
      }
      
      public function UpdateNeutral(param1:Number) : void
      {
         if(this.Idle == false)
         {
            this.Idle = true;
            this.idleTimeNeed = Rndm.float(this.idleTimeMin,this.Type.idleTimeMax);
            this.idleTimeSpent = 0;
            if(this.skip_idle_neutral)
            {
               --this.skip_idle_neutral;
               this.idleTimeSpent = this.idleTimeNeed;
            }
         }
         this.idleTimeSpent += param1;
         if(this.idleTimeSpent > this.idleTimeNeed)
         {
            if(this.Type.typeId == CreatureTypes.Aborigine.typeId)
            {
            }
            this.TargetCreature = null;
            this.Idle = false;
            this.Running = true;
            this.FindNextPointToMove();
         }
      }
      
      public function SetTrueDirection(param1:Point) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.Directions.length)
         {
            if(param1.x == this.Directions[_loc2_].x && param1.y == this.Directions[_loc2_].y)
            {
               this.MoveDirectionSelected = this.Directions[_loc2_];
               break;
            }
            _loc2_++;
         }
      }
      
      private function UpdatePet(param1:Number) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Point = null;
         if(this._idleFindPathTime > this._idleFindPathTimeMax)
         {
            this._idleFindPathTime = 0;
            this._idleFindPath = false;
         }
         if(this._idleFindPath)
         {
            this._idleFindPathTime += param1;
            return;
         }
         var _loc2_:* = PathFinder.getStupidPath(X,Y,this.X_dest_long_path,this.Y_dest_long_path,this);
         if(_loc2_ == null || _loc2_.length == 0)
         {
            this._idleFindPath = true;
            return;
         }
         if(_loc2_.length > 1)
         {
            _loc3_ = _loc2_[1];
            if(_loc3_.x != X || _loc3_.y != Y)
            {
               _loc4_ = new Point(_loc3_.x - X,_loc3_.y - Y);
               this.SetTrueDirection(_loc4_);
               if(this.CheckCanFitSpace(_loc3_.x,_loc3_.y,this.Type.ground_water_type) && this.Manager.CheckCellFree(_loc3_.x,_loc3_.y))
               {
                  this.X_dest = _loc3_.x;
                  this.Y_dest = _loc3_.y;
                  this.X_dest_real = this.X_dest * screen.grid_size + ShiftX;
                  this.Y_dest_real = this.Y_dest * screen.grid_size + ShiftY;
                  this.Idle = false;
                  this.Running = true;
                  if(Rndm.integer(0,10) < 2)
                  {
                     this._idleFindPath = true;
                  }
               }
               else
               {
                  if(Rndm.integer(0,10) < 5)
                  {
                     this._FolowPlayer = false;
                     this.Update(param1);
                     this._FolowPlayer = true;
                  }
                  this._idleFindPath = true;
               }
            }
         }
         else if(_loc2_.length == 1)
         {
         }
         this.hit_self = false;
      }
      
      public function UpdateHunter(param1:Number) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Point = null;
         if(X == this.X_dest_long_path && Y == this.Y_dest_long_path)
         {
            this.UpdateNeutral(param1);
         }
         if(TimeManager.time_hour < 21 && TimeManager.time_hour > 6 && this.Type._nightCreature == true)
         {
            this.Hit(10,null);
         }
         if(this._idleFindPathTime > this._idleFindPathTimeMax)
         {
            this._idleFindPathTime = 0;
            this._idleFindPath = false;
         }
         if(this._idleFindPath)
         {
            this._idleFindPathTime += param1;
            return;
         }
         var _loc2_:* = PathFinder.getStupidPath(X,Y,this.X_dest_long_path,this.Y_dest_long_path,this);
         if(_loc2_ == null || _loc2_.length == 0)
         {
            this.CheckBoomer();
            this._idleFindPath = true;
            return;
         }
         if(_loc2_.length > 1)
         {
            _loc3_ = _loc2_[1];
            if(_loc3_.x != X || _loc3_.y != Y)
            {
               _loc4_ = new Point(_loc3_.x - X,_loc3_.y - Y);
               this.SetTrueDirection(_loc4_);
               if(this.CheckCanFitSpace(_loc3_.x,_loc3_.y,this.Type.ground_water_type) && this.Manager.CheckCellFree(_loc3_.x,_loc3_.y))
               {
                  this.X_dest = _loc3_.x;
                  this.Y_dest = _loc3_.y;
                  this.X_dest_real = this.X_dest * screen.grid_size + ShiftX;
                  this.Y_dest_real = this.Y_dest * screen.grid_size + ShiftY;
                  this.Idle = false;
                  this.Running = true;
               }
               else
               {
                  this.Attacking = true;
                  this.SelectSprites();
                  this.X_dest_long_path = X;
                  this.Y_dest_long_path = Y;
                  dispatchEventWith(Events.CREATURE_ATTACK,true,new CreatureAttackPoint(_loc3_.x,_loc3_.y,this.Type.damage,this.Type._damageType));
               }
            }
            else
            {
               this.CheckBoomer();
            }
         }
         else if(_loc2_.length == 1)
         {
            this.CheckBoomer();
         }
         this.hit_self = false;
      }
      
      private function CheckBoomer() : void
      {
         if(this.Type._boombCreature && Visible)
         {
            Game.SoundManager.play_boom();
            dispatchEventWith(Events.BOOM,true,new Point(X,Y));
         }
      }
      
      private function UpdateManualControled() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:* = undefined;
         var _loc3_:Point = null;
         if(this.X_dest_long_path == -1 || this.Y_dest_long_path == -1)
         {
            return;
         }
         if(this.X_dest_long_path != X || this.Y_dest_long_path != Y || this.hit_self)
         {
            _loc1_ = PathFinder.getBestPath(X,Y,this.X_dest_long_path,this.Y_dest_long_path,this);
            if(_loc1_ == null)
            {
               this.X_dest_long_path = -1;
               this.Y_dest_long_path = -1;
            }
            else if(_loc1_.length > 1)
            {
               _loc2_ = _loc1_[1];
               _loc3_ = new Point(_loc2_.x - X,_loc2_.y - Y);
               this.SetTrueDirection(_loc3_);
               if(this.CheckCanFitSpace(_loc2_.x,_loc2_.y,this.Type.ground_water_type) && this.Manager.CheckCellFree(_loc2_.x,_loc2_.y))
               {
                  this.X_dest = _loc2_.x;
                  this.Y_dest = _loc2_.y;
                  this.X_dest_real = this.X_dest * screen.grid_size + ShiftX;
                  this.Y_dest_real = this.Y_dest * screen.grid_size + ShiftY;
                  this.Idle = false;
                  this.Running = true;
               }
               else
               {
                  this.Attacking = true;
                  this.SelectSprites();
                  this.X_dest_long_path = X;
                  this.Y_dest_long_path = Y;
                  dispatchEventWith(Events.HERO_HIT,true,_loc2_);
               }
            }
            else if(_loc1_.length == 1)
            {
               this.Attacking = true;
               this.SelectSprites();
               dispatchEventWith(Events.HERO_HIT,true,_loc1_[0]);
            }
            this.hit_self = false;
         }
      }
      
      private function CorrectRotation(param1:Number) : Number
      {
         var _loc2_:Number = param1 * 180 / Math.PI;
         while(_loc2_ < 0)
         {
            _loc2_ += 360;
         }
         return _loc2_;
      }
      
      public function Attack(param1:Number) : void
      {
         if(this._attackTime == 0 && this.Type.sound_attack_ != "")
         {
            Game.SoundManager.playSoundID(this.Type.sound_attack_,this.Type.sound_vloume);
         }
         this._attackTime += param1;
         if(this._attackTime < this._attackTimeMax / 4)
         {
            this.hand.y -= param1 * 30;
         }
         else if(this._attackTime < this._attackTimeMax / 2)
         {
            this.hand.x -= param1 * 40;
            this.hand.y += param1 * 5;
         }
         else
         {
            this.hand.x += param1 * 20;
            this.hand.y += param1 * 10;
         }
         if(this._tool != null)
         {
            if(this._attackTime < this._attackTimeMax / 4)
            {
               this._tool.y -= param1 * 30 + this.Type.sprite_shift_y;
            }
            else if(this._attackTime < this._attackTimeMax / 2)
            {
               this._tool.x -= param1 * 40;
               this._tool.y += param1 * 5 + this.Type.sprite_shift_y;
            }
            else
            {
               this._tool.x += param1 * 20;
               this._tool.y += param1 * 10 + this.Type.sprite_shift_y;
            }
         }
         if(this._attackTime > this._attackTimeMax && this._idleAfterAttack == false)
         {
            this.Attacking = false;
            this.SelectSprites();
            this.Attacking = true;
            this._idleAfterAttack = true;
            this.SetHandPosition();
            this.SetToolDefaultPos();
         }
         if(this._attackTime > this._idleAfterAttackTime)
         {
            this._attackTime = 0;
            this.Attacking = false;
            this.X_dest_long_path = X;
            this.Y_dest_long_path = Y;
            this._idleAfterAttack = false;
            this.SetHandPosition();
            this.SetToolDefaultPos();
         }
      }
      
      public function SetHandPosition() : void
      {
         this.hand.x = 0;
         this.hand.y = this.Type.sprite_shift_y;
      }
      
      public function HeadShake(param1:Number) : void
      {
         this.headTimer += param1 / (Render._gameSpeed * 2);
         if(this.headTimer > this.headFPS)
         {
            if(this.headState == 1)
            {
               this.headState = 2;
            }
            else if(this.headState == 2)
            {
               this.headState = 1;
            }
            this.head.y = this.headState + this.Type.sprite_shift_y;
            this.headTimer = 0;
         }
      }
      
      override public function Update(param1:Number) : void
      {
         if(Visible == false && this._forceUpdate == false)
         {
            return;
         }
         if(this.emotion != null)
         {
            if(this.emotion.Update(param1))
            {
               this.emotion = null;
            }
         }
         if(this.HP <= 0)
         {
            this.killed = true;
         }
         if(this.killed && alpha > 0)
         {
            alpha -= param1;
            return;
         }
         if(this.killed && alpha == 0)
         {
            KillMe = true;
            return;
         }
         if(this.Type._regeneration)
         {
            if(Map._Map.block_numer[int(this.X_dest)][int(this.Y_dest)] == this.Type.prefered_block_number && this.HP < this.HP_max)
            {
               this._regen_timer += param1;
               if(this._regen_timer > 2)
               {
                  this._regen_timer = 0;
                  dispatchEventWith(Events.HEAL_ME,true,this);
               }
            }
         }
         this.HeadShake(param1);
         if(this.Type.flying)
         {
            this.Livitation(0.02);
         }
         if(this.Attacking)
         {
            this.Attack(param1);
         }
         else if(this.Running == false)
         {
            if(this.Type.behavior == CreatureBehavior._Neutral && this._FolowPlayer == false || this.Type.behavior == CreatureBehavior._Defender && this.TargetCreature == null)
            {
               this.UpdateNeutral(param1);
            }
            else if(this.Type.behavior == CreatureBehavior._Monster || this.Type.behavior == CreatureBehavior._Defender && this.TargetCreature != null && this.TargetCreature.HP > 0)
            {
               this.UpdateHunter(param1);
            }
            else if(this.Type.behavior == CreatureBehavior._Pet || this.Type.behavior == CreatureBehavior._Neutral && this._FolowPlayer == true)
            {
               this.UpdatePet(param1);
            }
            else if(this.Type.behavior == CreatureBehavior._Manual)
            {
               this.UpdateManualControled();
            }
            if(this.Running)
            {
               this.SelectSprites();
               if(Visible && this.MoveDirectionSelected == PointDOWN)
               {
                  X = this.X_dest;
                  Y = this.Y_dest;
                  DepthInvalidate = true;
               }
               this.destFloorType = Map._Map.floor_Type[int(this.X_dest)][int(this.Y_dest)];
               if(Light)
               {
                  dispatchEventWith(Events.LIGHT_UPDATE_REQUEST,true);
               }
            }
         }
         else
         {
            this.RunSound(param1);
            this.Run(param1);
            if(this.X_dest_real == x && this.Y_dest_real == y)
            {
               this.Running = false;
               this.SelectSprites();
               X = this.X_dest;
               Y = this.Y_dest;
               if(this.Type.behavior == CreatureBehavior._Manual)
               {
                  dispatchEventWith(Events.HERO_MOVED,true,new Point(X,Y));
               }
               if(Visible && this.MoveDirectionSelected == PointUP)
               {
                  DepthInvalidate = true;
               }
            }
         }
      }
      
      private function RunSound(param1:Number) : void
      {
         this.stepSoundTimer += param1;
         if(this.stepSoundTimer > 0.3)
         {
            if(this.Type.behavior == CreatureBehavior._Manual)
            {
               switch(this.destFloorType)
               {
                  case Block._type_water:
                     Game.SoundManager.play_step_water();
                     break;
                  case Block._type_stone:
                     Game.SoundManager.play_step_stone();
                     break;
                  case Block._type_grass:
                     Game.SoundManager.play_step_grass();
                     break;
                  case Block._type_sand:
                     Game.SoundManager.play_step_sand();
                     break;
                  case Block._type_wood:
                     Game.SoundManager.play_step_wood();
                     break;
                  case Block._type_snow:
                     Game.SoundManager.play_step_snow();
               }
               this.stepSoundTimer = 0;
               this.headState = 1;
            }
            else if(this.stepSoundTimer > 3 && Visible == true)
            {
               if(this.Type.sound_move_ != "")
               {
                  Game.SoundManager.playSoundID(this.Type.sound_move_,this.Type.sound_vloume);
               }
               else if(this.Type.ground_water_type == CreatureType._type_only_ground)
               {
                  Game.SoundManager.play_footStep();
               }
               this.stepSoundTimer = 0;
            }
         }
      }
      
      private function Livitation(param1:Number) : void
      {
         this.angle_last = this.angle;
         this.angle += 5 * Math.PI / 180;
         if(this.angle > 2 * Math.PI)
         {
            this.angle -= 2 * Math.PI;
         }
         this.y -= Math.sin(this.angle) * param1 * 10;
         this.anim_sh.y -= Math.sin(this.angle) * param1 * 10 * -1;
         if(this.angle_last < Math.PI / 2 && this.angle > Math.PI / 2)
         {
            this.anim_sh.stop(1);
         }
         if(this.angle_last < Math.PI && this.angle > Math.PI)
         {
            this.anim_sh.stop(0);
         }
         if(this.angle_last < Math.PI * 1.5 && this.angle > Math.PI * 1.5)
         {
            this.anim_sh.stop(1);
         }
         if(this.angle_last > Math.PI * 1.5 && this.angle < Math.PI / 2)
         {
            this.anim_sh.stop(2);
         }
      }
      
      public function CheckCanFitSpace(param1:int, param2:int, param3:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         while(_loc4_ < _XSize)
         {
            while(_loc5_ < _YSize)
            {
               if(this.Manager.CheckWalkable(param1 + _loc4_,param2 + _loc5_,param3) == false)
               {
                  return false;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return true;
      }
      
      public function FindNextPointToMove() : void
      {
         var _loc3_:Point = null;
         this.Directions.sort(this.randomSort);
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(_loc3_ in this.Directions)
         {
            _loc1_ = X + _loc3_.x;
            _loc2_ = Y + _loc3_.y;
            this.MoveDirectionSelected = _loc3_;
            if(this.CheckCanFitSpace(_loc1_,_loc2_,this.Type.ground_water_type) && this.Manager.CheckCellFree(_loc1_,_loc2_))
            {
               this.X_dest = _loc1_;
               this.Y_dest = _loc2_;
               this.X_dest_real = this.X_dest * screen.grid_size + ShiftX;
               this.Y_dest_real = this.Y_dest * screen.grid_size + ShiftY;
               return;
            }
         }
         this.Running = false;
      }
      
      private function FindNextPointToHero() : void
      {
         this.X_dest_real = this.X_dest * screen.grid_size + ShiftX;
         this.Y_dest_real = this.Y_dest * screen.grid_size + ShiftY;
      }
      
      private function Run(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc2_:Number = this.X_dest_real - x;
         var _loc3_:Number = this.Y_dest_real - y;
         if(this.Type.ground_water_type == CreatureType._type_ground_water)
         {
            this.CheckWaterLineShow(Math.max(Math.abs(_loc2_),Math.abs(_loc3_)),param1);
         }
         if(_loc2_ != 0)
         {
            _loc4_ = this.Type.Speed * MathE.GetSign(_loc2_) * this.speed_slowing * param1 * 60;
            if(Math.abs(_loc2_) <= Math.abs(_loc4_))
            {
               x = this.X_dest_real;
            }
            else
            {
               x += _loc4_;
            }
         }
         if(_loc3_ != 0)
         {
            _loc5_ = this.Type.Speed * MathE.GetSign(_loc3_) * this.speed_slowing * param1 * 60;
            if(Math.abs(_loc3_) <= Math.abs(_loc5_))
            {
               y = this.Y_dest_real;
            }
            else
            {
               y += _loc5_;
            }
         }
      }
      
      private function CheckWaterLineShow(param1:int, param2:Number) : void
      {
         if(this.Type.flying == true)
         {
            return;
         }
         var _loc3_:Boolean = Map._Map.block_numer[int(this.X_dest)][int(this.Y_dest)] == BlockTypes.e_Water.block_numer || Map._Map.block_numer[int(this.X_dest)][int(this.Y_dest)] == BlockTypes.e_Water_shadow_up.block_numer;
         if(this._slow_timer > 0)
         {
            this.speed_slowing = 0.5;
            this._slow_timer -= param2;
         }
         if(_loc3_)
         {
            if(param1 < Settings.tile_size / 3)
            {
               if(this.water_line.alpha < 0.7)
               {
                  this.water_line.alpha += 0.1;
               }
               this.speed_slowing = 0.5;
            }
         }
         else
         {
            this.water_line.alpha -= 0.1;
            if(this._slow_timer <= 0)
            {
               this.speed_slowing = 1;
            }
         }
      }
      
      public function SelectSprites(param1:Boolean = false) : *
      {
         if(this.Running || this.Attacking || param1)
         {
            this.anim.play("walk_");
            this.anim.scaleX = 1;
            this.anim.x = 0;
            this.head.scaleX = 1;
            this.head.x = 0;
            this.hand.scaleX = 1;
            this.SetHandPosition();
            this.SetToolDefaultPos();
            this._tool.scaleX = 1;
            switch(this.MoveDirectionSelected)
            {
               case PointUP:
               case PointDOWN:
                  break;
               case PointLEFT:
                  this.scaleX = 1;
                  break;
               case PointRIGHT:
                  this.scaleX = -1;
            }
            this.headFPS = headFPS_walk;
         }
         else
         {
            if(this.Type.flying == true)
            {
               return;
            }
            if(this.Type.ground_water_type == CreatureType._type_only_water)
            {
               return;
            }
            this.anim.stop(1);
            this.headFPS = headFPS_default;
         }
      }
      
      private function SetToolDefaultPos() : void
      {
         this.SetToolXY(15,25);
      }
      
      public function randomSort(param1:Point, param2:Point) : Number
      {
         if(Math.random() < 0.5)
         {
            return -1;
         }
         return 1;
      }
   }
}

