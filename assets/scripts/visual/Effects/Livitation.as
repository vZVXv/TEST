package visual.Effects
{
   import starling.display.DisplayObject;
   
   public class Livitation
   {
      
      private var _object:DisplayObject;
      
      private var angle:Number = 0;
      
      private var angle_last:Number = 0;
      
      public function Livitation(param1:DisplayObject)
      {
         super();
         this._object = param1;
      }
      
      public function Destroy() : void
      {
         this._object = null;
      }
      
      public function Update(param1:Number) : void
      {
         this.angle_last = this.angle;
         this.angle += 5 * Math.PI / 180;
         if(this.angle > 2 * Math.PI)
         {
            this.angle -= 2 * Math.PI;
         }
         this._object.y -= Math.sin(this.angle) * param1 * 10;
      }
   }
}

