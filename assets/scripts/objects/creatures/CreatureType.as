package objects.creatures
{
   import objects.resources.ResourceType;
   import starling.textures.Texture;
   import starling.textures.TextureAtlas;
   import visual.Effects.Bullet.BulletType;
   import visual.Effects.Bullet.BulletTypes;
   
   public class CreatureType
   {
      
      public static var _type_only_ground:int = 0;
      
      public static var _type_only_water:int = 1;
      
      public static var _type_ground_water:int = 2;
      
      private static var typesCounter:int = 0;
      
      public var _population:int = 0;
      
      public var _population_max:int = 0;
      
      public var typeId:int = 0;
      
      public var _nightCreature:Boolean = false;
      
      public var _undergroundCreature:Boolean = false;
      
      public var _boombCreature:Boolean = false;
      
      public var _teleportates:Boolean = false;
      
      public var _distanceAttack:Boolean = false;
      
      public var _bulletType:BulletType = BulletTypes._type_blue_fire;
      
      public var _boss_creature:Boolean = false;
      
      public var _regeneration:Boolean = false;
      
      public var _regeneration_value:int = 0;
      
      public var _acolytes:Vector.<CreatureType>;
      
      public var _damageType:DamageType = DamageType.COMMON;
      
      public var texture_atlas:TextureAtlas;
      
      public var heads_textures:Vector.<Texture>;
      
      public var body_textures:Vector.<Texture>;
      
      public var legs_textures:Vector.<Texture>;
      
      public var WALK_DOWN:Vector.<Texture>;
      
      public var WALK_UP:Vector.<Texture>;
      
      public var WALK_LEFT:Vector.<Texture>;
      
      public var WALK_RIGHT:Vector.<Texture>;
      
      public var behavior:CreatureBehavior = CreatureBehavior._Neutral;
      
      public var Health:int = 3;
      
      public var Resource:Vector.<int>;
      
      public var Resource_random:Vector.<int>;
      
      public var ManualControl:Boolean = false;
      
      public var Speed:Number = 1;
      
      public var idleTimeMax:Number = 6;
      
      public var damage:Number = 1;
      
      public var ground_water_type:int = 0;
      
      public var animFPS:int = Settings.sprite_fps;
      
      public var light:uint = 0;
      
      public var flying:Boolean = false;
      
      public var can_be_pet:Boolean = false;
      
      public var sound_move_:String = "";
      
      public var sound_damaged_:String = "";
      
      public var sound_attack_:String = "";
      
      public var sound_die_:String = "";
      
      public var sound_vloume:Number = 0.3;
      
      public var atlas_name:String = "";
      
      public var sprite_shift_y:int = 0;
      
      public var prefered_block_number:uint = 0;
      
      public var house_animal:Boolean = false;
      
      public var house_block_number:int = -1;
      
      public var house_resource_spawn:ResourceType;
      
      public var treasure:ResourceType;
      
      public function CreatureType(param1:String, param2:CreatureBehavior, param3:int = 3, param4:Number = 1, param5:Number = 6, param6:int = 1, param7:Vector.<int> = null, param8:Vector.<int> = null)
      {
         super();
         if(CreatureTypes.Types != null && CreatureTypes.inited == false)
         {
            this.typeId = typesCounter;
            var _loc10_:int = int(typesCounter + 1);
            typesCounter = _loc10_;
         }
         this.atlas_name = param1;
         this.texture_atlas = Game.AM.getTextureAtlas(param1);
         this.WALK_DOWN = this.texture_atlas.getTextures("walk_down_",this.WALK_DOWN);
         this.WALK_UP = this.texture_atlas.getTextures("walk_up_",this.WALK_UP);
         this.WALK_LEFT = this.texture_atlas.getTextures("walk_left_",this.WALK_LEFT);
         this.WALK_RIGHT = this.texture_atlas.getTextures("walk_right_",this.WALK_RIGHT);
         this.behavior = param2;
         this.Health = param3;
         this.Resource = param7;
         this.Resource_random = param8;
         this.Speed = param4;
         this.idleTimeMax = param5;
         this.damage = param6;
         this.heads_textures = new Vector.<Texture>();
         this.heads_textures.push(this.texture_atlas.getTexture("head_default"));
         this.body_textures = new Vector.<Texture>();
         this.legs_textures = new Vector.<Texture>();
         this.body_textures = new Vector.<Texture>();
         if(CreatureTypes.Types != null && CreatureTypes.inited == false)
         {
            CreatureTypes.Types.push(this);
         }
      }
      
      public function AddHeadTextures(param1:Vector.<String>) : void
      {
         var _loc2_:* = undefined;
         for each(_loc2_ in param1)
         {
            this.heads_textures.push(this.texture_atlas.getTexture(_loc2_));
         }
      }
      
      public function AddBodyTextures(param1:Vector.<String>) : void
      {
         var _loc2_:* = undefined;
         for each(_loc2_ in param1)
         {
            this.body_textures.push(this.texture_atlas.getTexture(_loc2_));
         }
      }
      
      public function AddLegTextures(param1:Vector.<String>) : void
      {
         var _loc2_:* = undefined;
         for each(_loc2_ in param1)
         {
            this.legs_textures.push(this.texture_atlas.getTexture(_loc2_));
         }
      }
   }
}

