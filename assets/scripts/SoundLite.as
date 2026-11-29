package
{
   import objects.creatures.CreatureTypes;
   import starling.display.Sprite;
   import system.Rndm;
   import treefortress.sound.SoundAS;
   import treefortress.sound.SoundManager;
   
   public class SoundLite extends Sprite
   {
      
      public var volume_music:Number = 1;
      
      public var volume_effects:Number = 1;
      
      public var musicGroup:SoundManager;
      
      public var effectsGroup:SoundManager;
      
      private var _Music_Day_Group:Vector.<String>;
      
      private var _Music_Night_Group:Vector.<String>;
      
      private var _Music_Menu_Group:Vector.<String>;
      
      private var _Effects_StoneStep:Vector.<String>;
      
      private var _Effects_WoodStep:Vector.<String>;
      
      private var _Effects_SandStep:Vector.<String>;
      
      private var _Effects_GrassStep:Vector.<String>;
      
      private var _Effects_WaterStep:Vector.<String>;
      
      private var _Effects_SnowStep:Vector.<String>;
      
      private var _Effects_StoneDig:Vector.<String>;
      
      private var _Effects_WoodDig:Vector.<String>;
      
      private var _Effects_SandDig:Vector.<String>;
      
      private var _Effects_Hit:Vector.<String>;
      
      private var _effects_menuClick:String = "menuClick";
      
      private var _effects_book:String = "book";
      
      private var _effects_chest:String = "chest";
      
      private var _effects_success:String = "success";
      
      private var _effects_fail:String = "fail";
      
      private var _effects_canthit:String = "canthit";
      
      private var _effects_punch:String = "punch";
      
      private var _effects_boom:String = "boom";
      
      private var _effects_blockBuild:String = "blockBuild";
      
      private var _effects_itemcollect:String = "itemcollect";
      
      private var _effects_footStep:String = "footStep";
      
      private var _effects_animalEat:String = "animalEat";
      
      private var _effects_rain:String = "rain";
      
      private var _effects_inventory:String = "inventory";
      
      private var _effects_quickItem:String = "quickItem";
      
      private var _effects_teleport:String = "teleport";
      
      private var _effects_fireball:String = "fireball";
      
      private var _effects_arrow:String = "arrow";
      
      public function SoundLite()
      {
         super();
         this.MakeMusic();
         this.MakeEffects();
      }
      
      private function MakeMusic() : void
      {
         var _loc1_:String = null;
         this._Music_Day_Group = new Vector.<String>();
         this._Music_Day_Group.push("music_day1");
         this._Music_Day_Group.push("music_day2");
         this._Music_Day_Group.push("music_day3");
         this._Music_Day_Group.push("music_day4");
         this._Music_Night_Group = new Vector.<String>();
         this._Music_Night_Group.push("music_night1");
         this._Music_Night_Group.push("music_night2");
         this._Music_Night_Group.push("music_night3");
         this._Music_Night_Group.push("music_night4");
         this._Music_Menu_Group = new Vector.<String>();
         this._Music_Menu_Group.push("music_menu");
         this._Music_Menu_Group.push("music_menu2");
         this.musicGroup = SoundAS.group("music");
         for each(_loc1_ in this._Music_Day_Group)
         {
            this.musicGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         for each(_loc1_ in this._Music_Night_Group)
         {
            this.musicGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         for each(_loc1_ in this._Music_Menu_Group)
         {
            this.musicGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
      }
      
      private function MakeEffects() : void
      {
         var _loc1_:String = null;
         this.effectsGroup = SoundAS.group("effects");
         this._Effects_StoneDig = new Vector.<String>();
         this._Effects_StoneDig.push("stone1");
         this._Effects_StoneDig.push("stone2");
         for each(_loc1_ in this._Effects_StoneDig)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_WoodDig = new Vector.<String>();
         this._Effects_WoodDig.push("wood1");
         this._Effects_WoodDig.push("wood2");
         this._Effects_WoodDig.push("wood3");
         for each(_loc1_ in this._Effects_WoodDig)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_SandDig = new Vector.<String>();
         this._Effects_SandDig.push("sand1");
         this._Effects_SandDig.push("sand2");
         this._Effects_SandDig.push("sand3");
         for each(_loc1_ in this._Effects_SandDig)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_Hit = new Vector.<String>();
         this._Effects_Hit.push("hurtflesh1");
         this._Effects_Hit.push("hurtflesh2");
         this._Effects_Hit.push("hurtflesh3");
         for each(_loc1_ in this._Effects_Hit)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_StoneStep = new Vector.<String>();
         this._Effects_StoneStep.push("stoneStep1");
         this._Effects_StoneStep.push("stoneStep2");
         this._Effects_StoneStep.push("stoneStep3");
         for each(_loc1_ in this._Effects_StoneStep)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_WoodStep = new Vector.<String>();
         this._Effects_WoodStep.push("woodStep1");
         this._Effects_WoodStep.push("woodStep2");
         this._Effects_WoodStep.push("woodStep3");
         for each(_loc1_ in this._Effects_WoodStep)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_SandStep = new Vector.<String>();
         this._Effects_SandStep.push("sandStep1");
         this._Effects_SandStep.push("sandStep2");
         this._Effects_SandStep.push("sandStep3");
         for each(_loc1_ in this._Effects_SandStep)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_GrassStep = new Vector.<String>();
         this._Effects_GrassStep.push("grassStep1");
         this._Effects_GrassStep.push("grassStep2");
         this._Effects_GrassStep.push("grassStep3");
         for each(_loc1_ in this._Effects_GrassStep)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_WaterStep = new Vector.<String>();
         this._Effects_WaterStep.push("waterStep1");
         this._Effects_WaterStep.push("waterStep2");
         for each(_loc1_ in this._Effects_WaterStep)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this._Effects_SnowStep = new Vector.<String>();
         this._Effects_SnowStep.push("snowStep1");
         this._Effects_SnowStep.push("snowStep2");
         this._Effects_SnowStep.push("snowStep3");
         for each(_loc1_ in this._Effects_SnowStep)
         {
            this.effectsGroup.addSound(_loc1_,Game.AM.getSound(_loc1_));
         }
         this.effectsGroup.addSound(this._effects_menuClick,Game.AM.getSound(this._effects_menuClick));
         this.effectsGroup.addSound(this._effects_book,Game.AM.getSound(this._effects_book));
         this.effectsGroup.addSound(this._effects_success,Game.AM.getSound(this._effects_success));
         this.effectsGroup.addSound(this._effects_fail,Game.AM.getSound(this._effects_fail));
         this.effectsGroup.addSound(this._effects_canthit,Game.AM.getSound(this._effects_canthit));
         this.effectsGroup.addSound(this._effects_itemcollect,Game.AM.getSound(this._effects_itemcollect));
         this.effectsGroup.addSound(this._effects_footStep,Game.AM.getSound(this._effects_footStep));
         this.effectsGroup.addSound(this._effects_rain,Game.AM.getSound(this._effects_rain));
         this.effectsGroup.addSound(this._effects_blockBuild,Game.AM.getSound(this._effects_blockBuild));
         this.effectsGroup.addSound(this._effects_punch,Game.AM.getSound(this._effects_punch));
         this.effectsGroup.addSound(this._effects_animalEat,Game.AM.getSound(this._effects_animalEat));
         this.effectsGroup.addSound(this._effects_boom,Game.AM.getSound(this._effects_boom));
         this.effectsGroup.addSound(this._effects_chest,Game.AM.getSound(this._effects_chest));
         this.effectsGroup.addSound(this._effects_inventory,Game.AM.getSound(this._effects_inventory));
         this.effectsGroup.addSound(this._effects_quickItem,Game.AM.getSound(this._effects_quickItem));
         this.effectsGroup.addSound(this._effects_teleport,Game.AM.getSound(this._effects_teleport));
         this.effectsGroup.addSound(this._effects_fireball,Game.AM.getSound(this._effects_fireball));
         this.effectsGroup.addSound(this._effects_arrow,Game.AM.getSound(this._effects_arrow));
         this.effectsGroup.addSound(CreatureTypes.sound_move_rabbit,Game.AM.getSound(CreatureTypes.sound_move_rabbit));
         this.effectsGroup.addSound(CreatureTypes.sound_move_pig,Game.AM.getSound(CreatureTypes.sound_move_pig));
         this.effectsGroup.addSound(CreatureTypes.sound_damage_pig,Game.AM.getSound(CreatureTypes.sound_damage_pig));
         this.effectsGroup.addSound(CreatureTypes.sound_move_swamper,Game.AM.getSound(CreatureTypes.sound_move_swamper));
         this.effectsGroup.addSound(CreatureTypes.sound_move_skeleton,Game.AM.getSound(CreatureTypes.sound_move_skeleton));
         this.effectsGroup.addSound(CreatureTypes.sound_move_bat,Game.AM.getSound(CreatureTypes.sound_move_bat));
         this.effectsGroup.addSound(CreatureTypes.sound_die_bat,Game.AM.getSound(CreatureTypes.sound_die_bat));
         this.effectsGroup.addSound(CreatureTypes.sound_die_lich,Game.AM.getSound(CreatureTypes.sound_die_lich));
         this.effectsGroup.addSound(CreatureTypes.sound_attack_wolf,Game.AM.getSound(CreatureTypes.sound_attack_wolf));
         this.effectsGroup.addSound(CreatureTypes.sound_die_wolf,Game.AM.getSound(CreatureTypes.sound_die_wolf));
         this.effectsGroup.addSound(CreatureTypes.sound_move_wolf,Game.AM.getSound(CreatureTypes.sound_move_wolf));
         this.effectsGroup.addSound(CreatureTypes.sound_die_hen,Game.AM.getSound(CreatureTypes.sound_die_hen));
         this.effectsGroup.addSound(CreatureTypes.sound_move_hen,Game.AM.getSound(CreatureTypes.sound_move_hen));
         this.effectsGroup.addSound(CreatureTypes.sound_move_fish,Game.AM.getSound(CreatureTypes.sound_move_fish));
         this.effectsGroup.addSound(CreatureTypes.sound_move_yeti,Game.AM.getSound(CreatureTypes.sound_move_yeti));
         this.effectsGroup.addSound(CreatureTypes.sound_die_yeti,Game.AM.getSound(CreatureTypes.sound_die_yeti));
      }
      
      public function GetRandomSound(param1:Vector.<String>) : String
      {
         return param1[int(Rndm.integer(0,param1.length))];
      }
      
      public function playMusicMenu() : void
      {
         this.musicGroup.stopAll();
         this.musicGroup.playLoop(this.GetRandomSound(this._Music_Menu_Group),this.volume_music * 0.5);
      }
      
      public function playMusicDay() : void
      {
         this.musicGroup.stopAll();
         this.musicGroup.playLoop(this.GetRandomSound(this._Music_Day_Group),this.volume_music * 0.5);
      }
      
      public function playMusicNight() : void
      {
         this.musicGroup.stopAll();
         this.musicGroup.playLoop(this.GetRandomSound(this._Music_Night_Group),this.volume_music * 0.8);
      }
      
      public function playMusicBattle() : void
      {
         this.musicGroup.stopAll();
         this.musicGroup.playLoop(this.GetRandomSound(this._Music_Night_Group),this.volume_music);
      }
      
      public function play_step_stone() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_StoneStep),this.volume_effects * 0.1);
      }
      
      public function play_step_wood() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_WoodStep),this.volume_effects * 0.1);
      }
      
      public function play_step_water() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_WaterStep),this.volume_effects * 0.07);
      }
      
      public function play_step_grass() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_GrassStep),this.volume_effects * 0.3);
      }
      
      public function play_step_sand() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_SandStep),this.volume_effects * 0.05);
      }
      
      public function play_step_snow() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_SnowStep),this.volume_effects * 0.3);
      }
      
      public function play_dig_stone() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_StoneDig),this.volume_effects);
      }
      
      public function play_dig_wood() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_WoodDig),this.volume_effects);
      }
      
      public function play_dig_sand() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_SandDig),this.volume_effects);
      }
      
      public function play_canthit() : void
      {
         this.effectsGroup.playFx(this._effects_canthit,this.volume_effects);
      }
      
      public function play_punch() : void
      {
         this.effectsGroup.playFx(this._effects_punch,this.volume_effects);
      }
      
      public function play_hit_creature() : void
      {
         this.effectsGroup.playFx(this.GetRandomSound(this._Effects_Hit),this.volume_effects * 0.4);
      }
      
      public function play_boom() : void
      {
         this.effectsGroup.playFx(this._effects_boom,this.volume_effects * 0.5);
      }
      
      public function play_chest() : void
      {
         this.effectsGroup.playFx(this._effects_chest,this.volume_effects * 0.5);
      }
      
      public function play_inventory() : void
      {
         this.effectsGroup.playFx(this._effects_inventory,this.volume_effects * 0.5);
      }
      
      public function play_quickItem() : void
      {
         this.effectsGroup.playFx(this._effects_inventory,this.volume_effects * 0.3);
      }
      
      public function playSoundID(param1:String, param2:Number) : void
      {
         this.effectsGroup.playFx(param1,this.volume_effects * param2);
      }
      
      public function play_animalEat() : void
      {
         this.effectsGroup.playFx(this._effects_animalEat,this.volume_effects);
      }
      
      public function play_blockBuild() : void
      {
         this.effectsGroup.playFx(this._effects_blockBuild,this.volume_effects);
      }
      
      public function play_itemcollect() : void
      {
         this.effectsGroup.playFx(this._effects_itemcollect,this.volume_effects);
      }
      
      public function play_menuClick() : void
      {
         this.effectsGroup.playFx(this._effects_menuClick,this.volume_effects);
      }
      
      public function play_open_book() : void
      {
         this.effectsGroup.playFx(this._effects_book,this.volume_effects);
      }
      
      public function play_result_fail() : void
      {
         this.effectsGroup.playFx(this._effects_fail,this.volume_effects);
      }
      
      public function play_result_success() : void
      {
         this.effectsGroup.playFx(this._effects_success,this.volume_effects);
      }
      
      public function play_footStep() : void
      {
         this.effectsGroup.playFx(this._effects_footStep,this.volume_effects);
      }
      
      public function play_teleport() : void
      {
         this.effectsGroup.playFx(this._effects_teleport,this.volume_effects * 1.5);
      }
      
      public function play_fireball() : void
      {
         this.effectsGroup.playFx(this._effects_fireball,this.volume_effects * 1.5);
      }
      
      public function play_arrow() : void
      {
         this.effectsGroup.playFx(this._effects_arrow,this.volume_effects * 1.5);
      }
      
      public function play_RAIN() : void
      {
         this.effectsGroup.fadeFrom(this._effects_rain,0,this.volume_effects,5000);
         this.effectsGroup.playLoop(this._effects_rain);
      }
      
      public function stop_RAIN() : void
      {
         this.effectsGroup.fadeTo(this._effects_rain,0,15000);
      }
   }
}

