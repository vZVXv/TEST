package sys
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CallLater
   {
      
      protected var _timer:Timer;
      
      protected var _calledLater:Array;
      
      public function CallLater()
      {
         super();
         this._calledLater = [];
         this._timer = new Timer(70,0);
         this._timer.addEventListener(TimerEvent.TIMER,this.doTimer);
      }
      
      public function callLater(param1:Function, param2:Array, param3:Object) : void
      {
         this._calledLater.push(new CallLaterData(param1,param2,param3));
         if(!this._timer.running)
         {
            this._timer.start();
         }
      }
      
      protected function doTimer(param1:TimerEvent) : void
      {
         var _loc2_:CallLaterData = null;
         while(this._calledLater.length > 0)
         {
            _loc2_ = this._calledLater.shift() as CallLaterData;
            _loc2_.call();
         }
         if(this._calledLater.length == 0)
         {
            this._timer.stop();
         }
      }
   }
}

