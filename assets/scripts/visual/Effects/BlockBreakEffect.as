package visual.Effects
{
   import objects.GameObject;
   import starling.display.Image;
   import starling.textures.Texture;
   import system.Rndm;
   
   public class BlockBreakEffect extends GameObject
   {
      
      private var Parts:Vector.<Image>;
      
      internal var _speed:Number = 1;
      
      private var _direction_x:Array;
      
      private var _direction_y:Array;
      
      public function BlockBreakEffect(param1:int, param2:int, param3:Texture, param4:int = 6, param5:uint = 4294967295, param6:int = 2)
      {
         var _loc8_:Image = null;
         super(param1,param2);
         x += Settings.tile_size / 3;
         this.Parts = new Vector.<Image>();
         this._direction_x = new Array();
         this._direction_y = new Array();
         var _loc7_:int = 0;
         while(_loc7_ < param4)
         {
            _loc8_ = new Image(param3);
            addChild(_loc8_);
            _loc8_.color = param5;
            this.Parts.push(_loc8_);
            _loc8_.y = Rndm.float(-1,-8);
            this._direction_x.push(Rndm.float(-param6,param6));
            this._direction_y.push(Rndm.float(-1,-3));
            _loc7_++;
         }
      }
      
      override public function Destroy() : void
      {
         var _loc1_:Image = null;
         for each(_loc1_ in this.Parts)
         {
            removeChild(_loc1_,true);
         }
         super.Destroy();
      }
      
      override public function Update(param1:Number) : void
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
               if(_loc3_.y > Settings.tile_size / 2)
               {
                  _loc3_.visible = false;
               }
               this._direction_y[_loc2_] += this._speed / 4;
               _loc3_.x += this._direction_x[_loc2_] * this._speed;
               _loc3_.y += this._direction_y[_loc2_] * this._speed;
               _loc2_++;
            }
         }
         if(_loc2_ == 0)
         {
            KillMe = true;
         }
         if(KillMe == true)
         {
            return;
         }
      }
   }
}

