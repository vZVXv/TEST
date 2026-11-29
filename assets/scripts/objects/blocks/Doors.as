package objects.blocks
{
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   
   public class Doors
   {
      
      public static var _doors:Vector.<DoorType>;
      
      public static var _doors_len:int = 0;
      
      private static var _inited:Boolean = false;
      
      public function Doors()
      {
         super();
      }
      
      public static function Init() : void
      {
         if(_inited)
         {
            return;
         }
         _doors_len = 3;
         _doors = new Vector.<DoorType>(_doors_len,true);
         var _loc1_:DoorType = new DoorType(ResourceTypes.res_Wooden_door,BlockTypes.i_DoorHor,BlockTypes.i_DoorHorOpened,BlockTypes.i_DoorVert,BlockTypes.i_DoorVertOpened);
         var _loc2_:DoorType = new DoorType(ResourceTypes.res_Fence_door,BlockTypes.i_FenceDoorHor,BlockTypes.i_FenceDoorHorOpened,BlockTypes.i_FenceDoorVert,BlockTypes.i_FenceDoorVertOpened);
         var _loc3_:DoorType = new DoorType(ResourceTypes.res_ironDoor,BlockTypes.i_DoorIronHor,BlockTypes.i_DoorIronHorOpened,BlockTypes.i_DoorIronVert,BlockTypes.i_DoorIronVertOpened);
         _doors[0] = _loc1_;
         _doors[1] = _loc2_;
         _doors[2] = _loc3_;
         _inited = true;
      }
      
      public static function GetChangeBlock(param1:Block) : Block
      {
         var _loc2_:Block = null;
         var _loc3_:int = 0;
         while(_loc3_ < _doors_len)
         {
            _loc2_ = _doors[_loc3_].GetChangeBlock(param1);
            if(_loc2_ != null)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public static function GetBuildBlock(param1:ResourceType, param2:int) : Block
      {
         var _loc3_:int = 0;
         while(_loc3_ < _doors_len)
         {
            if(_doors[_loc3_].resource._id == param1._id)
            {
               if(param2 == 0 || param2 == 2)
               {
                  return _doors[_loc3_].Horizontal;
               }
               if(param2 == 1)
               {
                  return _doors[_loc3_].Vertical;
               }
            }
            _loc3_++;
         }
         return null;
      }
   }
}

