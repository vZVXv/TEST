package world.Managers
{
   import visual.Effects.RainDrop;
   
   public class WeatherManager extends IVisualManager
   {
      
      public static var _rainEnable:Boolean = false;
      
      public var EffectRainDrops:Vector.<RainDrop>;
      
      private var _rainChance:Number = 0.07;
      
      private const _rainMaxParticals:int = 45;
      
      private var _rainParticals:int = 0;
      
      public var _isUnderground:Boolean = false;
      
      internal var interation_count:int = 0;
      
      internal var rnd:Number = 0;
      
      public function WeatherManager()
      {
         super();
         this.EffectRainDrops = new Vector.<RainDrop>();
      }
      
      public static function StopRain() : void
      {
         _rainEnable = false;
         Game.SoundManager.stop_RAIN();
      }
      
      public static function StartRain() : void
      {
         if(Settings._weather == 1)
         {
            _rainEnable = true;
            Game.SoundManager.play_RAIN();
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:RainDrop = null;
         for each(_loc1_ in this.EffectRainDrops)
         {
            _loc1_ = this.EffectRainDrops.pop();
            _loc1_.Destroy();
            _loc1_ = null;
         }
         this.EffectRainDrops = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function Tint(param1:uint) : void
      {
         var _loc3_:RainDrop = null;
         ++this.interation_count;
         if(this.EffectRainDrops != null)
         {
            for each(_loc3_ in this.EffectRainDrops)
            {
               _loc3_.Tint(param1);
            }
         }
         var _loc2_:Number = Math.random();
         if(this.interation_count % 2 == 0)
         {
            if(_rainEnable)
            {
               if(_loc2_ > this._rainChance)
               {
                  StopRain();
               }
            }
            else if(_loc2_ <= this._rainChance && this._isUnderground == false)
            {
               StartRain();
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:RainDrop = null;
         this.rnd = Math.random();
         if(this.EffectRainDrops != null)
         {
            for each(_loc2_ in this.EffectRainDrops)
            {
               _loc2_.Update(param1);
            }
         }
         if(_rainEnable && this._rainParticals < this._rainMaxParticals && this.rnd > 0.7 && this.EffectRainDrops != null)
         {
            this.AddDrop();
         }
         if(_rainEnable == false && this._rainParticals > 0 && this.rnd > 0.7 && this.EffectRainDrops != null)
         {
            this.RemoveDrop();
         }
      }
      
      public function ForceStartRain() : void
      {
         StartRain();
         while(_rainEnable && this._rainParticals < this._rainMaxParticals && this.EffectRainDrops != null)
         {
            this.AddDrop();
         }
      }
      
      public function ForceStopRain() : void
      {
         StopRain();
         while(_rainEnable == false && this._rainParticals > 0 && this.EffectRainDrops != null)
         {
            this.RemoveDrop();
         }
      }
      
      private function AddDrop() : void
      {
         var _loc1_:RainDrop = new RainDrop();
         addChild(_loc1_);
         this.EffectRainDrops.push(_loc1_);
         ++this._rainParticals;
      }
      
      private function RemoveDrop() : void
      {
         var _loc1_:RainDrop = this.EffectRainDrops.pop();
         _loc1_.Destroy();
         _loc1_ = null;
         --this._rainParticals;
      }
   }
}

