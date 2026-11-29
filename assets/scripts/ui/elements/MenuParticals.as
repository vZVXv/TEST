package ui.elements
{
   import starling.display.Sprite;
   import visual.screen;
   
   public class MenuParticals extends Sprite
   {
      
      private var particals:Vector.<MenuPartical>;
      
      public function MenuParticals(param1:int)
      {
         var _loc3_:MenuPartical = null;
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         super();
         this.particals = new Vector.<MenuPartical>();
         var _loc2_:int = 0;
         while(_loc2_ < param1)
         {
            _loc3_ = new MenuPartical();
            _loc4_ = 1;
            if(_loc3_._txtr_partical1_custom != null)
            {
               _loc4_ = 4;
            }
            _loc3_.x = Math.random() * screen.width;
            _loc3_.y = Math.random() * screen.height;
            _loc5_ = Math.random() * 10;
            if(_loc5_ < 5)
            {
               _loc3_.width = 2 * _loc4_;
               _loc3_.height = 2 * _loc4_;
               _loc3_._speed_coef = 1;
            }
            else if(_loc5_ < 9)
            {
               _loc3_.width = 3 * _loc4_;
               _loc3_.height = 3 * _loc4_;
               _loc3_._speed_coef = 2;
            }
            else
            {
               _loc3_.width = 5 * _loc4_;
               _loc3_.height = 5 * _loc4_;
               _loc3_._speed_coef = 4;
            }
            _loc3_._x_speed = Math.random() * 5 * _loc3_._speed_coef + _loc3_._speed_coef * 7;
            _loc3_._y_speed = -(Math.random() * 5 * _loc3_._speed_coef + _loc3_._speed_coef * 7);
            this.particals.push(_loc3_);
            addChild(_loc3_);
            _loc2_++;
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(this.particals != null)
         {
            _loc1_ = int(this.particals.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this.particals[_loc2_].Destroy();
               this.particals[_loc2_] = null;
               _loc2_++;
            }
         }
         this.particals = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function Update(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(this.particals != null)
         {
            _loc4_ = int(this.particals.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               this.particals[_loc5_].Update(param1);
               this.particals[_loc5_].x += param2 / 3 * this.particals[_loc5_]._speed_coef;
               this.particals[_loc5_].y += param3 / 3 * this.particals[_loc5_]._speed_coef;
               while(this.particals[_loc5_].x > screen.width + 20)
               {
                  this.particals[_loc5_].x -= screen.width + 40;
               }
               while(this.particals[_loc5_].x < -20)
               {
                  this.particals[_loc5_].x += screen.width + 40;
               }
               while(this.particals[_loc5_].y > screen.height + 20)
               {
                  this.particals[_loc5_].y -= screen.height + 40;
               }
               while(this.particals[_loc5_].y < -20)
               {
                  this.particals[_loc5_].y += screen.height + 40;
               }
               _loc5_++;
            }
         }
      }
   }
}

