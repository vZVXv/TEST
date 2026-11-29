package system.Events
{
   public class DateTimeData
   {
      
      public var _tintColor:uint = 0;
      
      public var _hour:int = 0;
      
      public var _minute:int = 0;
      
      public var _sec:int = 0;
      
      public function DateTimeData(param1:uint, param2:int, param3:int, param4:int)
      {
         super();
         this._tintColor = param1;
         this._hour = param2;
         this._minute = param3;
         this._sec = param4;
      }
   }
}

