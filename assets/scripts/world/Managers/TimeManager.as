package world.Managers
{
   import purchases.Purchases;
   import purchases.purchaseType;
   import starling.core.Starling;
   import system.Events.DateTimeData;
   import system.Events.Events;
   
   public class TimeManager extends Manager
   {
      
      public static var TintColors:Vector.<uint>;
      
      public static var CurrentColor:uint;
      
      public static var time_hour:int = 8;
      
      public static var time_minute:int = 59;
      
      public static var time_second:Number = 59;
      
      public static var NightTintColor:uint = 2704212;
      
      public static var MorningTintColor:uint = 12034686;
      
      public static var SunsetTintColor:uint = 9656434;
      
      public static var DayTintColor:uint = 16777215;
      
      public static var CaveTintColor:uint = 1;
      
      public var _preventUpdate:Boolean = false;
      
      private var timeSpeed:int = 70;
      
      private var _long_day:Boolean = false;
      
      public function TimeManager()
      {
         super();
         TintColors = new Vector.<uint>(24,true);
         TintColors[0] = NightTintColor;
         TintColors[5] = NightTintColor;
         TintColors[8] = MorningTintColor;
         TintColors[11] = DayTintColor;
         TintColors[17] = DayTintColor;
         TintColors[20] = SunsetTintColor;
         TintColors[23] = NightTintColor;
         this.InterpolateColors();
         if(Main.isIOS == false)
         {
            if(Purchases.GetOffered(purchaseType.LongDay) == 1)
            {
               if(Purchases.GetValue(purchaseType.LongDay) == 1)
               {
                  this._long_day = true;
               }
            }
         }
      }
      
      public static function SetTime(param1:int) : void
      {
         time_hour = param1;
         time_minute = 59;
         time_second = 59;
      }
      
      private function InterpolateColors() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(TintColors.length);
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = -1;
         var _loc6_:int = -1;
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            if(TintColors[_loc1_] != 0)
            {
               if(_loc5_ == -1)
               {
                  _loc5_ = _loc1_;
               }
               else if(_loc6_ == -1)
               {
                  _loc6_ = _loc1_;
                  _loc4_ = _loc6_ - _loc5_;
                  _loc3_ = 1;
                  while(_loc3_ < _loc4_)
                  {
                     TintColors[_loc5_ + _loc3_] = this.interpolateColor(TintColors[_loc5_],TintColors[_loc6_],_loc3_ / _loc4_);
                     _loc3_++;
                  }
                  _loc5_ = _loc6_;
                  _loc6_ = -1;
               }
            }
            _loc1_++;
         }
      }
      
      private function interpolateColor(param1:uint, param2:uint, param3:Number) : uint
      {
         var _loc4_:Number = 1 - param3;
         var _loc5_:uint = uint(param1 >> 24 & 0xFF);
         var _loc6_:uint = uint(param1 >> 16 & 0xFF);
         var _loc7_:uint = uint(param1 >> 8 & 0xFF);
         var _loc8_:uint = uint(param1 & 0xFF);
         var _loc9_:uint = uint(param2 >> 24 & 0xFF);
         var _loc10_:uint = uint(param2 >> 16 & 0xFF);
         var _loc11_:uint = uint(param2 >> 8 & 0xFF);
         var _loc12_:uint = uint(param2 & 0xFF);
         var _loc13_:uint = _loc5_ * _loc4_ + _loc9_ * param3;
         var _loc14_:uint = _loc6_ * _loc4_ + _loc10_ * param3;
         var _loc15_:uint = _loc7_ * _loc4_ + _loc11_ * param3;
         var _loc16_:uint = _loc8_ * _loc4_ + _loc12_ * param3;
         return uint(_loc13_ << 24 | _loc14_ << 16 | _loc15_ << 8 | _loc16_);
      }
      
      override public function Update(param1:Number) : void
      {
         if(this._long_day && time_hour < 20 && time_hour > 6)
         {
            time_second += param1 * this.timeSpeed / 2;
         }
         else
         {
            time_second += param1 * this.timeSpeed;
         }
         while(time_second >= 60)
         {
            time_second -= 60;
            time_minute += 1;
            while(time_minute >= 60)
            {
               time_minute -= 60;
               time_hour += 1;
               while(time_hour >= 24)
               {
                  time_hour -= 24;
               }
               this.SendNotification();
            }
         }
      }
      
      public function SendNotification(param1:uint = 0) : void
      {
         if(this._preventUpdate)
         {
            return;
         }
         CurrentColor = TintColors[time_hour];
         if(param1 != 0)
         {
            CurrentColor = param1;
         }
         Starling.current.stage.dispatchEventWith(Events.DATE_TIME_CHANGED,true,new DateTimeData(CurrentColor,time_hour,time_minute,time_second));
      }
   }
}

