package sys
{
   public class CallLaterData
   {
      
      protected var _this:Object;
      
      protected var _args:Array;
      
      protected var _func:Function;
      
      public function CallLaterData(param1:Function, param2:Array, param3:Object)
      {
         super();
         this._this = param3;
         this._args = param2;
         this._func = param1;
      }
      
      public function call() : void
      {
         this._func.apply(this._this,this._args);
      }
   }
}

