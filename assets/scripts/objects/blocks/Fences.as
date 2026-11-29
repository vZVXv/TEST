package objects.blocks
{
   import objects.resources.ResourceTypes;
   
   public class Fences
   {
      
      public static var _fences:Vector.<FenceType>;
      
      public static var _fences_len:int = 0;
      
      private static var _inited:Boolean = false;
      
      public function Fences()
      {
         super();
      }
      
      public static function Init() : void
      {
         if(_inited)
         {
            return;
         }
         _fences_len = 1;
         _fences = new Vector.<FenceType>(_fences_len,true);
         var _loc1_:FenceType = new FenceType();
         _loc1_.resource = ResourceTypes.res_Fence;
         _loc1_.UP_LEFT = BlockTypes.i_FenceUpLeft;
         _loc1_.UP_RIGHT = BlockTypes.i_FenceUpRight;
         _loc1_.VERTICAL = BlockTypes.i_FenceVert;
         _loc1_.HORIZONTAL = BlockTypes.i_FenceHor;
         _loc1_.BOTTOM_LEFT = BlockTypes.i_FenceDownLeft;
         _loc1_.BOTTOM_RIGHT = BlockTypes.i_FenceDownRight;
         _loc1_.door1 = BlockTypes.i_FenceDoorHor;
         _loc1_.door2 = BlockTypes.i_FenceDoorHorOpened;
         _loc1_.door3 = BlockTypes.i_FenceDoorVert;
         _loc1_.door4 = BlockTypes.i_FenceDoorVertOpened;
         _loc1_.RegisterBlocks();
         _fences[0] = _loc1_;
         _inited = true;
      }
      
      public static function CheckBlock(param1:Block, param2:int, param3:int) : void
      {
         if(_inited == false)
         {
            return;
         }
         var _loc4_:int = 0;
         while(_loc4_ < _fences_len)
         {
            if(_fences[_loc4_].CheckType(param1,true))
            {
               _fences[_loc4_].ProcessFence(param2,param3,true);
               return;
            }
            _loc4_++;
         }
      }
   }
}

