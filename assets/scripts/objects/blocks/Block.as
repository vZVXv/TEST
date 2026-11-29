package objects.blocks
{
   import objects.blockwatchers.BlockWatcherType;
   import objects.resources.ResourceGroup;
   import objects.resources.ResourceType;
   import objects.resources.ToolType;
   import starling.textures.Texture;
   import starling.textures.TextureAtlas;
   import system.Rndm;
   
   public class Block
   {
      
      private static var blocks_count:int = 0;
      
      private static var TextureNames:Vector.<String> = new Vector.<String>();
      
      public static const atlas:TextureAtlas = Game.AM.getTextureAtlas("icons_buttons");
      
      private static var Textures:Vector.<Vector.<Texture>> = new Vector.<Vector.<Texture>>();
      
      private static var Textures_dark:Vector.<Vector.<Texture>> = new Vector.<Vector.<Texture>>();
      
      public static var _type_sand:uint = 1;
      
      public static var _type_grass:uint = 2;
      
      public static var _type_stone:uint = 3;
      
      public static var _type_wood:uint = 4;
      
      public static var _type_water:uint = 5;
      
      public static var _type_snow:uint = 6;
      
      public var block_numer:int = 0;
      
      public var block_numer_rebuild:int = 0;
      
      public var solidity:int = 1;
      
      public var minDamageToBreak:int = 1;
      
      public var toolExtraDamage:ToolType;
      
      public var resource:Vector.<ResourceGroup>;
      
      public var treasure:ResourceType;
      
      public var walkable:Boolean = false;
      
      public var see_through:Boolean = true;
      
      public var blockWatcher:BlockWatcherType;
      
      public var light:uint = 0;
      
      public var light_radius:uint = 3;
      
      public var isInWater:Boolean = false;
      
      public var _isHighBlock:uint = 0;
      
      public var _isCoverCell:Boolean = false;
      
      public var sprite_names:Vector.<String>;
      
      public var sprite_names_int:Vector.<int>;
      
      public var _type_floor:uint = 0;
      
      public function Block(param1:Vector.<String>, param2:int, param3:Boolean, param4:int = 999, param5:Boolean = true, param6:int = 1, param7:ToolType = null)
      {
         super();
         this.sprite_names = param1;
         this.sprite_names_int = new Vector.<int>(this.sprite_names.length,true);
         this.solidity = param2;
         this.minDamageToBreak = param6;
         this.toolExtraDamage = param7;
         this.see_through = param5;
         this.walkable = param3;
         this.light = 0;
         var _loc12_:int = int(blocks_count + 1);
         blocks_count = _loc12_;
         this.block_numer = blocks_count;
         this.resource = new Vector.<ResourceGroup>();
         var _loc8_:int = int(param1.length);
         var _loc9_:int = int(TextureNames.length);
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            TextureNames.push(param1[int(_loc10_)]);
            this.sprite_names_int[int(_loc10_)] = _loc9_ + _loc10_;
            Textures.push(atlas.getTextures(param1[int(_loc10_)]));
            Textures_dark.push(atlas.getTextures("dark" + param1[int(_loc10_)]));
            _loc10_++;
         }
         this.block_numer_rebuild = param4;
         if(this.block_numer_rebuild == 999)
         {
            this.block_numer_rebuild = this.block_numer;
         }
         if(BlockTypes.AllBlockTypes != null)
         {
            BlockTypes.AllBlockTypes.push(this);
         }
      }
      
      public static function IntToName(param1:int) : String
      {
         return TextureNames[int(param1)];
      }
      
      public static function GetTexture(param1:int) : Vector.<Texture>
      {
         return Textures[int(param1)];
      }
      
      public static function GetTextureDark(param1:int) : Vector.<Texture>
      {
         return Textures_dark[int(param1)];
      }
      
      public function AddWatcher(param1:BlockWatcherType) : void
      {
         this.blockWatcher = param1;
      }
      
      public function AddResource(param1:int, param2:int = 1) : void
      {
         this.resource.push(new ResourceGroup(param1,param2));
      }
      
      public function GetSpriteName() : String
      {
         return this.sprite_names[int(Rndm.instance.integer(0,this.sprite_names.length - 1))];
      }
      
      public function GetSpriteNameInt() : int
      {
         return this.sprite_names_int[int(Rndm.instance.integer(0,this.sprite_names_int.length))];
      }
   }
}

