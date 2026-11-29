package objects.blocks
{
   import objects.GameObject;
   import starling.core.Starling;
   import starling.display.MovieClip;
   import starling.textures.TextureSmoothing;
   
   public class Tile extends GameObject
   {
      
      private static var SpriteChache:Vector.<MovieClip>;
      
      private static var chache_size:int = 9000;
      
      private static var chache_elements:int = 0;
      
      public var image:MovieClip;
      
      public var image_bg:MovieClip;
      
      public var block_type_id:int;
      
      public var Hide:Boolean = false;
      
      public var _sprite_name_int:int;
      
      public var _sprite_name_bg_int:int;
      
      public var _chached:Boolean = false;
      
      public function Tile(param1:int, param2:int, param3:int, param4:int, param5:Boolean = false)
      {
         ShiftY = -32;
         super(param3,param4);
         this.UpdateImages(param1,param2);
      }
      
      public static function getTile(param1:int, param2:int, param3:int, param4:int) : Tile
      {
         var _loc5_:Tile = null;
         var _loc6_:Tile = null;
         _loc5_ = BlockTypes.GetFromChache();
         if(_loc5_ != null)
         {
            _loc5_.UpdateImages(param1,param2);
            _loc5_.SetPosition(param3,param4);
            _loc5_.Hide = false;
            _loc5_.KillMe = false;
            _loc5_.visible = true;
            _loc5_.Visible = true;
            return _loc5_;
         }
         _loc6_ = new Tile(param1,param2,param3,param4);
         BlockTypes.AddToChache(_loc6_);
         return _loc6_;
      }
      
      public static function InitSpriteChache() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(BlockTypes.AllBlockTypes.length);
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            _loc4_ = int(BlockTypes.AllBlockTypes[_loc1_].sprite_names.length);
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               _loc5_ = 0;
               while(_loc5_ < 50)
               {
                  var _loc7_:int = int(chache_size + 1);
                  chache_size = _loc7_;
                  _loc5_++;
               }
               _loc3_++;
            }
            _loc1_++;
         }
         SpriteChache = new Vector.<MovieClip>(chache_size,true);
      }
      
      public static function GetFromChache(param1:String) : MovieClip
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < chache_elements)
         {
            if(SpriteChache[_loc2_].name == param1 && SpriteChache[_loc2_].visible == false)
            {
               return SpriteChache[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public static function ClearChache() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < chache_elements)
         {
            SpriteChache[_loc1_].dispose();
            SpriteChache[_loc1_] = null;
            _loc1_++;
         }
         SpriteChache = null;
         chache_elements = 0;
         SpriteChache = new Vector.<MovieClip>(chache_size,true);
      }
      
      public static function AddToChache(param1:MovieClip) : void
      {
         SpriteChache[chache_elements] = param1;
         var _loc3_:int = int(chache_elements + 1);
         chache_elements = _loc3_;
      }
      
      override public function SetTint(param1:uint) : void
      {
         if(this.image != null)
         {
            this.image.color = param1;
         }
         if(this.image_bg != null)
         {
            this.image_bg.color = param1;
         }
      }
      
      public function UpdateImages(param1:int, param2:int) : void
      {
         var imageTemp:MovieClip = null;
         var sprite_name:int = param1;
         var sprite_name_bg:int = param2;
         if(this.image_bg == null || sprite_name_bg != this._sprite_name_bg_int)
         {
            if(this.image_bg != null)
            {
               removeChild(this.image_bg);
               this.image_bg.visible = false;
               this.image_bg = null;
            }
            imageTemp = GetFromChache(sprite_name_bg.toString());
            if(imageTemp == null)
            {
               this.image_bg = new MovieClip(Block.GetTexture(sprite_name_bg),7);
               this.image_bg.textureSmoothing = TextureSmoothing.NONE;
               Starling.juggler.add(this.image_bg);
               this.image_bg.play();
               this.image_bg.visible = true;
               this.image_bg.name = sprite_name_bg.toString();
               AddToChache(this.image_bg);
            }
            else
            {
               imageTemp.visible = true;
               this.image_bg = imageTemp;
            }
            addChild(this.image_bg);
         }
         else
         {
            this.image_bg.visible = true;
         }
         if(this.image == null || sprite_name != this._sprite_name_int)
         {
            if(this.image != null)
            {
               removeChild(this.image);
               this.image.visible = false;
               this.image = null;
            }
            imageTemp = GetFromChache(sprite_name.toString());
            if(imageTemp == null)
            {
               try
               {
                  this.image = new MovieClip(Block.GetTexture(sprite_name),7);
                  this.image.name = sprite_name.toString();
                  this.image.textureSmoothing = TextureSmoothing.NONE;
                  Starling.juggler.add(this.image);
                  this.image.play();
                  this.image.visible = true;
                  AddToChache(this.image);
               }
               catch(error:Error)
               {
               }
            }
            else
            {
               imageTemp.visible = true;
               this.image = imageTemp;
            }
            addChild(this.image);
         }
         else
         {
            this.image.visible = true;
         }
         if(this.image.parent != this)
         {
         }
         if(this.image_bg.parent != this)
         {
         }
         setChildIndex(this.image,1);
         setChildIndex(this.image_bg,0);
         this._sprite_name_bg_int = sprite_name_bg;
         this._sprite_name_int = sprite_name;
      }
      
      override public function RenderChangeState(param1:Boolean) : void
      {
         super.RenderChangeState(param1);
         if(param1 == false)
         {
            if(this.image_bg != null)
            {
               this.image_bg.visible = false;
               removeChild(this.image_bg);
               this.image_bg = null;
            }
            if(this.image != null)
            {
               this.image.visible = false;
               removeChild(this.image);
               this.image = null;
            }
         }
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(this.image != null)
         {
            this.image.stop();
            Starling.juggler.remove(this.image);
            removeChild(this.image,true);
         }
         if(this.image_bg != null)
         {
            this.image_bg.stop();
            Starling.juggler.remove(this.image_bg);
            removeChild(this.image_bg,true);
         }
         if(parent != null)
         {
            removeFromParent(true);
         }
      }
      
      override public function Update(param1:Number) : void
      {
         switch(Settings._tilesFade)
         {
            case 0:
               if(this.Hide)
               {
                  KillMe = true;
                  return;
               }
               this.alpha = 1;
               break;
            case 1:
               if(this.alpha == 0)
               {
                  KillMe = true;
                  this.visible = false;
               }
               if(this.alpha > 0 && this.Hide)
               {
                  this.alpha -= param1 * 1.5;
               }
               if(this.alpha < 1 && this.Hide == false)
               {
                  this.alpha += param1 * 1.5;
               }
         }
      }
   }
}

