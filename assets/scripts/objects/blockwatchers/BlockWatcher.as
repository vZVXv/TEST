package objects.blockwatchers
{
   import starling.core.Starling;
   import system.Events.Events;
   import system.Events.TileUpdateRequest;
   import world.Managers.WatchersManager;
   import world.Managers.WeatherManager;
   import world.Map;
   
   public class BlockWatcher
   {
      
      private static var _light_required:uint = 300;
      
      public static var _water_max_level:Number = 350;
      
      public var _durationEnd:int = 0;
      
      public var _durationNow:Number = 0;
      
      public var _currentStage:int = 0;
      
      public var _stagesCount:int = 0;
      
      public var _type:BlockWatcherType;
      
      public var _X:int = 0;
      
      public var _Y:int = 0;
      
      public var _killMe:Boolean = false;
      
      public var _destroy_protection:Boolean = false;
      
      public var _light:uint = 0;
      
      public var _water:Number = 0;
      
      public function BlockWatcher(param1:int, param2:int, param3:BlockWatcherType, param4:int = 0)
      {
         super();
         this._type = param3;
         this._stagesCount = this._type._stages.length;
         this._durationNow = param4;
         this._currentStage = Math.floor(this._durationNow / (this._type._durationSec / this._stagesCount));
         this._X = param1;
         this._Y = param2;
      }
      
      public function Destroy() : void
      {
         if(this._destroy_protection == false)
         {
            this._killMe = true;
            this._destroy_protection = false;
         }
      }
      
      public function Update(param1:Number) : void
      {
         if(this._water <= 0 && WeatherManager._rainEnable == false)
         {
            return;
         }
         this._water -= param1;
         if(this._light < _light_required && WatchersManager._globalLight < _light_required)
         {
            return;
         }
         if(this._killMe)
         {
            return;
         }
         this._durationNow += param1;
         if(WeatherManager._rainEnable)
         {
            this._water += param1 * 1.5;
         }
         var _loc2_:* = int(Math.floor(this._durationNow / (this._type._durationSec / this._stagesCount)));
         _loc2_ = int(Math.min(_loc2_,this._stagesCount));
         if(_loc2_ == this._stagesCount)
         {
            _loc2_--;
         }
         if(this._currentStage != _loc2_)
         {
            this._currentStage = _loc2_;
            this.UpdateStage();
            if(this._currentStage >= this._stagesCount - 1)
            {
               this.Destroy();
            }
         }
      }
      
      public function UpdateStage() : void
      {
         if(Map._Map != null)
         {
            if(Map._Map.x_size > this._X && Map._Map.y_size > this._Y)
            {
               if(this._currentStage < this._stagesCount - 1)
               {
                  this._destroy_protection = true;
               }
               else
               {
                  this._destroy_protection = false;
               }
               Starling.current.stage.dispatchEventWith(Events.TILE_UPDATE_REQUEST,true,new TileUpdateRequest(this._X,this._Y,this._type._stages[int(this._currentStage)]));
            }
            else
            {
               this.Destroy();
            }
         }
         else
         {
            this.Destroy();
         }
      }
   }
}

