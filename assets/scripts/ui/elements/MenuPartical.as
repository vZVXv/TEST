package ui.elements
{
   import objects.resources.ResourceTypes;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.Rndm;
   import ui.game_ui;
   
   public class MenuPartical extends Sprite
   {
      
      private static var _txtr_partical1:Texture;
      
      private static var _txtr_inited:Boolean = false;
      
      public var _txtr_partical1_custom:Texture;
      
      private var _image:Image;
      
      public var _x_speed:Number = 0;
      
      public var _y_speed:Number = 0;
      
      public var _speed_coef:int = 0;
      
      public function MenuPartical()
      {
         super();
         this.InitTextures();
         this.CustomTexture();
         if(this._txtr_partical1_custom != null)
         {
            this._image = new Image(this._txtr_partical1_custom);
         }
         else
         {
            this._image = new Image(_txtr_partical1);
         }
         this._image.textureSmoothing = TextureSmoothing.NONE;
         this._image.touchable = false;
         this.touchable = false;
         addChild(this._image);
      }
      
      public function InitTextures() : void
      {
         if(_txtr_inited)
         {
            return;
         }
         _txtr_partical1 = game_ui.atlas.getTexture("menu_bg_dot");
         _txtr_inited = true;
      }
      
      public function CustomTexture() : void
      {
         var _loc1_:int = 0;
         if(ResourceTypes.AllTreasuresTypes != null)
         {
            _loc1_ = Rndm.integer(0,ResourceTypes.AllTreasuresTypes.length);
            this._txtr_partical1_custom = ResourceTypes.AllTreasuresTypes[int(_loc1_)]._texture;
         }
      }
      
      public function Destroy() : void
      {
         if(this._image != null)
         {
            removeChild(this._image,true);
            this._image = null;
         }
         this._txtr_partical1_custom = null;
         if(parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      public function Update(param1:Number) : void
      {
         this.x += this._x_speed * param1;
         this.y += this._y_speed * param1;
      }
   }
}

