package ui.elements
{
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import ui.game_ui;
   
   public class progressbar_notify extends Sprite
   {
      
      private static var _txtr_left:Texture;
      
      private static var _txtr_center:Texture;
      
      private static var _txtr_right:Texture;
      
      private static var _txtr_inited:Boolean = false;
      
      private var _image_left:Image;
      
      private var _image_right:Image;
      
      private var _image_center:Image;
      
      private var _center_width_max:int = 0;
      
      private var _center_width:int = -1;
      
      public function progressbar_notify(param1:int)
      {
         super();
         this.InitTxtr();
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
         this._center_width_max = param1 - 8;
      }
      
      public function SetProgress(param1:Number, param2:Number) : void
      {
         var _loc3_:int = 0;
         if(this._image_center != null)
         {
            _loc3_ = int(param1 * Number(this._center_width_max) / param2);
            if(_loc3_ < 0)
            {
               _loc3_ = 1;
            }
            if(this._center_width != _loc3_)
            {
               this._center_width = _loc3_;
               this._image_center.width = this._center_width;
               this._image_right.x = this._image_center.x + this._image_center.width;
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
         this._image_left = null;
         this._image_right = null;
         this._image_center = null;
         if(parent != null)
         {
            removeChild(this,true);
         }
      }
      
      private function InitTxtr() : void
      {
         if(_txtr_inited == false)
         {
            _txtr_left = game_ui.atlas.getTexture("progress_bar_left");
            _txtr_center = game_ui.atlas.getTexture("progress_bar_center");
            _txtr_right = game_ui.atlas.getTexture("progress_bar_right");
            _txtr_inited = true;
         }
      }
   }
}

