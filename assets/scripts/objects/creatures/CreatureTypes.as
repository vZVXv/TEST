package objects.creatures
{
   import objects.blocks.BlockTypes;
   import objects.resources.ResourceTypes;
   import visual.Effects.Bullet.BulletTypes;
   
   public class CreatureTypes
   {
      
      public static var HeroCreature:CreatureType;
      
      public static var Aborigine:CreatureType;
      
      public static var RabbitCreature:CreatureType;
      
      public static var SwamperCreature:CreatureType;
      
      public static var MushroomCreature:CreatureType;
      
      public static var SlimeCreature:CreatureType;
      
      public static var SwineCreature:CreatureType;
      
      public static var FlowerCreature:CreatureType;
      
      public static var InsectCreature:CreatureType;
      
      public static var TheFishGreenCreature:CreatureType;
      
      public static var TheFishSilverCreature:CreatureType;
      
      public static var SkeliCreature:CreatureType;
      
      public static var BatCreature:CreatureType;
      
      public static var LichCreature:CreatureType;
      
      public static var HenCreature:CreatureType;
      
      public static var KrabCreature:CreatureType;
      
      public static var WolfCreature:CreatureType;
      
      public static var YetiCreature:CreatureType;
      
      public static var WoodGoblin:CreatureType;
      
      public static var SpiderCreature:CreatureType;
      
      public static var QueenSpiderCreature:CreatureType;
      
      public static var Types:Vector.<CreatureType>;
      
      public static var inited:Boolean = false;
      
      public static var sound_move_rabbit:String = "move_rabbit";
      
      public static var sound_move_pig:String = "move_pig";
      
      public static var sound_damage_pig:String = "damage_pig";
      
      public static var sound_move_swamper:String = "move_swamper";
      
      public static var sound_move_hen:String = "move_hen";
      
      public static var sound_move_yeti:String = "move_yeti";
      
      public static var sound_move_fish:String = "move_fish";
      
      public static var sound_move_wolf:String = "move_wolf";
      
      public static var sound_attack_wolf:String = "attack_wolf";
      
      public static var sound_move_skeleton:String = "move_skeleton";
      
      public static var sound_move_bat:String = "move_bat";
      
      public static var sound_die_bat:String = "die_bat";
      
      public static var sound_die_lich:String = "die_lich";
      
      public static var sound_die_hen:String = "die_hen";
      
      public static var sound_die_yeti:String = "die_yeti";
      
      public static var sound_die_wolf:String = "die_wolf";
      
      public function CreatureTypes()
      {
         super();
         if(inited)
         {
            return;
         }
         Types = new Vector.<CreatureType>();
         HeroCreature = new CreatureType("hero",CreatureBehavior._Manual,100,1,6,1,Vector.<int>([ResourceTypes.res_PlayerSkull._id]));
         HeroCreature.ground_water_type = CreatureType._type_ground_water;
         HeroCreature.animFPS = Settings.sprite_fps / 1.5;
         HeroCreature.ManualControl = true;
         RabbitCreature = new CreatureType("rabbit",CreatureBehavior._Neutral,10,1,5,1,Vector.<int>([ResourceTypes.res_Wool._id,ResourceTypes.res_rabbitMeat._id]));
         RabbitCreature.sound_move_ = sound_move_rabbit;
         RabbitCreature.sound_vloume = 0.1;
         RabbitCreature.prefered_block_number = BlockTypes.e_Grass.block_numer;
         SwineCreature = new CreatureType("swine",CreatureBehavior._Neutral,20,1,5,3,Vector.<int>([ResourceTypes.res_Animal_skin._id,ResourceTypes.res_Meat._id]));
         SwineCreature.sound_vloume = 0.15;
         SwineCreature.sound_move_ = sound_move_pig;
         SwineCreature.prefered_block_number = BlockTypes.e_Ground.block_numer;
         SwamperCreature = new CreatureType("swamper",CreatureBehavior._Monster,80,0.75,10,8,Vector.<int>([ResourceTypes.res_SwamperMask._id]));
         SwamperCreature._damageType = DamageType.COMMON;
         SwamperCreature.ground_water_type = CreatureType._type_ground_water;
         SwamperCreature._nightCreature = true;
         Aborigine = new CreatureType("aborigine",CreatureBehavior._Defender,70,1,10,15,Vector.<int>([ResourceTypes.res_SwamperMask._id,ResourceTypes.res_Knife_iron._id,ResourceTypes.res_Animal_skin._id]));
         InsectCreature = new CreatureType("insect",CreatureBehavior._Defender,20,1,5,5,Vector.<int>([ResourceTypes.res_Poison._id]));
         InsectCreature._damageType = DamageType.POISON;
         InsectCreature.prefered_block_number = BlockTypes.e_Ground.block_numer;
         TheFishGreenCreature = new CreatureType("fish",CreatureBehavior._Neutral,20,0.5,10,1,Vector.<int>([ResourceTypes.res_FishGreen._id]));
         TheFishGreenCreature.sound_move_ = sound_move_fish;
         TheFishGreenCreature.sound_vloume = 0.5;
         TheFishSilverCreature = new CreatureType("fish",CreatureBehavior._Neutral,20,0.5,10,1,Vector.<int>([ResourceTypes.res_FishSilver._id]));
         TheFishSilverCreature.sound_move_ = sound_move_fish;
         TheFishSilverCreature.sound_vloume = 0.5;
         ResourceTypes.resource_worm._spawn_creature_id = TheFishGreenCreature.typeId;
         SlimeCreature = new CreatureType("slime",CreatureBehavior._Monster,30,0.25,10,3,Vector.<int>([ResourceTypes.res_slimeEye._id]));
         SlimeCreature._nightCreature = true;
         SlimeCreature._damageType = DamageType.FIRE;
         FlowerCreature = new CreatureType("flower",CreatureBehavior._Monster,30,0.25,10,2,new Vector.<int>());
         FlowerCreature._regeneration = true;
         FlowerCreature._regeneration_value = 2;
         FlowerCreature.prefered_block_number = BlockTypes.e_Grass.block_numer;
         FlowerCreature._damageType = DamageType.POISON;
         MushroomCreature = new CreatureType("mushroom",CreatureBehavior._Monster,30,0.25,10,3,Vector.<int>([ResourceTypes.res_Mushroom._id]));
         MushroomCreature.animFPS = Settings.sprite_fps / 2;
         MushroomCreature._boombCreature = true;
         MushroomCreature._nightCreature = true;
         SkeliCreature = new CreatureType("skeli",CreatureBehavior._Monster,100,0.5,10,9,Vector.<int>([ResourceTypes.resource_bone._id]));
         SkeliCreature._damageType = DamageType.DARK;
         SkeliCreature._undergroundCreature = true;
         SkeliCreature.sound_move_ = sound_move_skeleton;
         SkeliCreature.ground_water_type = CreatureType._type_ground_water;
         SkeliCreature.prefered_block_number = BlockTypes.e_darkTerrainDecored.block_numer;
         SkeliCreature.treasure = ResourceTypes.treasure_ipot;
         ResourceTypes.treasure_ipot._treasure_chance = 50;
         BatCreature = new CreatureType("bat",CreatureBehavior._Monster,80,1,5,8,new Vector.<int>());
         BatCreature._damageType = DamageType.DARK;
         BatCreature._undergroundCreature = true;
         BatCreature.ground_water_type = CreatureType._type_ground_water;
         BatCreature.flying = true;
         BatCreature.animFPS = Settings.sprite_fps * 2;
         BatCreature.sound_move_ = sound_move_bat;
         BatCreature.sound_die_ = sound_die_bat;
         BatCreature.prefered_block_number = BlockTypes.e_Ground.block_numer;
         LichCreature = new CreatureType("witch",CreatureBehavior._Monster,220,1,5,11,null,Vector.<int>([ResourceTypes.equip_ring_lich._id,ResourceTypes.equip_robe_lich._id,ResourceTypes.equip_hat_lich._id]));
         LichCreature._damageType = DamageType.MAGIC;
         LichCreature._undergroundCreature = true;
         LichCreature.ground_water_type = CreatureType._type_ground_water;
         LichCreature.flying = true;
         LichCreature._boss_creature = true;
         LichCreature._teleportates = true;
         LichCreature._distanceAttack = true;
         LichCreature.sprite_shift_y = -24;
         LichCreature._acolytes = new Vector.<CreatureType>();
         LichCreature._acolytes.push(BatCreature);
         LichCreature._acolytes.push(SkeliCreature);
         LichCreature.light = 4280919004;
         LichCreature.sound_die_ = sound_die_lich;
         LichCreature.prefered_block_number = BlockTypes.e_darkTerrainDecored.block_numer;
         LichCreature.treasure = ResourceTypes.treasure_gamebot;
         ResourceTypes.treasure_gamebot._treasure_chance = 100;
         HenCreature = new CreatureType("Hen",CreatureBehavior._Neutral,10,1,3,1,Vector.<int>([ResourceTypes.resource_chiken._id,ResourceTypes.resource_feather._id,ResourceTypes.resource_feather._id]));
         HenCreature.sound_move_ = sound_move_hen;
         HenCreature.sound_die_ = sound_die_hen;
         HenCreature.sound_vloume = 0.2;
         HenCreature.prefered_block_number = BlockTypes.e_Grass.block_numer;
         HenCreature.house_animal = true;
         HenCreature.house_block_number = BlockTypes.i_coop.block_numer;
         HenCreature.house_resource_spawn = ResourceTypes.resource_egg;
         KrabCreature = new CreatureType("krab",CreatureBehavior._Defender,10,0.25,8,1,Vector.<int>([ResourceTypes.resource_krabMeat._id]));
         KrabCreature.animFPS = Settings.sprite_fps / 2;
         KrabCreature.prefered_block_number = BlockTypes.e_Sand.block_numer;
         WolfCreature = new CreatureType("wolf",CreatureBehavior._Monster,110,1,4,9,Vector.<int>([ResourceTypes.res_Wool._id,ResourceTypes.res_Wool._id,ResourceTypes.res_Meat._id]));
         WolfCreature._damageType = DamageType.FROST;
         WolfCreature._undergroundCreature = true;
         WolfCreature.sound_move_ = sound_move_wolf;
         WolfCreature.sound_die_ = sound_die_wolf;
         WolfCreature.sound_attack_ = sound_attack_wolf;
         WolfCreature.sound_vloume = 0.1;
         WolfCreature.prefered_block_number = BlockTypes.e_snow_ground.block_numer;
         YetiCreature = new CreatureType("yeti",CreatureBehavior._Monster,280,0.75,5,11,Vector.<int>([ResourceTypes.res_Wool._id,ResourceTypes.res_crystalBlue._id]),Vector.<int>([ResourceTypes.resource_eti_claw._id]));
         YetiCreature._damageType = DamageType.FROST;
         YetiCreature.ground_water_type = CreatureType._type_only_ground;
         YetiCreature._boss_creature = true;
         YetiCreature._undergroundCreature = true;
         YetiCreature._teleportates = false;
         YetiCreature._distanceAttack = false;
         YetiCreature._acolytes = new Vector.<CreatureType>();
         YetiCreature._acolytes.push(WolfCreature);
         YetiCreature._acolytes.push(WolfCreature);
         YetiCreature.sound_die_ = sound_die_yeti;
         YetiCreature.sound_move_ = sound_move_yeti;
         YetiCreature.sound_vloume = 0.3;
         YetiCreature.prefered_block_number = BlockTypes.e_snow_ground.block_numer;
         YetiCreature.treasure = ResourceTypes.treasure_addidbot;
         ResourceTypes.treasure_addidbot._treasure_chance = 80;
         WoodGoblin = new CreatureType("woodgoblin",CreatureBehavior._Defender,320,0.5,5,13,Vector.<int>([ResourceTypes.resource_old_wood._id,ResourceTypes.resource_old_wood._id,ResourceTypes.res_Branch._id,ResourceTypes.resource_leaf_forest._id]));
         WoodGoblin._damageType = DamageType.POISON;
         WoodGoblin._undergroundCreature = false;
         WoodGoblin.ground_water_type = CreatureType._type_ground_water;
         WoodGoblin.flying = false;
         WoodGoblin._regeneration = true;
         WoodGoblin._regeneration_value = 25;
         WoodGoblin._boss_creature = true;
         WoodGoblin._teleportates = true;
         WoodGoblin._distanceAttack = false;
         WoodGoblin.sprite_shift_y = -18;
         WoodGoblin._acolytes = new Vector.<CreatureType>();
         WoodGoblin._acolytes.push(MushroomCreature);
         WoodGoblin._acolytes.push(MushroomCreature);
         WoodGoblin.light = 4292647721;
         WoodGoblin.sound_die_ = sound_die_yeti;
         WoodGoblin.prefered_block_number = BlockTypes.e_Grass.block_numer;
         WoodGoblin.treasure = ResourceTypes.treasure_leaf;
         ResourceTypes.treasure_leaf._treasure_chance = 80;
         SpiderCreature = new CreatureType("spider",CreatureBehavior._Monster,100,0.75,5,9,Vector.<int>([ResourceTypes.resource_spider_part._id,ResourceTypes.resource_spider_silk._id]));
         SpiderCreature._damageType = DamageType.WEB;
         SpiderCreature._undergroundCreature = true;
         SpiderCreature.sound_move_ = sound_move_skeleton;
         SpiderCreature.sound_vloume = 0.1;
         SpiderCreature.prefered_block_number = BlockTypes.e_spider_ground.block_numer;
         QueenSpiderCreature = new CreatureType("queenspider",CreatureBehavior._Monster,400,1,5,14,Vector.<int>([ResourceTypes.resource_spider_part._id,ResourceTypes.res_Poison._id,ResourceTypes.resource_spider_silk._id]),Vector.<int>([ResourceTypes.resource_spider_web._id]));
         QueenSpiderCreature._damageType = DamageType.DARK;
         QueenSpiderCreature._undergroundCreature = true;
         QueenSpiderCreature.ground_water_type = CreatureType._type_only_ground;
         QueenSpiderCreature.flying = false;
         QueenSpiderCreature._boss_creature = true;
         QueenSpiderCreature._teleportates = true;
         QueenSpiderCreature._distanceAttack = true;
         QueenSpiderCreature._bulletType = BulletTypes._type_spider_web;
         QueenSpiderCreature.sprite_shift_y = -18;
         QueenSpiderCreature._acolytes = new Vector.<CreatureType>();
         QueenSpiderCreature._acolytes.push(SpiderCreature);
         QueenSpiderCreature._acolytes.push(SpiderCreature);
         QueenSpiderCreature.light = 4280919004;
         QueenSpiderCreature.sound_move_ = sound_move_skeleton;
         QueenSpiderCreature.prefered_block_number = BlockTypes.e_spider_ground.block_numer;
         QueenSpiderCreature.treasure = ResourceTypes.treasure_spider;
         ResourceTypes.treasure_spider._treasure_chance = 70;
         SwineCreature.can_be_pet = true;
         RabbitCreature.can_be_pet = true;
         HenCreature.can_be_pet = true;
         InsectCreature.ground_water_type = CreatureType._type_ground_water;
         InsectCreature.flying = true;
         InsectCreature.animFPS = Settings.sprite_fps * 3;
         TheFishGreenCreature.ground_water_type = CreatureType._type_only_water;
         TheFishGreenCreature.flying = false;
         TheFishSilverCreature.ground_water_type = CreatureType._type_only_water;
         TheFishSilverCreature.flying = false;
         inited = true;
      }
      
      public static function GetType(param1:int) : CreatureType
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(Types != null)
         {
            _loc2_ = int(Types.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               if(param1 == Types[int(_loc3_)].typeId)
               {
                  return Types[int(_loc3_)];
               }
               _loc3_++;
            }
         }
         return null;
      }
   }
}

