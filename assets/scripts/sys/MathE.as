package sys
{
   public class MathE
   {
      
      public function MathE()
      {
         super();
      }
      
      public static function GetSign(param1:Number) : Number
      {
         return param1 < 0 ? -1 : 1;
      }
      
      public static function GetAngle(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:int = param3 - param1;
         var _loc6_:int = param4 - param2;
         return Math.atan2(_loc6_,_loc5_);
      }
   }
}

