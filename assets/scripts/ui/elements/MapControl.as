package ui.elements
{
   import objects.blocks.BlockTypes;
   import starling.display.Image;
   import starling.display.Sprite;
   import starling.events.TouchEvent;
   import starling.events.TouchPhase;
   import starling.textures.RenderTexture;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import ui.game_ui;
   import visual.screen;
   import world.Map;
   
   public class MapControl extends Sprite
   {
      
      private static var _bg_texture:Texture;
      
      private static var _rock_texture:Texture;
      
      private static var _ground_texture:Texture;
      
      private static var _hero_texture:Texture;
      
      private static var _home_texture:Texture;
      
      private static var _texture_black_bg:Texture;
      
      private static var _rock_img:Image;
      
      private static var _ground_img:Image;
      
      private static var _hero_img:Image;
      
      private static var _home_img:Image;
      
      private static var _textures_inited:Boolean = false;
      
      private var _bg:Image;
      
      private var _image_map:Image;
      
      private var _black_bg:Image;
      
      private var orig_x:Number = 0;
      
      public function MapControl()
      {
         super();
         this.Init();
         this._black_bg = new Image(_texture_black_bg);
         this._black_bg.width = screen.width;
         this._black_bg.height = screen.height;
         this._black_bg.x = 0;
         this._black_bg.y = 0;
         this._black_bg.alpha = 0.6;
         addChild(this._black_bg);
         this._bg = new Image(_bg_texture);
         this._bg.textureSmoothing = TextureSmoothing.NONE;
         this._bg.scaleY = 1.5;
         this._bg.scaleX = 1.5;
         addChild(this._bg);
         this._bg.x = screen.width / 2 - this._bg.width / 2;
         this._bg.y = screen.height / 2 - this._bg.height / 2;
         this.visible = false;
         this.addEventListener(TouchEvent.TOUCH,this.onTouch);
      }
      
      private function DrawMap(param1:int, param2:int) : void
      {
         var shift_y:int = 0;
         var _texture:RenderTexture = null;
         var hero_x:int = param1;
         var hero_y:int = param2;
         if(this._image_map != null)
         {
            removeChild(this._image_map,true);
            this._image_map = null;
         }
         shift_y = 0;
         if(hero_y > Map._Map.y_size / 2)
         {
            shift_y = Map._Map.y_size / 2;
         }
         _texture = new RenderTexture(Map._Map.x_size,Map._Map.y_size / 2,false);
         _texture.drawBundled(function():void
         {
            var _loc2_:int = 0;
            var _loc1_:int = 0;
            while(_loc1_ < Map._Map.x_size)
            {
               _loc2_ = shift_y;
               while(_loc2_ < Map._Map.y_size / 2 + shift_y)
               {
                  if(Map._Map._MapDiscover[_loc1_][_loc2_] != 0)
                  {
                     if(Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_Stone.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_stone_snowed.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_spider_Stone.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_Stone_half.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_darkTerrainStone.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_StoneCoal.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_StoneIron.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_StoneObsidian.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_StoneTitan.block_numer)
                     {
                        _rock_img.x = _loc1_;
                        _rock_img.y = _loc2_ - shift_y;
                        _texture.draw(_rock_img);
                     }
                     else if(Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.i_Bed.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_underground_exit.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.e_underground_enter_roped.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.i_Bed_simple.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.i_Workbench.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.i_Stove.block_numer || Map._Map.block_numer[_loc1_][_loc2_] == BlockTypes.i_Anvil.block_numer)
                     {
                        _home_img.x = _loc1_;
                        _home_img.y = _loc2_ - shift_y;
                        _texture.draw(_home_img);
                     }
                     else if(Map._Map.block_numer[_loc1_][_loc2_] != BlockTypes.e_lava.block_numer && Map._Map.block_numer[_loc1_][_loc2_] != BlockTypes.e_Water.block_numer && Map._Map.block_numer[_loc1_][_loc2_] != BlockTypes.e_Water_deep.block_numer && Map._Map.block_numer[_loc1_][_loc2_] != BlockTypes.e_Water_shadow_up.block_numer && Map._Map.block_numer[_loc1_][_loc2_] != BlockTypes.e_WaterDecor.block_numer && Map._Map.block_numer[_loc1_][_loc2_] != BlockTypes.e_Papirus_M.block_numer)
                     {
                        _ground_img.x = _loc1_;
                        _ground_img.y = _loc2_ - shift_y;
                        _texture.draw(_ground_img);
                     }
                  }
                  _loc2_++;
               }
               _loc1_++;
            }
            _hero_img.x = hero_x - 1;
            _hero_img.y = hero_y - 1;
            _texture.draw(_hero_img);
         });
         this._image_map = new Image(_texture);
         addChild(this._image_map);
         this._image_map.scaleX = 1.5;
         this._image_map.scaleY = 1.5;
         this._image_map.textureSmoothing = TextureSmoothing.NONE;
         this._image_map.x = screen.width / 2 - this._image_map.width / 2;
         this._image_map.y = screen.height / 2 - this._image_map.height / 2;
         this._image_map.touchable = false;
         _texture = null;
      }
      
      private function onTouch(param1:TouchEvent) : void
      {
         if(param1.touches[0].phase == TouchPhase.ENDED)
         {
            this.Hide();
         }
      }
      
      private function Init() : void
      {
         if(_textures_inited)
         {
            return;
         }
         _texture_black_bg = game_ui.atlas.getTexture("black_dot");
         _bg_texture = game_ui.atlas.getTexture("map_background");
         _rock_texture = game_ui.atlas.getTexture("map_rocks");
         _ground_texture = game_ui.atlas.getTexture("map_ground");
         _hero_texture = game_ui.atlas.getTexture("map_hero");
         _home_texture = game_ui.atlas.getTexture("map_home");
         _rock_img = new Image(_rock_texture);
         _rock_img.textureSmoothing = TextureSmoothing.NONE;
         _ground_img = new Image(_ground_texture);
         _ground_img.textureSmoothing = TextureSmoothing.NONE;
         _hero_img = new Image(_hero_texture);
         _hero_img.textureSmoothing = TextureSmoothing.NONE;
         _home_img = new Image(_home_texture);
         _home_img.textureSmoothing = TextureSmoothing.NONE;
         _textures_inited = true;
      }
      
      public function Destroy() : void
      {
         removeEventListener(TouchEvent.TOUCH,this.onTouch);
         if(this._black_bg != null)
         {
            removeChild(this._black_bg,true);
            this._black_bg = null;
         }
         if(this._image_map != null)
         {
            removeChild(this._image_map,true);
            this._image_map = null;
         }
         if(this._bg != null)
         {
            removeChild(this._bg,true);
            this._bg = null;
         }
         parent.removeChild(this,true);
      }
      
      public function Show(param1:int, param2:int) : void
      {
         this.DrawMap(param1,param2);
         x = 0;
         this.visible = true;
      }
      
      public function Hide() : void
      {
         x = 1000;
         this.visible = false;
      }
   }
}

