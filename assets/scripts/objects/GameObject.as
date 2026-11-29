package objects
{
   import starling.display.Sprite;
   import visual.screen;
   
   public class GameObject extends Sprite
   {
      
      public static var TotalGameObjects:int = 0;
      
      public static var DepthInvalidate:Boolean = false;
      
      private static var _id_global_object:int = 0;
      
      public var _rendered_:Boolean = false;
      
      public var KillMe:Boolean = false;
      
      public var X:int = 0;
      
      public var _XSize:int = 1;
      
      public var Y:int = 0;
      
      public var _YSize:int = 1;
      
      public var Depth:int = 0;
      
      public var Visible:Boolean = false;
      
      public var Light:uint = 0;
      
      public var LightRadius:int = 3;
      
      public var _id_object:int = 0;
      
      public var ShiftY:int = 0;
      
      public var ShiftX:int = 0;
      
      public function GameObject(param1:int, param2:int, param3:int = 1, param4:int = 1)
      {
         super();
         this.X = new Vector.<int>();
         this.Y = new Vector.<int>();
         this._XSize = param3;
         this._YSize = param4;
         this.SetPosition(param1,param2);
         this._id_object = _id_global_object;
         if(_id_global_object == int.MAX_VALUE)
         {
            _id_global_object = 0;
         }
         else
         {
            var _loc6_:int = int(_id_global_object + 1);
            _id_global_object = _loc6_;
         }
         _loc6_ = int(TotalGameObjects + 1);
         TotalGameObjects = _loc6_;
      }
      
      public function get _rendered() : Boolean
      {
         return this._rendered_;
      }
      
      public function set _rendered(param1:Boolean) : void
      {
         this._rendered_ = param1;
         this.RenderChangeState(this._rendered_);
      }
      
      public function SetTint(param1:uint) : void
      {
      }
      
      public function SetPosition(param1:int, param2:int) : void
      {
         this.X = param1;
         this.Y = param2;
         this.x = this.X * screen.grid_size + this.ShiftX;
         this.y = this.Y * screen.grid_size + this.ShiftY;
         DepthInvalidate = true;
      }
      
      public function Destroy() : void
      {
         var _loc2_:int = int(TotalGameObjects - 1);
         TotalGameObjects = _loc2_;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function Update(param1:Number) : void
      {
      }
      
      public function RenderChangeState(param1:Boolean) : void
      {
      }
   }
}

