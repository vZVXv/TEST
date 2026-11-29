package visual
{
   import objects.GameObject;
   import objects.creatures.CreatureBase;
   import system.Rect;
   
   public class Camera
   {
      
      public var WINDOW:Rect;
      
      public var SCALE:Number = 1;
      
      public var X_max:int = 100000;
      
      public var Y_max:int = 100000;
      
      public var VIEW_DISTANCE:int = 5;
      
      public var BINDED_OBJECT:GameObject;
      
      public var BINDED_OBJECT_real_x:int = 0;
      
      public var BINDED_OBJECT_real_y:int = 0;
      
      public var BINDED_OBJECT_real_xy_changed:Boolean = false;
      
      public var BINDED_OBJECT_x:int = 0;
      
      public var BINDED_OBJECT_y:int = 0;
      
      public var BINDED_OBJECT_xy_changed:Boolean = false;
      
      private var WINDOW_TEMP:Rect;
      
      public function Camera(param1:int = 0)
      {
         super();
         this.WINDOW = new Rect();
         this.WINDOW_TEMP = new Rect();
         this.VIEW_DISTANCE = param1;
      }
      
      public function Bind(param1:GameObject) : void
      {
         this.BINDED_OBJECT = param1;
      }
      
      public function ResetChangesFlags() : void
      {
         this.BINDED_OBJECT_real_xy_changed = false;
         this.BINDED_OBJECT_xy_changed = false;
      }
      
      public function Update() : void
      {
         if(this.BINDED_OBJECT != null)
         {
            if(this.BINDED_OBJECT is CreatureBase)
            {
               if((this.BINDED_OBJECT as CreatureBase).X_dest != this.BINDED_OBJECT_x || (this.BINDED_OBJECT as CreatureBase).Y_dest != this.BINDED_OBJECT_y)
               {
                  this.BINDED_OBJECT_xy_changed = true;
                  this.BINDED_OBJECT_x = (this.BINDED_OBJECT as CreatureBase).X_dest;
                  this.BINDED_OBJECT_y = (this.BINDED_OBJECT as CreatureBase).Y_dest;
               }
            }
            else if(this.BINDED_OBJECT.X != this.BINDED_OBJECT_x || this.BINDED_OBJECT.Y != this.BINDED_OBJECT_y)
            {
               this.BINDED_OBJECT_xy_changed = true;
               this.BINDED_OBJECT_x = this.BINDED_OBJECT.X;
               this.BINDED_OBJECT_y = this.BINDED_OBJECT.Y;
            }
            if(this.BINDED_OBJECT.x != this.BINDED_OBJECT_real_x || this.BINDED_OBJECT.y != this.BINDED_OBJECT_real_y)
            {
               this.BINDED_OBJECT_real_xy_changed = true;
               this.BINDED_OBJECT_real_x = this.BINDED_OBJECT.x;
               this.BINDED_OBJECT_real_y = this.BINDED_OBJECT.y;
            }
            if(this.BINDED_OBJECT_xy_changed)
            {
               this.SetWindow();
            }
         }
      }
      
      public function Destroy() : void
      {
         this.BINDED_OBJECT = null;
      }
      
      public function SetWindow(param1:int = 0, param2:int = 0) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1 != 0 || param2 != 0)
         {
            _loc3_ = param1;
            _loc4_ = param2;
         }
         else
         {
            _loc3_ = this.BINDED_OBJECT.X;
            _loc4_ = this.BINDED_OBJECT.Y;
         }
         this.WINDOW_TEMP.X = _loc3_ - this.VIEW_DISTANCE - 1;
         this.WINDOW_TEMP.Y = _loc4_ - this.VIEW_DISTANCE - 1;
         this.WINDOW_TEMP.X2 = _loc3_ + this.VIEW_DISTANCE + 1;
         this.WINDOW_TEMP.Y2 = _loc4_ + this.VIEW_DISTANCE + 1;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(this.WINDOW_TEMP.X < 0)
         {
            _loc5_ = -this.WINDOW_TEMP.X;
         }
         if(this.WINDOW_TEMP.X2 > this.X_max)
         {
            _loc5_ = this.X_max - this.WINDOW_TEMP.X2;
         }
         if(this.WINDOW_TEMP.Y < 0)
         {
            _loc6_ = -this.WINDOW_TEMP.Y;
         }
         if(this.WINDOW_TEMP.Y2 > this.Y_max)
         {
            _loc6_ = this.Y_max - this.WINDOW_TEMP.Y2;
         }
         this.WINDOW.X = this.WINDOW_TEMP.X + _loc5_;
         this.WINDOW.Y = this.WINDOW_TEMP.Y + _loc6_;
         this.WINDOW.X2 = this.WINDOW_TEMP.X2 + _loc5_;
         this.WINDOW.Y2 = this.WINDOW_TEMP.Y2 + _loc6_;
         if(this.WINDOW.X < 0)
         {
            this.WINDOW.X = 0;
         }
         if(this.WINDOW.Y < 0)
         {
            this.WINDOW.Y = 0;
         }
         if(this.WINDOW.X2 > this.X_max)
         {
            this.WINDOW.X2 = this.X_max;
         }
         if(this.WINDOW.Y2 > this.Y_max)
         {
            this.WINDOW.Y2 = this.Y_max;
         }
      }
   }
}

