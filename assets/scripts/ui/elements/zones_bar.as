package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import ui.game_ui;
   
   public class zones_bar extends Sprite
   {
      
      private static var _txtr_float:Texture;
      
      private static var _txtr_left:Texture;
      
      private static var _txtr_center:Texture;
      
      private static var _txtr_right:Texture;
      
      private static var _txtr_center_color:Texture;
      
      private static var _txtr_inited:Boolean = false;
      
      private var _image_float:Image;
      
      private var _image_left:Image;
      
      private var _image_right:Image;
      
      private var _image_center:Image;
      
      private var _image_center_color:Image;
      
      private var _center_width_max:int = 0;
      
      private var _center_width:int = -1;
      
      internal var float_direction_left:Boolean = true;
      
      internal var float_speed:Number = 270;
      
      internal var float_start_x:int = 0;
      
      internal var float_end_x:int = 0;
      
      internal var speedUpdateInterval:Number = 3;
      
      internal var speedUpdateTimer:Number = 0;
      
      public function zones_bar(param1:int, param2:int)
      {
         super();
         this.InitTxtr();
         this.speedUpdateInterval = Math.random() * 3 + 1;
         this.float_speed = 270;
         if(param1 < 9)
         {
            param1 = 9;
         }
         this._image_left = new Image(_txtr_left);
         this._image_left.textureSmoothing = TextureSmoothing.NONE;
         this._image_left.x = 0;
         this._image_left.y = 0;
         addChild(this._image_left);
         this._image_right = new Image(_txtr_right);
         this._image_right.textureSmoothing = TextureSmoothing.NONE;
         this._image_right.x = param1 - this._image_right.width;
         this._image_right.y = 0;
         addChild(this._image_right);
         this._image_center = new Image(_txtr_center);
         this._image_center.textureSmoothing = TextureSmoothing.NONE;
         this._image_center.x = this._image_left.width;
         this._image_center.y = 0;
         addChild(this._image_center);
         this._image_center_color = new Image(_txtr_center_color);
         this._image_center_color.textureSmoothing = TextureSmoothing.NONE;
         this._image_center_color.x = this._image_left.width;
         this._image_center_color.y = 0;
         addChild(this._image_center_color);
         this._image_float = new Image(_txtr_float);
         this._image_float.textureSmoothing = TextureSmoothing.NONE;
         this._image_float.x = this._image_left.width;
         this.float_start_x = this._image_left.width;
         this._image_float.y = -this._image_float.height / 2;
         addChild(this._image_float);
         this._center_width_max = param1 - 8;
         this.SetProgress(param1,param1,param2);
      }
      
      public function Update(param1:Number) : void
      {
         this.speedUpdateTimer += param1;
         if(this.speedUpdateTimer > this.speedUpdateInterval)
         {
            this.speedUpdateTimer = 0;
            this.speedUpdateInterval = Math.random() * 3 + 1;
            this.float_speed = Math.random() * 300 + 180;
         }
         if(this._image_float == null)
         {
            return;
         }
         if(this.float_direction_left)
         {
            if(this._image_float.x + this.float_speed * param1 > this.float_end_x)
            {
               this._image_float.x = this.float_end_x;
               this.float_direction_left = false;
               return;
            }
            this._image_float.x += this.float_speed * param1;
         }
         else
         {
            if(this._image_float.x - this.float_speed * param1 < this.float_start_x)
            {
               this._image_float.x = this.float_start_x;
               this.float_direction_left = true;
               return;
            }
            this._image_float.x -= this.float_speed * param1;
         }
      }
      
      public function CheckFloatInArea() : Boolean
      {
         if(this._image_float == null)
         {
            return false;
         }
         if(this._image_float.x + this._image_float.width / 2 > this._image_center_color.x && this._image_float.x + this._image_float.width / 2 < this._image_center_color.x + this._image_center_color.width)
         {
            return true;
         }
         return false;
      }
      
      public function SetProgress(param1:Number, param2:Number, param3:Number) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(this._image_center != null && this._image_center_color != null)
         {
            _loc4_ = int(param1 * Number(this._center_width_max) / param2);
            if(_loc4_ < 0)
            {
               _loc4_ = 1;
            }
            if(this._center_width != _loc4_)
            {
               this._center_width = _loc4_;
               this.float_end_x = this.float_start_x + this._center_width;
               this._image_center.width = this._center_width;
               this._image_right.x = this._image_center.x + this._image_center.width;
               _loc5_ = Number(param3) * Number(100) / Number(param2);
               _loc6_ = (100 - _loc5_) / 100;
               this._image_center_color.x = this._image_center.x + this._center_width * (_loc6_ / 2);
               this._image_center_color.width = this._center_width * _loc5_ / 100;
            }
         }
      }
      
      public function Destroy() : void
      {
         if(this._image_left != null)
         {
            removeChild(this._image_left,true);
         }
         if(this._image_right != null)
         {
            removeChild(this._image_right,true);
         }
         if(this._image_center != null)
         {
            removeChild(this._image_center,true);
         }
         if(this._image_center_color != null)
         {
            removeChild(this._image_center_color,true);
         }
         if(this._image_float != null)
         {
            removeChild(this._image_float,true);
         }
         this._image_left = null;
         this._image_right = null;
         this._image_center = null;
         this._image_center_color = null;
         this._image_float = null;
         if(parent != null)
         {
            removeChild(this,true);
         }
      }
      
      private function InitTxtr() : void
      {
         if(_txtr_inited == false)
         {
            _txtr_left = game_ui.atlas.getTexture("progress_bar_grey_left");
            _txtr_center = game_ui.atlas.getTexture("progress_bar_grey_center");
            _txtr_center_color = game_ui.atlas.getTexture("progress_bar_color_center");
            _txtr_right = game_ui.atlas.getTexture("progress_bar_grey_right");
            _txtr_float = game_ui.atlas.getTexture("icon_float");
            _txtr_inited = true;
         }
      }
   }
}

