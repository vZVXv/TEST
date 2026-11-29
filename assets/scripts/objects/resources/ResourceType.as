package objects.resources
{
   import starling.textures.Texture;
   import starling.textures.TextureAtlas;
   
   public class ResourceType
   {
      
      private static var total_resource_types:int = 0;
      
      public static const atlas:TextureAtlas = Game.AM.getTextureAtlas("icons_buttons");
      
      public var _id:int = -1;
      
      public var _rebuild_block:int = -1;
      
      public var _sprite:String = "";
      
      public var _texture:Texture;
      
      public var _discription:String = "";
      
      public var _damage:int = -1;
      
      public var _toolType:ToolType = ToolType.NOT_A_TOOL;
      
      public var _tool_durability:int = 1;
      
      public var _food:int = 0;
      
      public var _light:uint = 0;
      
      public var _effects:Vector.<ResourceEffect>;
      
      public var _equipmentType:EquipmentType = EquipmentType.NOT_EQUIPMENT;
      
      public var _equipmentProperties:EquipmentProperties;
      
      public var _spawn_creature_id:int = -1;
      
      public var _unbreakble:Boolean = false;
      
      public var _treasure:Boolean = false;
      
      public var _treasure_founded:Boolean = false;
      
      public var _treasure_chance:int = 10;
      
      public var _isBullet:Boolean = false;
      
      public function ResourceType(param1:String, param2:int = -1, param3:String = "", param4:int = 1, param5:ToolType = null, param6:int = 1, param7:int = 0)
      {
         super();
         this._id = total_resource_types;
         var _loc9_:int = int(total_resource_types + 1);
         total_resource_types = _loc9_;
         this._sprite = param1;
         this._rebuild_block = param2;
         this._damage = param4;
         this._food = param7;
         if(param5 != null)
         {
            this._toolType = param5;
         }
         else
         {
            this._toolType = ToolType.NOT_A_TOOL;
         }
         this._tool_durability = param6;
         this._texture = atlas.getTexture(param1);
         this._discription = param3;
         if(ResourceTypes.AllResourceTypes != null)
         {
            ResourceTypes.AllResourceTypes.push(this);
         }
      }
      
      public function AddEffect(param1:ResourceEffect) : void
      {
         if(this._effects == null)
         {
            this._effects = new Vector.<ResourceEffect>();
         }
         this._effects.push(param1);
      }
   }
}

