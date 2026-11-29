package visual.Effects
{
   import objects.GameObject;
   import starling.filters.ColorMatrixFilter;
   
   public class HitEffect
   {
      
      public var Name:String = "";
      
      public var game_object:GameObject;
      
      private var game_object_start_y:int = 0;
      
      private var max_y_scale:Number = 0.05;
      
      private var time_shake:Number = 0.1;
      
      public var kill_me:Boolean = false;
      
      private var filterRed:ColorMatrixFilter = new ColorMatrixFilter();
      
      private var stage:int = 1;
      
      private var color:uint = 16724787;
      
      private var color_max_alpha:Number = 0.3;
      
      private var color_max_current:Number = 0;
      
      private var time_coloring:Number = 0.08;
      
      public function HitEffect(param1:String, param2:GameObject, param3:uint = 16724787)
      {
         super();
         this.color = param3;
         this.Name = param1;
         this.game_object = param2;
         this.game_object_start_y = param2.y;
         this.filterRed.tint(this.color,0);
         this.game_object.filter = this.filterRed;
      }
      
      public function Update(param1:Number) : void
      {
         if(this.kill_me)
         {
            return;
         }
         if(this.stage == 1)
         {
            this.color_max_current += param1 * this.color_max_alpha / (this.time_coloring / 2);
            this.filterRed.tint(this.color,this.color_max_current);
            if(this.color_max_current >= this.color_max_alpha)
            {
               this.stage = 2;
            }
         }
         else if(this.stage == 2)
         {
            this.color_max_current -= param1 * this.color_max_alpha / (this.time_coloring / 2);
            if(this.color_max_current <= 0)
            {
               this.game_object.filter = null;
               this.filterRed = null;
               this.Destroy();
            }
         }
      }
      
      public function Destroy() : *
      {
         this.game_object.filter = null;
         this.game_object = null;
         this.kill_me = true;
      }
   }
}

