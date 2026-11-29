package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.Texture;
   import system.Rndm;
   
   public class BoomParticals extends Sprite
   {
      
      private var Parts:Vector.<Image>;
      
      public var KillMe:Boolean = false;
      
      internal var _speed:Number = 1;
      
      private var _direction_x:Array;
      
      private var _direction_y:Array;
      
      public function BoomParticals(param1:Texture, param2:int = 6)
      {
         var _loc4_:Image = null;
         super();
         this.Parts = new Vector.<Image>();
         this._direction_x = new Array();
         this._direction_y = new Array();
         var _loc3_:int = 0;
         while(_loc3_ < param2)
         {
            _loc4_ = new Image(param1);
            addChild(_loc4_);
            this.Parts.push(_loc4_);
            _loc4_.y = Rndm.float(-1,-8);
            this._direction_x.push(Rndm.float(-2,2));
            this._direction_y.push(Rndm.float(-1,-3));
            _loc3_++;
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:Image = null;
         this.KillMe = true;
         for each(_loc1_ in this.Parts)
         {
            removeChild(_loc1_,true);
         }
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function Update(param1:Number) : void
      {
         var _loc3_:Image = null;
         this._speed /= 1.02;
         var _loc2_:int = 0;
         for each(_loc3_ in this.Parts)
         {
            _loc3_.scaleX /= 1.02;
            _loc3_.scaleY = _loc3_.scaleX;
            if(_loc3_.visible != false)
            {
               if(_loc3_.y > Settings.tile_size)
               {
                  _loc3_.visible = false;
               }
               this._direction_y[_loc2_] += this._speed / 4;
               _loc3_.x += this._direction_x[_loc2_] * this._speed * param1 * 60;
               _loc3_.y += this._direction_y[_loc2_] * this._speed * param1 * 60;
               _loc2_++;
            }
         }
         if(_loc2_ == 0)
         {
            this.KillMe = true;
         }
      }
   }
}

