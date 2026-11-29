package sys
{
   public class Tools
   {
      
      public function Tools()
      {
         super();
      }
      
      public static function UnloadTwoDimArray(param1:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.length < 1)
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(param1[0].length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            param1[int(_loc2_)] = null;
            _loc2_++;
         }
      }
      
      public static function toArray(param1:*) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      public static function CalcBrightness(param1:uint) : uint
      {
         return (param1 >> 16 & 0xFF) + (param1 >> 8 & 0xFF) + (param1 & 0xFF);
      }
      
      public static function ReduseBrightness(param1:uint, param2:Number) : uint
      {
         var _loc3_:int = int(param1 >> 16 & 0xFF) * param2;
         var _loc4_:int = int(param1 >> 8 & 0xFF) * param2;
         var _loc5_:int = int(param1 & 0xFF) * param2;
         var _loc6_:uint = uint(_loc3_ << 16);
         var _loc7_:uint = uint(_loc4_ << 8);
         var _loc8_:uint = uint(_loc5_);
         return _loc6_ + _loc7_ + _loc8_;
      }
   }
}

