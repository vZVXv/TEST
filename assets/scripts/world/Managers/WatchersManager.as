package world.Managers
{
   import objects.blockwatchers.BlockWatcher;
   import objects.blockwatchers.BlockWatcherType;
   import objects.blockwatchers.BlockWatchersSave;
   import starling.core.Starling;
   import starling.events.Event;
   import sys.Tools;
   import system.Events.DateTimeData;
   import system.Events.Events;
   import system.Rect;
   import world.Map;
   
   public class WatchersManager extends Manager
   {
      
      public static var _globalLight:uint = 0;
      
      public var _watchers:Vector.<BlockWatcher>;
      
      public function WatchersManager()
      {
         super();
         this._watchers = new Vector.<BlockWatcher>();
         Starling.current.stage.addEventListener(Events.RENDER_REDRAWED,this.RenderUpdate);
         Starling.current.stage.addEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
      }
      
      public function Unload() : void
      {
         Starling.current.stage.removeEventListener(Events.RENDER_REDRAWED,this.RenderUpdate);
         Starling.current.stage.removeEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
         var _loc1_:int = 0;
         var _loc2_:int = int(this._watchers.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            this._watchers[int(_loc1_)].Destroy();
            this._watchers[int(_loc1_)] = null;
            _loc1_++;
         }
         this._watchers = null;
      }
      
      private function OnDateTimeChanged(param1:Event, param2:DateTimeData) : *
      {
         _globalLight = Tools.CalcBrightness(param2._tintColor);
      }
      
      private function RenderUpdate(param1:Event, param2:Rect) : void
      {
         var _loc5_:BlockWatcher = null;
         var _loc3_:int = 0;
         var _loc4_:int = int(this._watchers.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = this._watchers[int(_loc3_)];
            if(_loc5_ != null)
            {
               _loc5_._light = Tools.CalcBrightness(Map._Map.fov_map[int(_loc5_._X)][int(_loc5_._Y)]);
            }
            _loc3_++;
         }
         _loc5_ = null;
      }
      
      public function Load(param1:BlockWatchersSave) : void
      {
         this._watchers = param1.GetWatchers();
      }
      
      public function Save() : BlockWatchersSave
      {
         var _loc1_:BlockWatchersSave = new BlockWatchersSave();
         _loc1_.InsertWatchers(this._watchers);
         return _loc1_;
      }
      
      public function AddWatcher(param1:int, param2:int, param3:BlockWatcherType) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:BlockWatcher = null;
         if(this._watchers != null)
         {
            _loc4_ = 0;
            _loc5_ = int(this._watchers.length);
            _loc4_ = 0;
            while(_loc4_ < _loc5_)
            {
               if(this._watchers[int(_loc4_)] != null)
               {
                  if(this._watchers[int(_loc4_)]._X == param1 && this._watchers[int(_loc4_)]._Y == param2)
                  {
                     this._watchers[int(_loc4_)].Destroy();
                  }
               }
               _loc4_++;
            }
            if(param3 != null)
            {
               _loc6_ = new BlockWatcher(param1,param2,param3);
               this._watchers.push(_loc6_);
            }
         }
      }
      
      public function FillWithWater(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this._watchers != null)
         {
            _loc3_ = 0;
            _loc4_ = int(this._watchers.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               if(this._watchers[int(_loc3_)] != null)
               {
                  if(this._watchers[int(_loc3_)]._X == param1 && this._watchers[int(_loc3_)]._Y == param2)
                  {
                     this._watchers[int(_loc3_)]._water = BlockWatcher._water_max_level;
                     return true;
                  }
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      public function Check(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this._watchers != null)
         {
            _loc3_ = 0;
            _loc4_ = int(this._watchers.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               if(this._watchers[int(_loc3_)] != null)
               {
                  if(this._watchers[int(_loc3_)]._X == param1 && this._watchers[int(_loc3_)]._Y == param2)
                  {
                     return true;
                  }
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      public function CheckAndDelete(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(this._watchers != null)
         {
            _loc3_ = 0;
            _loc4_ = int(this._watchers.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               if(this._watchers[int(_loc3_)] != null)
               {
                  if(this._watchers[int(_loc3_)]._X == param1 && this._watchers[int(_loc3_)]._Y == param2)
                  {
                     this._watchers[int(_loc3_)].Destroy();
                  }
               }
               _loc3_++;
            }
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc2_:* = 0;
         var _loc3_:* = int(this._watchers.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(this._watchers[int(_loc2_)]._killMe)
            {
               this._watchers.splice(_loc2_,1);
               _loc2_--;
               _loc3_--;
            }
            else
            {
               this._watchers[int(_loc2_)].Update(param1);
            }
            _loc2_++;
         }
      }
   }
}

