package world.Managers
{
   import flash.geom.Point;
   import flash.utils.getTimer;
   import objects.GameObject;
   import objects.blocks.BlockBuildContour;
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   import starling.core.Starling;
   import starling.events.Event;
   import starling.textures.Texture;
   import system.Events.*;
   import visual.Effects.*;
   import world.Map;
   import world.WorldSettings;
   
   public class EffectsManager extends IVisualManager
   {
      
      public var EffectHitList:Vector.<HitEffect>;
      
      public var BuildContour:BlockBuildContour;
      
      public var BuildContourFade:Boolean = false;
      
      public var ItemCanBeBuild:Boolean = false;
      
      private var _beginTouchTime:int = 0;
      
      private var _touched:Boolean = false;
      
      private var BuildNotify1Done:Boolean = false;
      
      private var BuildNotify2Done:Boolean = false;
      
      private var touchedX:int = 0;
      
      private var touchedY:int = 0;
      
      public function EffectsManager()
      {
         super();
         this.EffectHitList = new Vector.<HitEffect>();
         VisualObjectsList = new Vector.<GameObject>();
         this.BuildContour = new BlockBuildContour();
         VisualObjectsList.push(this.BuildContour);
         Starling.current.stage.addEventListener(Events.BLOCK_CLICK,this.OnBlockClick);
         Starling.current.stage.addEventListener(Events.BLOCK_BEGIN_CLICK,this.OnBlockBeginClick);
         Starling.current.stage.addEventListener(Events.TELEPORT_EFFECT,this.OnTeleport);
      }
      
      private function OnTeleport(param1:Event, param2:Point) : *
      {
         if(param2.y < 0 || param2.y >= Map._Map.y_size)
         {
            return;
         }
         if(param2.x < 0 || param2.x >= Map._Map.x_size)
         {
            return;
         }
         var _loc3_:TeleportEffect = TeleportEffect.GetTeleportEffect(param2.x,param2.y);
         VisualObjectsList.push(_loc3_);
      }
      
      private function OnBlockBeginClick(param1:Event, param2:BlockClickInfo) : *
      {
         if(param2.DISTANCE >= WorldSettings.build_distance_max)
         {
            return;
         }
         if(this.ItemCanBeBuild == false)
         {
            return;
         }
         if(param2.WALKABLE == false)
         {
            return;
         }
         this.BuildContourFade = false;
         this.BuildContour.SetPosition(param2.BLOCK_X_POS,param2.BLOCK_Y_POS);
         this.touchedX = param2.BLOCK_X_POS;
         this.touchedY = param2.BLOCK_Y_POS;
         this._beginTouchTime = param2.TIME_HOLD;
         this._touched = true;
      }
      
      private function OnBlockClick(param1:Event, param2:BlockClickInfo) : *
      {
         this._touched = false;
         this.BuildNotify1Done = false;
         this.BuildNotify2Done = false;
         this.BuildContour.SetSemiTransperent();
         this.BuildContourFade = true;
         this.BuildContour.SetPosition(param2.BLOCK_X_POS,param2.BLOCK_Y_POS);
      }
      
      public function Unload() : void
      {
         var _loc1_:HitEffect = null;
         var _loc2_:GameObject = null;
         Starling.current.stage.removeEventListener(Events.BLOCK_CLICK,this.OnBlockClick);
         Starling.current.stage.removeEventListener(Events.BLOCK_BEGIN_CLICK,this.OnBlockBeginClick);
         Starling.current.stage.removeEventListener(Events.TELEPORT_EFFECT,this.OnTeleport);
         for each(_loc1_ in this.EffectHitList)
         {
            _loc1_.Destroy();
            _loc1_ = null;
         }
         this.EffectHitList = null;
         for each(_loc2_ in VisualObjectsList)
         {
            _loc2_.Destroy();
            _loc2_ = null;
         }
         VisualObjectsList = null;
         this.BuildContour = null;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc3_:HitEffect = null;
         var _loc4_:int = 0;
         var _loc5_:GameObject = null;
         var _loc6_:Number = NaN;
         var _loc7_:DamageText = null;
         if(VisualObjectsList == null || this.EffectHitList == null)
         {
            return;
         }
         var _loc2_:int = 0;
         for each(_loc3_ in this.EffectHitList)
         {
            if(_loc3_.kill_me)
            {
               this.EffectHitList = this.EffectHitList.slice(_loc2_,_loc2_);
               _loc3_ = null;
            }
            else
            {
               _loc3_.Update(param1);
               _loc2_++;
            }
         }
         _loc4_ = 0;
         for each(_loc5_ in VisualObjectsList)
         {
            if(_loc5_.KillMe == true && _loc5_._rendered == false)
            {
               VisualObjectsList.splice(_loc4_,1);
               _loc5_.Destroy();
               _loc5_ = null;
               break;
            }
            if(!(_loc5_.KillMe == true || _loc5_._rendered == false))
            {
               _loc5_.Update(param1);
               _loc4_++;
            }
         }
         if(this._touched)
         {
            _loc6_ = getTimer();
            if(_loc6_ - this._beginTouchTime > 400 && this.BuildNotify2Done == false)
            {
               this.BuildContour.SetFull();
               _loc7_ = new DamageText("release",this.touchedX,this.touchedY,4294967295);
               VisualObjectsList.push(_loc7_);
               this.BuildNotify2Done = true;
            }
            else if(_loc6_ - this._beginTouchTime > 200 && this.BuildNotify1Done == false)
            {
               this.BuildContour.SetSemiTransperent();
               this.BuildNotify1Done = true;
            }
         }
         if(this.BuildContourFade && BlockBuildContour.image != null && BlockBuildContour.image.alpha > 0)
         {
            BlockBuildContour.image.alpha -= 0.02;
         }
      }
      
      public function AddHitEffect(param1:String, param2:GameObject, param3:uint = 16724787) : void
      {
         var _loc4_:int = int(this.EffectHitList.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(this.EffectHitList[_loc5_].game_object != null)
            {
               if(this.EffectHitList[_loc5_].game_object._id_object == param2._id_object)
               {
                  return;
               }
            }
            _loc5_++;
         }
         this.EffectHitList.push(new HitEffect(param1,param2,param3));
      }
      
      public function AddDamageEffect(param1:String, param2:int, param3:int, param4:uint = 4294901760, param5:Boolean = true) : void
      {
         var _loc7_:BlockBreakEffect = null;
         var _loc6_:DamageText = new DamageText(param1,param2,param3,param4);
         VisualObjectsList.push(_loc6_);
         if(Settings._Particals == 1 && param5)
         {
            _loc7_ = new BlockBreakEffect(param2,param3,ResourceTypes.res_BloodEffect._texture,6,Map._Map._MapDiscover[int(param2)][int(param3)],1);
            VisualObjectsList.push(_loc7_);
         }
      }
      
      public function AddResourcePickEffect(param1:String, param2:Texture, param3:int, param4:int, param5:uint = 4294967295, param6:Number = 0, param7:Boolean = false) : void
      {
         var _loc8_:ResourcePickup = new ResourcePickup(param1,param2,param3,param4,param5,param6,param7);
         VisualObjectsList.push(_loc8_);
      }
      
      public function AddBreakEffect(param1:int, param2:int, param3:int, param4:int = 6) : void
      {
         var _loc5_:ResourceType = ResourceTypes.GetResourceType(param3);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc6_:BlockBreakEffect = new BlockBreakEffect(param1,param2,_loc5_._texture,param4,Map._Map._MapDiscover[int(param1)][int(param2)]);
         VisualObjectsList.push(_loc6_);
      }
   }
}

