package objects.creatures
{
   import flash.geom.Point;
   import visual.screen;
   
   public class FishCreature extends CreatureBase
   {
      
      public function FishCreature(param1:CreatureType)
      {
         super(param1);
         ShiftY = 2;
      }
      
      override public function FindNextPointToMove() : void
      {
         var _loc3_:Point = null;
         Directions.sort(randomSort);
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(_loc3_ in Directions)
         {
            _loc1_ = X + _loc3_.x;
            _loc2_ = Y + _loc3_.y;
            MoveDirectionSelected = _loc3_;
            if(CheckCanFitSpace(_loc1_,_loc2_,Type.ground_water_type) && Manager.CheckCellFree(_loc1_,_loc2_))
            {
               X_dest = _loc1_;
               Y_dest = _loc2_;
               X_dest_real = X_dest * screen.grid_size + ShiftX;
               Y_dest_real = Y_dest * screen.grid_size + ShiftY;
               return;
            }
         }
         Running = false;
      }
   }
}

