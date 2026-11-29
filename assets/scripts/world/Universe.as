package world
{
   import flash.geom.Point;
   import flash.utils.getTimer;
   import objects.GameObject;
   import objects.blocks.Block;
   import objects.blocks.BlockTypes;
   import objects.blocks.Doors;
   import objects.blocks.Fences;
   import objects.blocks.Tile;
   import objects.chests.chestsHolder;
   import objects.creatures.AborigineCreature;
   import objects.creatures.CreatureAttackPoint;
   import objects.creatures.CreatureBase;
   import objects.creatures.CreatureType;
   import objects.creatures.CreatureTypes;
   import objects.creatures.DamageType;
   import objects.creatures.FishCreature;
   import objects.creatures.HeroCreature;
   import objects.resources.Craft;
   import objects.resources.CraftReceipt;
   import objects.resources.EquipmentProperties;
   import objects.resources.EquipmentResultProprty;
   import objects.resources.ResourceBase;
   import objects.resources.ResourceEffect;
   import objects.resources.ResourceGroup;
   import objects.resources.ResourceType;
   import objects.resources.ResourceTypes;
   import objects.resources.ToolType;
   import purchases.Purchases;
   import purchases.purchaseType;
   import starling.core.Starling;
   import starling.display.Sprite;
   import starling.events.Event;
   import system.Events.*;
   import system.Rndm;
   import system.SaveGame.HeroSave;
   import system.SaveGame.Save;
   import system.SaveGame.Saver;
   import ui.game_ui;
   import ui.inventory;
   import ui.mainMenu;
   import visual.Effects.Bullet.BulletTypes;
   import visual.Render;
   import world.Managers.*;
   
   public class Universe extends Sprite
   {
      
      public static var chests:chestsHolder;
      
      public static var _inventory:inventory;
      
      public static var heroData:HeroSave;
      
      public static var instance:Universe;
      
      public static var gameSaveVersion:int = -1;
      
      public static var _BUILD_MODE:Boolean = false;
      
      private var worldMap:Map;
      
      private var graphics:Render;
      
      private var items:Items;
      
      private var effects:EffectsManager;
      
      private var creatures:Creatures;
      
      private var timeManager:TimeManager;
      
      private var bulletManager:BulletManager;
      
      private var blockWatchers:WatchersManager;
      
      private var food_effectManager:FoodEffectsManager;
      
      private var music:MusicChooser;
      
      public var objectives:TaskManager;
      
      public var weather:WeatherManager;
      
      public var Managers:Vector.<Manager>;
      
      public var UI:game_ui;
      
      public var gameSaveSlot:int = -1;
      
      public var isThereWasRain:Boolean = false;
      
      internal var blockBeginClickInfo:BlockClickInfo;
      
      internal var autoHit:Boolean = false;
      
      private var FishingCreature:FishCreature;
      
      private var HitCount:int = 0;
      
      private var LastHitPoint:Point = new Point(-1,-1);
      
      public function Universe(param1:int = 0, param2:Boolean = false, param3:int = -1)
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         super();
         instance = this;
         if(Settings._game_speed == 0)
         {
            Render._gameSpeed = 1;
            Settings.sprite_fps = 7;
         }
         else
         {
            Render._gameSpeed = 1.25;
            Settings.sprite_fps = 9;
         }
         this.gameSaveSlot = param3;
         Rndm.reset();
         if(param1 == 0)
         {
            Rndm.seed = uint(new Date().getMilliseconds());
         }
         else
         {
            Rndm.seed = param1;
         }
         var _loc4_:int = getTimer();
         this.worldMap = new Map();
         if(param2 == false)
         {
            this.worldMap.MakeNew(120,120);
         }
         this.items = new Items();
         this.creatures = new Creatures();
         if(param2 == false)
         {
            this.creatures.MakeNew();
         }
         this.effects = new EffectsManager();
         this.timeManager = new TimeManager();
         this.blockWatchers = new WatchersManager();
         _inventory = new inventory();
         chests = new chestsHolder();
         this.music = new MusicChooser();
         this.objectives = new TaskManager();
         this.objectives.MakeNewTaskList();
         this.weather = new WeatherManager();
         this.bulletManager = new BulletManager();
         ResourceTypes.ResetTreasures();
         if(param2)
         {
            this.LoadUniverse();
         }
         this.food_effectManager = new FoodEffectsManager(this.creatures.Hero as HeroCreature);
         this.graphics = new Render();
         Render.AddBlocks(Map._Map);
         addChild(this.graphics);
         this.graphics.scaleX = 1;
         this.graphics.scaleY = this.graphics.scaleX;
         Render.AddManager(this.creatures);
         Render.AddManager(this.items);
         Render.AddManager(this.effects);
         Render.AddManager(this.bulletManager);
         this.Managers = new Vector.<Manager>();
         this.Managers.push(this.creatures);
         this.Managers.push(this.weather);
         this.Managers.push(this.items);
         this.Managers.push(this.effects);
         this.Managers.push(this.timeManager);
         this.Managers.push(this.blockWatchers);
         this.Managers.push(this.food_effectManager);
         this.Managers.push(this.music);
         this.Managers.push(this.bulletManager);
         this.graphics.Start();
         this.graphics.SetView(this.creatures.Hero);
         addChild(this.weather);
         this.UI = new game_ui(_inventory);
         addChild(_inventory);
         addChild(this.UI);
         this.objectives.NotificateTaskChange(0);
         Starling.current.stage.addEventListener(Events.RENDER_UPDATE,this.UpdateWorld);
         Starling.current.stage.addEventListener(Events.TILE_UPDATE_REQUEST,this.OnUpdateTile);
         Starling.current.stage.addEventListener(Events.LIGHT_UPDATE_REQUEST,this.OnLightUpdateRequest);
         Starling.current.stage.addEventListener(Events.BLOCK_CLICK,this.OnBlockClick);
         Starling.current.stage.addEventListener(Events.BLOCK_BEGIN_CLICK,this.OnBlockBeginClick);
         Starling.current.stage.addEventListener(Events.WATCHER_ADD_REQUEST,this.OnWatcherAddRequest);
         Starling.current.stage.addEventListener(Events.HERO_HIT,this.OnHeroHit);
         Starling.current.stage.addEventListener(Events.BOOM,this.OnBoomInCell);
         Starling.current.stage.addEventListener(Events.HERO_MOVED,this.OnHeroMoved);
         Starling.current.stage.addEventListener(Events.BUTTON_END_TOUCH,this.OnButtonClick);
         Starling.current.stage.addEventListener(Events.SET_HERO_ITEM,this.OnSetItemRequest);
         Starling.current.stage.addEventListener(Events.HERO_LIGHT_CHANGED,this.OnHeroLightChaged);
         Starling.current.stage.addEventListener(Events.HERO_PULL_OFF_TOOL,this.OnHeroPullOfTool);
         Starling.current.stage.addEventListener(Events.FISHING_ANSWER,this.OnFishingAnswer);
         Starling.current.stage.addEventListener(Events.CREATURE_ATTACK,this.OnCreatureAttack);
         Starling.current.stage.addEventListener(Events.CREATURE_HITTED,this.OnCreatureHitted);
         Starling.current.stage.addEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
         Starling.current.stage.addEventListener(Events.DROP_INVENTORY_ITEM,this.OnDropInventoryItems);
         Starling.current.stage.addEventListener(Events.RESOURCE_EFFECT_ADD_REQUEST,this.OnResourceEffectRequest);
         Starling.current.stage.addEventListener(Events.USE_COMPASS,this.UseCompass);
         Starling.current.stage.addEventListener(Events.USE_MAP,this.UseMap);
         Starling.current.stage.addEventListener(Events.HEAL_ME,this.OnHealMe);
         if(Main.isIOS == false)
         {
            if(Purchases.GetOffered(purchaseType.StartKit) == 1)
            {
               if(Purchases.GetValue(purchaseType.StartKit) == 1)
               {
                  _inventory.Add(ResourceTypes.tool_Sword_obsidian,1,0,ResourceTypes.tool_Sword_obsidian._tool_durability);
                  _inventory.Add(ResourceTypes.equip_armor_iron,1);
                  _inventory.Add(ResourceTypes.res_Coal,10);
                  _inventory.Add(ResourceTypes.res_Torch,5);
                  _inventory.Add(ResourceTypes.res_Meat_cooked,5);
               }
            }
         }
         if(param2 == false)
         {
            if(WorldSettings.creatures_nightmare == 0 && WorldSettings.creatures_mosters == 0)
            {
               _loc8_ = int(Craft._AllReceipts.length);
               _loc9_ = 0;
               while(_loc9_ < _loc8_)
               {
                  Craft._AllReceipts[int(_loc9_)]._visible = true;
                  _loc9_++;
               }
            }
            else
            {
               Map.SetBottlesWithRecipes();
            }
            TimeManager.time_hour = 8;
            TimeManager.time_minute = 59;
            TimeManager.time_second = 59;
            this.UI.ShowSomeHelp();
         }
         this.timeManager.SendNotification();
         Render._paused = false;
         Render._paused_menu = false;
         if(this.creatures.Hero.Y > Map._Map.y_size / 2)
         {
            this.timeManager.SendNotification(TimeManager.NightTintColor);
            this.timeManager._preventUpdate = true;
         }
         (this.creatures.Hero as HeroCreature).ApplyHeroData(heroData);
         var _loc5_:int = int(this.creatures.FreePositionSearchTries.length);
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ += this.creatures.FreePositionSearchTries[int(_loc7_)];
            _loc7_++;
         }
         this.UI.LockToSleep("",true);
         if(this.weather != null)
         {
            this.weather._isUnderground = this._isUnderground;
            this.weather.ForceStopRain();
         }
      }
      
      public function get _isUnderground() : Boolean
      {
         if(this.creatures != null && this.creatures.Hero != null)
         {
            if(this.creatures.Hero.Y > Map._Map.y_size / 2)
            {
               return true;
            }
         }
         return false;
      }
      
      public function SaveUniverse() : void
      {
         if(Map._Map == null || this.creatures == null || _inventory == null)
         {
            return;
         }
         var _loc1_:Save = new Save();
         _loc1_._map = Map._Map;
         _loc1_._creatures = this.creatures.Save();
         _loc1_._items = _inventory.Save();
         _loc1_._watchers = this.blockWatchers.Save();
         _loc1_._recipes = _inventory._craft.Save();
         _loc1_._chests = chests.Save();
         _loc1_._heroData = heroData;
         var _loc2_:SomeManagersSave = new SomeManagersSave();
         _loc2_.TimeMinutes = TimeManager.time_minute;
         _loc2_.TimeHour = TimeManager.time_hour;
         _loc2_.objectives_ids = this.objectives.SaveTaskList();
         _loc2_.creatures_mosters = WorldSettings.creatures_mosters;
         _loc2_.creatures_neutral = WorldSettings.creatures_neutral;
         _loc2_.creatures_nightmare = WorldSettings.creatures_nightmare;
         if(this.creatures.Hero != null)
         {
            _loc2_.player_food = (this.creatures.Hero as HeroCreature)._food;
            _loc2_.player_health = (this.creatures.Hero as HeroCreature).HP;
         }
         _loc2_.starving_enabled = WorldSettings.starving_enabled;
         _loc1_._otherData = _loc2_;
         if(gameSaveVersion != 777)
         {
            gameSaveVersion = Main._version;
         }
         if(this.gameSaveSlot == -1)
         {
            this.gameSaveSlot = 900;
         }
         Saver.SaveGame(this.gameSaveSlot,_loc1_);
         Saver.UpdateSlot(this.gameSaveSlot,Main._version,"");
         Map.ReSpawnObjects();
      }
      
      public function LoadUniverse() : void
      {
         if(this.gameSaveSlot == -1)
         {
            this.gameSaveSlot = 900;
         }
         var _loc1_:Save = Saver.LoadGame(this.gameSaveSlot);
         this.worldMap.Load(_loc1_._map);
         this.creatures.Load(_loc1_._creatures);
         this.blockWatchers.Load(_loc1_._watchers);
         _inventory.Load(_loc1_._items);
         _inventory._craft.Load(_loc1_._recipes);
         chests.Load(_loc1_._chests);
         this.objectives.LoadTaskList(_loc1_._otherData.objectives_ids);
         heroData = _loc1_._heroData;
         TimeManager.time_hour = _loc1_._otherData.TimeHour;
         TimeManager.time_minute = _loc1_._otherData.TimeMinutes;
         WorldSettings.creatures_mosters = _loc1_._otherData.creatures_mosters;
         WorldSettings.creatures_neutral = _loc1_._otherData.creatures_neutral;
         WorldSettings.creatures_nightmare = _loc1_._otherData.creatures_nightmare;
         (this.creatures.Hero as HeroCreature)._food = _loc1_._otherData.player_food;
         (this.creatures.Hero as HeroCreature).HP = _loc1_._otherData.player_health;
         WorldSettings.starving_enabled = _loc1_._otherData.starving_enabled;
         this.creatures.MakeSpawn();
         (this.creatures.Hero as HeroCreature).ApplyHeroData(heroData);
      }
      
      public function Unload() : void
      {
         this.graphics.Unload();
         _inventory.Unload();
         this.UI.Unload();
         this.objectives.Destroy();
         this.creatures.Unload();
         this.items.Unload();
         this.effects.Unload();
         this.blockWatchers.Unload();
         this.food_effectManager.Unload();
         chests.Destroy();
         this.music.Destroy();
         this.weather.Destroy();
         this.bulletManager.Unload();
         removeChild(this.timeManager,true);
         removeChild(this.graphics);
         removeChild(_inventory);
         removeChild(this.UI);
         heroData = null;
         chests = null;
         this.objectives = null;
         this.timeManager = null;
         this.food_effectManager = null;
         this.blockWatchers = null;
         this.graphics = null;
         _inventory = null;
         this.UI = null;
         this.creatures = null;
         this.items = null;
         this.effects = null;
         this.weather = null;
         var _loc1_:int = 0;
         var _loc2_:int = int(this.Managers.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            this.Managers[int(_loc1_)] = null;
            _loc1_++;
         }
         this.Managers = null;
         Tile.ClearChache();
         removeEventListeners();
         Starling.current.stage.removeEventListeners();
         instance = null;
         Game.SoundManager.effectsGroup.stopAll();
         var _loc3_:mainMenu = new mainMenu(false);
         parent.addChild(_loc3_);
         if(parent != null)
         {
            removeFromParent(true);
         }
      }
      
      private function OnHealMe(param1:Event, param2:CreatureBase) : *
      {
         if(param2 == null || param2.killed || param2.KillMe || this.effects == null)
         {
            return;
         }
         param2.HP = Math.min(param2.HP + param2.Type._regeneration_value,param2.HP_max);
         if(param2._rendered)
         {
            this.effects.AddDamageEffect("+" + param2.Type._regeneration_value,param2.X,param2.Y,4287345699,false);
         }
      }
      
      private function UseMap(param1:Event) : *
      {
         if(this.creatures.Hero != null && this.creatures.Hero.killed == false && this.creatures.Hero.KillMe == false)
         {
            this.UI.ShowMap(this.creatures.Hero.X,this.creatures.Hero.Y);
            Game.SoundManager.play_open_book();
         }
      }
      
      private function UseCompass(param1:Event) : *
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(this.creatures.Hero != null && this.creatures.Hero.killed == false)
         {
            _loc2_ = int(Map._Map.block_numer.length);
            _loc3_ = Math.min(Map._Map.block_numer[0].length,_loc2_);
            _loc4_ = new Point(0,0);
            _loc5_ = 99999;
            _loc6_ = 99999;
            _loc7_ = 0;
            while(_loc7_ < _loc2_)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc3_)
               {
                  if(Map._Map.block_numer[int(_loc7_)][int(_loc8_)] == BlockTypes.i_Bed.block_numer || Map._Map.block_numer[int(_loc7_)][int(_loc8_)] == BlockTypes.i_Workbench.block_numer || Map._Map.block_numer[int(_loc7_)][int(_loc8_)] == BlockTypes.i_Anvil.block_numer)
                  {
                     _loc6_ = this.CalcDistance(this.creatures.Hero.X,this.creatures.Hero.Y,_loc7_,_loc8_);
                     if(_loc6_ < _loc5_)
                     {
                        _loc4_.x = _loc7_;
                        _loc4_.y = _loc8_;
                        _loc5_ = _loc6_;
                     }
                  }
                  _loc8_++;
               }
               _loc7_++;
            }
            if(_loc5_ != 99999)
            {
               this.UI.SetCompasArrow(this.creatures.Hero.X,this.creatures.Hero.Y,_loc4_.x,_loc4_.y);
            }
         }
      }
      
      private function CalcDistance(param1:int, param2:int, param3:int, param4:int) : Number
      {
         return Math.sqrt(Math.pow(param1 - param3,2) + Math.pow(param2 - param4,2));
      }
      
      private function OnFishingAnswer(param1:Event, param2:Boolean) : *
      {
         var _loc3_:int = 0;
         if(this.FishingCreature != null && param2 == true)
         {
            if(this.items != null && this.FishingCreature.Type.Resource != null)
            {
               _loc3_ = 0;
               while(_loc3_ < this.FishingCreature.Type.Resource.length)
               {
                  this.items.AddResource(this.FishingCreature.X,this.FishingCreature.Y,this.FishingCreature.Type.Resource[_loc3_],1,false,this.creatures.Hero.X,this.creatures.Hero.Y);
                  _loc3_++;
               }
            }
            if(ResourceTypes.CheckCanDropTreasure(ResourceTypes.treasure_duck))
            {
               this.items.AddResource(this.FishingCreature.X,this.FishingCreature.Y,ResourceTypes.treasure_duck._id,1,false,this.creatures.Hero.X,this.creatures.Hero.Y);
            }
         }
         this.FishingCreature.KillMe = true;
         this.FishingCreature = null;
      }
      
      private function OnLightUpdateRequest(param1:Event) : *
      {
         if(this.graphics != null)
         {
            this.graphics.UpdateLights();
         }
      }
      
      private function OnResourceEffectRequest(param1:Event, param2:ResourceEffect) : *
      {
         var _loc3_:CraftReceipt = null;
         if(param2._effectType == ResourceEffect._e_recipe)
         {
            _loc3_ = Craft.GetRandomUnknown();
            if(_loc3_ != null)
            {
               _loc3_._visible = true;
               this.UI.NotificateNewRecipe(_loc3_);
            }
            return;
         }
         if(this.food_effectManager != null)
         {
            this.food_effectManager.Add(param2);
         }
      }
      
      private function OnBoomInCell(param1:Event, param2:Point) : *
      {
         var _loc4_:int = 0;
         var _loc3_:int = param2.x - 1;
         while(_loc3_ <= param2.x + 1)
         {
            _loc4_ = param2.y - 1;
            while(_loc4_ <= param2.y + 1)
            {
               this.HeroHit({
                  "x":_loc3_,
                  "y":_loc4_
               },true);
               if(this.creatures.Hero != null)
               {
                  if(this.creatures.Hero.X == _loc3_ && this.creatures.Hero.Y == _loc4_)
                  {
                     this.creatures.SetDamage(this.creatures.Hero.X,this.creatures.Hero.Y,1000,DamageType.FIRE);
                  }
                  if(this.creatures.Hero.X_dest == _loc3_ && this.creatures.Hero.Y_dest == _loc4_)
                  {
                     this.creatures.SetDamage(this.creatures.Hero.X_dest,this.creatures.Hero.Y_dest,1000,DamageType.FIRE);
                  }
               }
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      private function OnDropInventoryItems(param1:Event, param2:DropInventoryItem) : *
      {
         if(this.items != null && this.creatures != null && this.creatures.Hero != null)
         {
            if(param2._throw == false)
            {
               this.items.AddResource(this.creatures.Hero.X,this.creatures.Hero.Y,param2._res_type._id,param2._count,true,param2._seed,this.creatures.Hero.X,this.creatures.Hero.Y,param2._durability);
            }
            else
            {
               this.items.AddResource(this.creatures.Hero.X,this.creatures.Hero.Y,param2._res_type._id,param2._count,false,param2._seed,-1,-1,param2._durability);
            }
         }
      }
      
      private function OnDateTimeChanged(param1:Event, param2:DateTimeData) : *
      {
         if(this.graphics != null && this.creatures.Hero != null && this.creatures.Hero.HP > 0)
         {
            this.graphics.ReTintObjects(param2._tintColor);
         }
         else if(param2._minute == 666)
         {
            this.graphics.ReTintObjects(param2._tintColor);
         }
         this.weather.Tint(param2._tintColor);
      }
      
      private function OnWatcherAddRequest(param1:Event, param2:WatcherAddRequest) : *
      {
         this.blockWatchers.AddWatcher(param2._X,param2._Y,param2._BLOCK_WATCHER);
      }
      
      private function OnUpdateTile(param1:Event, param2:TileUpdateRequest) : *
      {
         var _loc3_:Block = null;
         if(param2._BLOCK_TYPE_ID != -1)
         {
            _loc3_ = BlockTypes.GetBlockType(param2._BLOCK_TYPE_ID);
            Map._Map.SetBlock(param2._X,param2._Y,_loc3_);
         }
         this.graphics.UpdateTile(param2._X,param2._Y);
      }
      
      private function OnCreatureHitted(param1:Event, param2:GameObject) : *
      {
         if(this.effects != null)
         {
            this.effects.AddHitEffect("creature" + param2.X + ";" + param2.Y + Rndm.integer(0,30000),param2);
         }
      }
      
      private function OnCreatureAttack(param1:Event, param2:CreatureAttackPoint) : *
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(this.creatures != null)
         {
            _loc3_ = param2._damage.toString();
            _loc4_ = this.creatures.SetDamage(param2._X_attacked,param2._Y_attacked,param2._damage,param2._damage_type);
            if(_loc4_ != "")
            {
               _loc3_ = _loc4_;
            }
            if(_loc4_ == "none")
            {
               return;
            }
            Game.SoundManager.play_hit_creature();
            this.effects.AddDamageEffect(_loc3_,param2._X_attacked,param2._Y_attacked);
         }
      }
      
      private function OnSetItemRequest(param1:Event, param2:int) : *
      {
         if(_inventory.items_quick[param2] != null)
         {
            (this.creatures.Hero as HeroCreature).SetTool(_inventory.items_quick[param2]._res_type);
            (this.creatures.Hero as HeroCreature).SetHandPosition();
            if(_inventory.items_quick[param2]._res_type._rebuild_block >= 0)
            {
               this.effects.ItemCanBeBuild = true;
            }
            else
            {
               this.effects.ItemCanBeBuild = false;
            }
         }
      }
      
      private function OnHeroLightChaged(param1:Event, param2:uint) : *
      {
         this.creatures.Hero.Light = param2;
         dispatchEventWith(Events.LIGHT_UPDATE_REQUEST,true);
      }
      
      private function OnHeroPullOfTool(param1:Event, param2:Object) : *
      {
         (this.creatures.Hero as HeroCreature).SetTool(null);
      }
      
      private function OnButtonClick(param1:Event, param2:String) : *
      {
         var _loc3_:String = param2;
         switch(0)
         {
         }
      }
      
      private function UpdateWorld(param1:Event, param2:Number) : *
      {
         var _loc3_:int = 0;
         if(!Render._paused && !Render._paused_menu)
         {
            _loc3_ = 0;
            while(_loc3_ < this.Managers.length)
            {
               this.Managers[_loc3_].Update(param2);
               _loc3_++;
            }
            if(this.autoHit)
            {
               if(this.creatures.Hero != null && this.creatures.Hero.Attacking == false && this.blockBeginClickInfo != null)
               {
                  this.creatures.Hero.X_dest_long_path = this.blockBeginClickInfo.BLOCK_X_POS;
                  this.creatures.Hero.Y_dest_long_path = this.blockBeginClickInfo.BLOCK_Y_POS;
               }
            }
            if(this.items.CheckForCollection)
            {
               this.CheckItemsInCell(this.creatures.Hero.X,this.creatures.Hero.Y);
            }
         }
         this.UI.Update(param2);
      }
      
      private function OnHeroMoved(param1:Event, param2:Point) : *
      {
         this.CheckItemsInCell(param2.x,param2.y);
      }
      
      private function CheckItemsInCell(param1:int, param2:int) : void
      {
         var _loc3_:ResourceType = null;
         var _loc5_:Vector.<int> = null;
         var _loc6_:Number = NaN;
         var _loc7_:ResourceBase = null;
         if(this.creatures.Hero.HP <= 0)
         {
            return;
         }
         var _loc4_:Vector.<ResourceBase> = this.items.GetItems(param1,param2);
         if(_loc4_.length > 0)
         {
            _loc5_ = new Vector.<int>();
            Game.SoundManager.play_itemcollect();
            _loc6_ = 0;
            for each(_loc7_ in _loc4_)
            {
               if(_inventory.Add(_loc7_._res_type,_loc7_._count,_loc7_._seed,_loc7_._durability))
               {
                  _loc5_.push(_loc7_._id);
                  this.objectives.CheckItemCollect(_loc7_._res_type);
                  this.effects.AddResourcePickEffect("+" + _loc7_._count + " " + _loc7_._res_type._discription,_loc7_._res_type._texture,param1,param2,4294967295,_loc6_ / 2);
                  _loc6_++;
               }
            }
            this.items.CollectItems(_loc5_);
         }
      }
      
      private function getDoorBlockDirection(param1:int, param2:int) : int
      {
         if(Map._Map.walkable[int(param1 - 1)][int(param2)] == false && Map._Map.walkable[int(param1 + 1)][int(param2)] == false)
         {
            return 0;
         }
         if(Map._Map.walkable[int(param1)][int(param2 - 1)] == false && Map._Map.walkable[int(param1)][int(param2 + 1)] == false)
         {
            return 1;
         }
         return 2;
      }
      
      private function OnBlockBeginClick(param1:Event, param2:BlockClickInfo) : *
      {
         this.blockBeginClickInfo = param2;
         var _loc3_:int = param2.DISTANCE;
         var _loc4_:int = Map._Map.block_numer[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)];
         var _loc5_:Block = BlockTypes.GetBlockType(_loc4_);
         if(_loc5_.toolExtraDamage != ToolType.HAMMER)
         {
            if(Map._Map.walkable[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)] == false && Map._Map.block_numer[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)] != BlockTypes.e_Water.block_numer && Map._Map.block_numer[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)] != BlockTypes.e_Water_shadow_up.block_numer || this.creatures.CheckCellFree(param2.BLOCK_X_POS,param2.BLOCK_Y_POS) == false)
            {
               if(_loc3_ == 1 && (this.creatures.Hero.X - param2.BLOCK_X_POS == 0 || this.creatures.Hero.Y - param2.BLOCK_Y_POS == 0))
               {
                  this.autoHit = true;
                  return;
               }
            }
         }
         this.autoHit = false;
      }
      
      private function FindFreePosition(param1:int, param2:int) : Point
      {
         var _loc4_:* = undefined;
         var _loc3_:* = param1 + 1;
         while(_loc3_ >= param1 - 1)
         {
            _loc4_ = param2 + 1;
            while(_loc4_ >= param2 - 1)
            {
               if(!(_loc3_ - param1 != 0 && _loc4_ - param2 != 0))
               {
                  if(!(_loc3_ == param1 && _loc4_ == param2))
                  {
                     if(Map._Map.walkable[int(_loc3_)][int(_loc4_)] || Map._Map.block_numer[int(_loc3_)][int(_loc4_)] == BlockTypes.e_Water_shadow_up.block_numer || Map._Map.block_numer[int(_loc3_)][int(_loc4_)] == BlockTypes.e_Water.block_numer)
                     {
                        return new Point(_loc3_,_loc4_);
                     }
                  }
               }
               _loc4_--;
            }
            _loc3_--;
         }
         return new Point(param1,param2);
      }
      
      private function OnBlockClick(param1:Event, param2:BlockClickInfo) : *
      {
         var _loc12_:int = 0;
         var _loc13_:ResourceType = null;
         var _loc14_:CreatureType = null;
         var _loc15_:int = 0;
         var _loc16_:Point = null;
         var _loc17_:* = undefined;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:Block = null;
         var _loc21_:Block = null;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:Boolean = false;
         if(this.creatures.Hero != null && this.creatures.Hero.killed == false)
         {
            if(param2.BLOCK_X_POS > this.creatures.Hero.X)
            {
               this.creatures.Hero.MoveDirectionSelected = CreatureBase.PointRIGHT;
            }
            else if(param2.BLOCK_X_POS < this.creatures.Hero.X)
            {
               this.creatures.Hero.MoveDirectionSelected = CreatureBase.PointLEFT;
            }
            this.creatures.Hero.SelectSprites(true);
            this.autoHit = false;
            if(this.blockBeginClickInfo == null || this.blockBeginClickInfo.BLOCK_X_POS != param2.BLOCK_X_POS || this.blockBeginClickInfo.BLOCK_Y_POS != param2.BLOCK_Y_POS)
            {
               return;
            }
            var _loc3_:Boolean = false;
            if(_inventory.selected_quick >= 0 && this.creatures.CheckCellFree(param2.BLOCK_X_POS,param2.BLOCK_Y_POS) == false && this.creatures.Hero.Attacking == false && _inventory.items_quick[_inventory.selected_quick]._res_type._toolType == ToolType.BOW && param2.DISTANCE > 1 && Map._Map._MapDiscover[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)] > 0)
            {
               _loc3_ = true;
            }
            if(_loc3_)
            {
               _loc12_ = 0;
               _loc13_ = _inventory.GetBullet(true);
               if(_loc13_ == null)
               {
                  return;
               }
               _loc12_ += _inventory.items_quick[_inventory.selected_quick]._res_type._damage;
               _loc12_ = _loc12_ + _loc13_._damage;
               this.bulletManager.AddBullet(BulletTypes._type_arrow,this.creatures.Hero.X,this.creatures.Hero.Y,param2.BLOCK_X_POS,param2.BLOCK_Y_POS,BulletTypes._type_arrow._damageType,_loc12_);
               this.creatures.GetCreatureInCell(param2.BLOCK_X_POS,param2.BLOCK_Y_POS).Hit(0,this.creatures.Hero);
               this.creatures.Hero.Attacking = true;
               Game.SoundManager.play_arrow();
               return;
            }
            if(param2.TIME_HOLD > 400)
            {
               _BUILD_MODE = true;
            }
            else
            {
               _BUILD_MODE = false;
            }
            if(_BUILD_MODE && this.creatures.CheckCellFree(param2.BLOCK_X_POS,param2.BLOCK_Y_POS) == false)
            {
               return;
            }
            if(_BUILD_MODE && this.creatures.Hero != null && this.creatures.Hero.killed == false)
            {
               this.creatures.Hero.Attacking = true;
            }
            var _loc4_:int = Map._Map.block_numer[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)];
            if(_loc4_ == BlockTypes.i_Bed.block_numer || _loc4_ == BlockTypes.i_Bed_simple.block_numer)
            {
               if(param2.DISTANCE < 2)
               {
                  if(_inventory.selected_quick < 0 || _inventory.items_quick[_inventory.selected_quick]._res_type._toolType != ToolType.HAMMER)
                  {
                     if(TimeManager.time_hour > 21 || TimeManager.time_hour < 6)
                     {
                        this.UI.LockToSleep(lang.notifications[21]);
                     }
                     else
                     {
                        Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[19],lang.notifications[20],ResourceTypes.res_Bed._texture,"NoID"));
                     }
                  }
               }
            }
            var _loc5_:Block = BlockTypes.GetBlockType(_loc4_);
            var _loc6_:Boolean = false;
            var _loc7_:Boolean = false;
            var _loc8_:Boolean = false;
            var _loc9_:Boolean = false;
            var _loc10_:Boolean = false;
            if(_inventory.selected_quick >= 0)
            {
               if(_inventory.items_quick[_inventory.selected_quick]._res_type._toolType == ToolType.HOE)
               {
                  _loc6_ = true;
               }
               if(_inventory.items_quick[_inventory.selected_quick]._res_type._toolType == ToolType.SHOVEL)
               {
                  _loc7_ = true;
               }
               if(_inventory.items_quick[_inventory.selected_quick]._res_type._toolType == ToolType.HAMMER)
               {
                  _loc9_ = true;
               }
               if(_inventory.items_quick[_inventory.selected_quick]._res_type._toolType == ToolType.WATERCAN)
               {
                  _loc10_ = true;
               }
               if(_inventory.items_quick[_inventory.selected_quick]._res_type._spawn_creature_id >= 0)
               {
                  if(_loc5_.block_numer == _inventory.items_quick[_inventory.selected_quick]._res_type._rebuild_block)
                  {
                     _loc14_ = CreatureTypes.GetType(_inventory.items_quick[_inventory.selected_quick]._res_type._spawn_creature_id);
                     _loc15_ = Rndm.integer(0,10);
                     if(_loc14_ != null && _loc15_ > 6)
                     {
                        Creatures.SpawnMob(_loc14_);
                     }
                     _inventory.items_quick[_inventory.selected_quick].Remove();
                     Game.SoundManager.play_animalEat();
                     return;
                  }
                  _BUILD_MODE = false;
               }
            }
            if(_loc5_.block_numer == BlockTypes.e_underground_exit.block_numer && param2.DISTANCE < 2 && this.creatures.Hero.Running == false)
            {
               this.blockBeginClickInfo = null;
               this.creatures.Hero.SetPosition(param2.BLOCK_X_POS,param2.BLOCK_Y_POS - Map._Map.y_size / 2);
               this.autoHit = false;
               _loc16_ = this.FindFreePosition(param2.BLOCK_X_POS,param2.BLOCK_Y_POS - Map._Map.y_size / 2);
               this.creatures.Hero.X_dest_long_path = _loc16_.x;
               this.creatures.Hero.Y_dest_long_path = _loc16_.y;
               this.timeManager._preventUpdate = false;
               this.timeManager.SendNotification();
               if(this.isThereWasRain)
               {
                  this.weather.ForceStartRain();
               }
               this.weather._isUnderground = this._isUnderground;
               return;
            }
            var _loc11_:Block = Doors.GetChangeBlock(_loc5_);
            if(_loc11_ != null && param2.DISTANCE < 2 && _inventory._selectedTool != ToolType.HAMMER)
            {
               _loc17_ = Map._Map.block_numer_rebuild[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)];
               Map._Map.SetBlock(param2.BLOCK_X_POS,param2.BLOCK_Y_POS,_loc11_,_loc17_,true);
               this.graphics.UpdateTile(param2.BLOCK_X_POS,param2.BLOCK_Y_POS);
               Game.SoundManager.play_chest();
               return;
            }
            if(_loc11_ != null && _BUILD_MODE)
            {
               return;
            }
            if(_inventory.selected_quick >= 0 && (_inventory.items_quick[_inventory.selected_quick]._res_type._rebuild_block >= 0 || _loc6_ || _loc7_ || _loc8_ || _loc9_ || _loc10_) && _BUILD_MODE)
            {
               if(param2.DISTANCE < WorldSettings.build_distance_max)
               {
                  if(_inventory.items_quick[_inventory.selected_quick]._count < 1)
                  {
                     return;
                  }
                  _loc18_ = _inventory.items_quick[_inventory.selected_quick]._res_type._rebuild_block;
                  if(_loc7_)
                  {
                     if(param2.DISTANCE > 1)
                     {
                        if(_BUILD_MODE && this.creatures.Hero != null && this.creatures.Hero.killed == false)
                        {
                           this.creatures.Hero.Attacking = false;
                        }
                        return;
                     }
                     _loc22_ = -1;
                     _loc23_ = 0;
                     if(_loc4_ == BlockTypes.e_Grass.block_numer)
                     {
                        _loc22_ = BlockTypes.e_Ground.block_numer;
                        _loc23_ = ResourceTypes.res_grassDirt._id;
                     }
                     else if(_loc4_ == BlockTypes.e_Ground.block_numer)
                     {
                        _loc22_ = BlockTypes.e_Ground.block_numer;
                        _loc23_ = ResourceTypes.res_dirt._id;
                     }
                     else if(_loc4_ == BlockTypes.e_Sand.block_numer)
                     {
                        _loc22_ = BlockTypes.e_Sand.block_numer;
                        _loc23_ = ResourceTypes.res_Sand._id;
                     }
                     if(_loc22_ != -1)
                     {
                        this.items.AddResource(param2.BLOCK_X_POS,param2.BLOCK_Y_POS,_loc23_,1,true,0,this.creatures.Hero.X,this.creatures.Hero.Y);
                        if(_loc4_ != BlockTypes.e_Sand.block_numer)
                        {
                           if(Rndm.integer(0,10) > 6)
                           {
                              this.items.AddResource(param2.BLOCK_X_POS,param2.BLOCK_Y_POS,ResourceTypes.resource_worm._id,1,true,0,this.creatures.Hero.X,this.creatures.Hero.Y);
                           }
                        }
                        _inventory.ReduseItemdurability();
                        Game.SoundManager.play_blockBuild();
                        _loc18_ = _loc22_;
                     }
                     return;
                  }
                  if(_loc9_)
                  {
                     if(_loc5_.toolExtraDamage == ToolType.HAMMER)
                     {
                        this.HeroHit({
                           "x":param2.BLOCK_X_POS,
                           "y":param2.BLOCK_Y_POS
                        },false);
                     }
                     return;
                  }
                  if(_loc10_)
                  {
                     if(param2.DISTANCE > 1)
                     {
                        if(_BUILD_MODE && this.creatures.Hero != null && this.creatures.Hero.killed == false)
                        {
                           this.creatures.Hero.Attacking = false;
                        }
                        return;
                     }
                     if(_loc4_ == BlockTypes.e_Water.block_numer || _loc4_ == BlockTypes.e_Water_shadow_up.block_numer)
                     {
                        _inventory.items_quick[_inventory.selected_quick]._durability = _inventory.items_quick[_inventory.selected_quick]._res_type._tool_durability;
                        if(this.creatures.Hero != null)
                        {
                           this.effects.AddResourcePickEffect(lang.notifications[25],ResourceTypes.water_drop_texture,this.creatures.Hero.X,this.creatures.Hero.Y);
                        }
                        Game.SoundManager.play_step_water();
                     }
                     return;
                  }
                  if(_loc18_ == _loc4_)
                  {
                     return;
                  }
                  if(_loc18_ == BlockTypes.i_Soil.block_numer && (_loc4_ != BlockTypes.e_Ground.block_numer || param2.DISTANCE > 1))
                  {
                     return;
                  }
                  if((_loc18_ == BlockTypes.e_seeds_wheat.block_numer || _loc18_ == BlockTypes.e_seeds_carrot.block_numer || _loc18_ == BlockTypes.e_seeds_potato.block_numer || _loc18_ == BlockTypes.e_seeds_corn.block_numer || _loc18_ == BlockTypes.e_seeds_latuk.block_numer) && _loc4_ != BlockTypes.i_Soil.block_numer)
                  {
                     return;
                  }
                  _loc19_ = this.getDoorBlockDirection(param2.BLOCK_X_POS,param2.BLOCK_Y_POS);
                  _loc20_ = Doors.GetBuildBlock(_inventory.items_quick[_inventory.selected_quick]._res_type,_loc19_);
                  if(_loc20_ != null)
                  {
                     if(_loc19_ == 2)
                     {
                        return;
                     }
                     _loc18_ = _loc20_.block_numer;
                  }
                  _loc21_ = BlockTypes.GetBlockType(_loc18_);
                  if(_loc21_.isInWater == false && Map._Map.walkable[int(param2.BLOCK_X_POS)][int(param2.BLOCK_Y_POS)] == false)
                  {
                     return;
                  }
                  if(_loc21_.isInWater == false && (_loc4_ == BlockTypes.e_Water.block_numer || _loc4_ == BlockTypes.e_Water_shadow_up.block_numer))
                  {
                     return;
                  }
                  if(_loc21_.isInWater == true && (_loc4_ != BlockTypes.e_Water.block_numer && _loc4_ != BlockTypes.e_Water_shadow_up.block_numer))
                  {
                     return;
                  }
                  Map._Map.SetBlock(param2.BLOCK_X_POS,param2.BLOCK_Y_POS,_loc21_,_loc4_);
                  this.graphics.UpdateTile(param2.BLOCK_X_POS,param2.BLOCK_Y_POS);
                  this.objectives.CheckPlaceResourceBlock(_inventory.items_quick[_inventory.selected_quick]._res_type);
                  if(_loc6_)
                  {
                     _inventory.ReduseItemdurability();
                     _inventory.ReduseItemdurability();
                     _inventory.ReduseItemdurability();
                     _inventory.ReduseItemdurability();
                  }
                  else
                  {
                     _inventory.items_quick[_inventory.selected_quick].Remove();
                  }
                  if(_loc21_.block_numer == BlockTypes.i_Chest.block_numer || _loc21_.block_numer == BlockTypes.i_Barrel.block_numer || _loc21_.block_numer == BlockTypes.i_Box.block_numer || _loc21_.block_numer == BlockTypes.i_coop.block_numer)
                  {
                     _loc24_ = false;
                     if(_loc21_.block_numer == BlockTypes.i_coop.block_numer)
                     {
                        _loc24_ = true;
                     }
                     chests.AddChest(int(param2.BLOCK_X_POS),int(param2.BLOCK_Y_POS),20,_loc24_);
                  }
                  Game.SoundManager.play_blockBuild();
                  Fences.CheckBlock(_loc21_,int(param2.BLOCK_X_POS),int(param2.BLOCK_Y_POS));
               }
            }
            else
            {
               this.creatures.Hero.X_dest_long_path = param2.BLOCK_X_POS;
               this.creatures.Hero.Y_dest_long_path = param2.BLOCK_Y_POS;
            }
            return;
         }
      }
      
      private function OnHeroHit(param1:Event, param2:Object) : *
      {
         this.HeroHit(param2);
      }
      
      private function HeroHit(param1:Object, param2:Boolean = false) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:ResourceType = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:EquipmentResultProprty = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:Tile = null;
         var _loc15_:int = 0;
         var _loc16_:Block = null;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:Point = null;
         var _loc20_:int = 0;
         var _loc21_:* = undefined;
         var _loc22_:Vector.<ResourceGroup> = null;
         var _loc3_:CreatureBase = this.creatures.GetCreatureInCell(param1.x,param1.y);
         if(_loc3_ != null && _loc3_ is HeroCreature == false)
         {
            if(_loc3_.killed)
            {
               return;
            }
            _loc4_ = 4294967295;
            if(param2 == false)
            {
               if(_loc3_.Type.can_be_pet)
               {
                  if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type == ResourceTypes.res_animalfood)
                  {
                     _loc3_.FollowPlayer();
                     Game.SoundManager.play_animalEat();
                     return;
                  }
               }
               if(_loc3_ is AborigineCreature)
               {
                  if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type == ResourceTypes.res_SwamperMask && _inventory.items_quick[_inventory.selected_quick]._count > 0)
                  {
                     if(ResourceTypes.CheckCanDropTreasure(ResourceTypes.treasure_flashdrive))
                     {
                        this.items.AddResource(_loc3_.X,_loc3_.Y,ResourceTypes.treasure_flashdrive._id,1,false,this.creatures.Hero.X,this.creatures.Hero.Y);
                     }
                     _inventory.items_quick[_inventory.selected_quick].Remove();
                     _loc7_ = AborigineCreature.GetRandomItemTradeMask();
                     if(_loc7_ == null)
                     {
                        return;
                     }
                     this.items.AddResource(_loc3_.X,_loc3_.Y,_loc7_._id,1,true,0,this.creatures.Hero.X,this.creatures.Hero.Y);
                     Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[13],lang.notifications[14],ResourceTypes.res_SwamperMask._texture,"NoID"));
                     return;
                  }
                  if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type == ResourceTypes.res_Animal_skin && _inventory.items_quick[_inventory.selected_quick]._count > 0)
                  {
                     _inventory.items_quick[_inventory.selected_quick].Remove();
                     _loc7_ = AborigineCreature.GetRandomItemTradeSkin();
                     if(_loc7_ == null)
                     {
                        return;
                     }
                     this.items.AddResource(_loc3_.X,_loc3_.Y,_loc7_._id,1,true,0,this.creatures.Hero.X,this.creatures.Hero.Y);
                     Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[13],lang.notifications[14],ResourceTypes.res_Animal_skin._texture,"NoID"));
                     return;
                  }
                  if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type == ResourceTypes.res_book && _inventory.items_quick[_inventory.selected_quick]._count > 0)
                  {
                     _inventory.items_quick[_inventory.selected_quick].Remove();
                     _loc7_ = AborigineCreature.GetRandomItemTradeBook();
                     if(_loc7_ == null)
                     {
                        return;
                     }
                     this.items.AddResource(_loc3_.X,_loc3_.Y,_loc7_._id,1,true,0,this.creatures.Hero.X,this.creatures.Hero.Y);
                     Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[13],lang.notifications[14],ResourceTypes.res_book._texture,"NoID"));
                     return;
                  }
                  if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._count > 0 && _inventory.items_quick[_inventory.selected_quick]._res_type._toolType == ToolType.NOT_A_TOOL)
                  {
                     Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[22],lang.notifications[22],game_ui.atlas.getTexture("help_icon"),"NoID"));
                  }
               }
               if(_loc3_ is FishCreature)
               {
                  if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type == ResourceTypes.res_Fishingrod && _inventory.items_quick[_inventory.selected_quick]._count > 0)
                  {
                     this.FishingCreature = _loc3_ as FishCreature;
                     Starling.current.stage.dispatchEventWith(Events.FISHING_REQUEST,true);
                     return;
                  }
                  if(!(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type == ResourceTypes.tool_Spear_wood && _inventory.items_quick[_inventory.selected_quick]._count > 0))
                  {
                     Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[8],lang.notifications[9],ResourceTypes.res_Fishingrod._texture,"NoID"));
                     return;
                  }
                  _inventory.ReduseItemdurability();
                  _inventory.ReduseItemdurability();
               }
               _loc6_ = 1;
               if(_inventory._selectedTool == ToolType.NOT_A_TOOL || _inventory._selectedTool == ToolType.WATERCAN)
               {
                  _loc3_.Push();
                  _loc4_ = 4294967295;
                  Game.SoundManager.play_punch();
                  return;
               }
               if(_inventory._selectedTool == ToolType.SWORD)
               {
                  _loc6_ = _inventory._selectedToolDmg * 2;
                  _loc4_ = 4294901760;
                  _inventory.ReduseItemdurability();
               }
               else
               {
                  _loc6_ = _inventory._selectedToolDmg;
                  _inventory.ReduseItemdurability();
               }
            }
            else
            {
               _loc6_ = 100;
            }
            if(this.creatures.Hero._prop_overpower > 0)
            {
               _loc6_ += 2;
               --this.creatures.Hero._prop_overpower;
            }
            _loc5_ = "";
            if(inventory.equipment_properties != null)
            {
               _loc8_ = 0;
               _loc9_ = 0;
               for each(_loc10_ in inventory.equipment_properties.props)
               {
                  if(_loc10_._type._id == EquipmentProperties._critical_chance._id)
                  {
                     _loc9_ = _loc10_._value;
                  }
                  else if(_loc10_._type._id == EquipmentProperties._critical._id)
                  {
                     _loc8_ = _loc10_._value;
                  }
                  else if(_loc10_._type._id == EquipmentProperties._damage._id)
                  {
                     _loc6_ += _loc10_._value;
                  }
               }
               if(_loc9_ > 0)
               {
                  if(Rndm.integer(0,100) <= _loc9_)
                  {
                     _loc6_ += int(Math.floor(Number(_loc6_) * Number(_loc8_) / 100));
                     _loc5_ = lang.menu[75];
                  }
               }
            }
            Game.SoundManager.play_hit_creature();
            this.effects.AddDamageEffect(_loc6_.toString() + _loc5_,_loc3_.X,_loc3_.Y,_loc4_);
            _loc3_.Hit(_loc6_,this.creatures.Hero);
            if(_loc3_.HP < 1)
            {
               if(_loc3_.Type.Resource != null)
               {
                  _loc11_ = 0;
                  while(_loc11_ < _loc3_.Type.Resource.length)
                  {
                     this.items.AddResource(param1.x,param1.y,_loc3_.Type.Resource[_loc11_]);
                     _loc11_++;
                  }
               }
               if(_loc3_.Type.Resource_random != null)
               {
                  _loc12_ = int(_loc3_.Type.Resource_random.length);
                  _loc13_ = Rndm.integer(0,_loc12_);
                  this.items.AddResource(param1.x,param1.y,_loc3_.Type.Resource_random[_loc13_]);
               }
               if(_loc3_.Type.treasure != null)
               {
                  if(ResourceTypes.CheckCanDropTreasure(_loc3_.Type.treasure))
                  {
                     this.items.AddResource(_loc3_.X,_loc3_.Y,_loc3_.Type.treasure._id,1,false);
                  }
               }
               Starling.current.stage.dispatchEventWith(Events.CREATURE_KILLED,true,_loc3_.Type);
            }
         }
         else
         {
            _loc14_ = this.graphics.getTile(param1.x,param1.y);
            if(_loc14_ == null)
            {
               return;
            }
            _loc15_ = Map._Map.block_numer[int(param1.x)][int(param1.y)];
            _loc16_ = BlockTypes.GetBlockType(_loc15_);
            if(_loc16_.block_numer == BlockTypes.e_underground_enter_roped.block_numer)
            {
               this.autoHit = false;
               this.blockBeginClickInfo = null;
               this.creatures.Hero.SetPosition(param1.x,param1.y + Map._Map.y_size / 2);
               _loc19_ = this.FindFreePosition(param1.x,param1.y + Map._Map.y_size / 2);
               this.creatures.Hero.X_dest_long_path = _loc19_.x;
               this.creatures.Hero.Y_dest_long_path = _loc19_.y;
               this.timeManager.SendNotification(TimeManager.NightTintColor);
               this.timeManager._preventUpdate = true;
               this.isThereWasRain = WeatherManager._rainEnable;
               this.weather.ForceStopRain();
               this.weather._isUnderground = this._isUnderground;
               return;
            }
            if(_loc16_.block_numer == BlockTypes.e_Water_deep.block_numer)
            {
               return;
            }
            if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type._toolType == ToolType.WATERCAN)
            {
               if(this.blockWatchers.Check(param1.x,param1.y))
               {
                  if(_inventory.items_quick[_inventory.selected_quick]._durability >= 0)
                  {
                     if(this.blockWatchers.FillWithWater(param1.x,param1.y))
                     {
                        this.effects.AddResourcePickEffect("",ResourceTypes.water_drop_texture,param1.x,param1.y,16777215,0,true);
                        Game.SoundManager.play_step_water();
                        _inventory.ReduseItemdurability();
                        return;
                     }
                  }
               }
            }
            if(_inventory.selected_quick >= 0 && _inventory.items_quick[_inventory.selected_quick]._res_type._id == ResourceTypes.res_Rope._id && _loc16_.block_numer == BlockTypes.e_underground_enter.block_numer)
            {
               if(Map._Map.walkable[int(param1.x)][int(param1.y + Map._Map.y_size / 2)] || Map._Map.block_numer[int(param1.x)][int(param1.y + Map._Map.y_size / 2)] == BlockTypes.e_Water.block_numer || Map._Map.block_numer[int(param1.x)][int(param1.y + Map._Map.y_size / 2)] == BlockTypes.e_Water_shadow_up.block_numer)
               {
                  Map._Map.SetBlock(param1.x,param1.y,BlockTypes.e_underground_enter_roped,Map._Map.block_numer_rebuild[int(param1.x)][int(param1.y)]);
                  Map._Map.SetBlock(param1.x,param1.y + Map._Map.y_size / 2,BlockTypes.e_underground_exit,Map._Map.block_numer_rebuild[int(param1.x)][int(param1.y + Map._Map.y_size / 2)]);
                  this.graphics.UpdateTile(param1.x,param1.y);
                  Game.SoundManager.play_blockBuild();
                  _inventory.items_quick[_inventory.selected_quick].Remove();
               }
               else
               {
                  Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[23],lang.notifications[23],ResourceTypes.res_Rope._texture,"NoID"));
               }
               return;
            }
            if(_loc16_.block_numer == BlockTypes.e_underground_enter.block_numer)
            {
               Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[27],lang.notifications[27],ResourceTypes.res_Rope._texture,"NoID"));
               return;
            }
            _loc17_ = chests.CheckChestInCell(param1.x,param1.y);
            if(!(this.LastHitPoint.x == param1.x && this.LastHitPoint.y == param1.y))
            {
               this.HitCount = 0;
               this.LastHitPoint.x = param1.x;
               this.LastHitPoint.y = param1.y;
            }
            if(_inventory._selectedTool != ToolType.HAMMER && param2 == false)
            {
               if(_loc17_ >= 0)
               {
                  chests.SetActiveChest(param1.x,param1.y);
                  Game.SoundManager.play_chest();
                  if(this.UI != null)
                  {
                     this.UI.OpenChestInventory(chests);
                  }
                  this.autoHit = false;
                  return;
               }
               if(_loc16_ == BlockTypes.i_Workbench)
               {
                  if(_inventory != null)
                  {
                     _inventory._craftMode = Craft._mode_workbench;
                  }
                  if(this.UI != null)
                  {
                     this.UI.OpenInventory();
                  }
                  this.autoHit = false;
                  return;
               }
               if(_loc16_ == BlockTypes.i_Stove)
               {
                  if(_inventory != null)
                  {
                     _inventory._craftMode = Craft._mode_stove;
                  }
                  if(this.UI != null)
                  {
                     this.UI.OpenInventory();
                  }
                  this.autoHit = false;
                  return;
               }
               if(_loc16_ == BlockTypes.i_Anvil)
               {
                  if(_inventory != null)
                  {
                     _inventory._craftMode = Craft._mode_anvil;
                  }
                  if(this.UI != null)
                  {
                     this.UI.OpenInventory();
                  }
                  this.autoHit = false;
                  return;
               }
               if(_loc16_ == BlockTypes.i_CampfireStones)
               {
                  if(_inventory != null)
                  {
                     _inventory._craftMode = Craft._mode_camp;
                  }
                  if(this.UI != null)
                  {
                     this.UI.OpenInventory();
                  }
                  this.autoHit = false;
                  return;
               }
               if(_loc16_ == BlockTypes.i_Alchemytable)
               {
                  if(_inventory != null)
                  {
                     _inventory._craftMode = Craft._mode_alchemy;
                  }
                  if(this.UI != null)
                  {
                     this.UI.OpenInventory();
                  }
                  this.autoHit = false;
                  return;
               }
            }
            if(_loc17_ >= 0 && param2 == false)
            {
               if(chests.CheckChestIsEmpty(_loc17_) == false)
               {
                  return;
               }
            }
            _loc18_ = 0;
            if(this.creatures.Hero._prop_overpower > 0)
            {
               _loc18_ = 2;
               --this.creatures.Hero._prop_overpower;
            }
            if(_inventory._selectedTool == ToolType.WATERCAN)
            {
               _loc18_ = -99999;
            }
            if(_loc16_.minDamageToBreak <= _inventory._selectedToolDmg + _loc18_ || param2)
            {
               if(_loc16_.toolExtraDamage == ToolType.PICKAXE)
               {
                  Game.SoundManager.play_dig_stone();
               }
               else if(_loc16_.toolExtraDamage == ToolType.AXE)
               {
                  Game.SoundManager.play_dig_wood();
               }
               else if(_loc16_.toolExtraDamage == ToolType.HAMMER)
               {
                  Game.SoundManager.play_dig_wood();
               }
               else if(_loc16_.toolExtraDamage == ToolType.NOT_A_TOOL)
               {
                  Game.SoundManager.play_dig_wood();
               }
               else if(_loc16_.toolExtraDamage == ToolType.SHOVEL)
               {
                  Game.SoundManager.play_dig_sand();
               }
               this.effects.AddHitEffect("tile" + param1.x + ";" + param1.y,_loc14_);
               if(param2 == false)
               {
                  if(_inventory._selectedTool != ToolType.HAMMER && _loc16_.toolExtraDamage == ToolType.HAMMER)
                  {
                     return;
                  }
                  if(_loc16_.toolExtraDamage == _inventory._selectedTool)
                  {
                     this.HitCount += _inventory._selectedToolDmg * 2 + _loc18_;
                     this.effects.AddDamageEffect(String(_inventory._selectedToolDmg * 2 + _loc18_),param1.x,param1.y,4292804608);
                  }
                  else
                  {
                     this.HitCount += Math.max(_inventory._selectedToolDmg - 1 + _loc18_,1);
                     this.effects.AddDamageEffect(String(Math.max(_inventory._selectedToolDmg - 1 + _loc18_,1)),param1.x,param1.y,4294967295);
                     if(_loc16_.toolExtraDamage != ToolType.NOT_A_TOOL)
                     {
                        _inventory.ReduseItemdurability();
                        _inventory.ReduseItemdurability();
                     }
                  }
               }
               if(this.HitCount > _loc16_.solidity || param2)
               {
                  _loc20_ = Map._Map.BreakBlock(param1.x,param1.y);
                  this.blockWatchers.CheckAndDelete(param1.x,param1.y);
                  this.graphics.UpdateTile(param1.x,param1.y);
                  for each(_loc21_ in _loc16_.resource)
                  {
                     this.items.AddResource(param1.x,param1.y,_loc21_._id,_loc21_._count);
                  }
                  if(_loc16_.treasure != null)
                  {
                     if(ResourceTypes.CheckCanDropTreasure(_loc16_.treasure))
                     {
                        this.items.AddResource(param1.x,param1.y,_loc16_.treasure._id,1,false);
                     }
                  }
                  if(_loc16_.resource.length > 0)
                  {
                     this.effects.AddBreakEffect(param1.x,param1.y,_loc16_.resource[0]._id);
                  }
                  this.HitCount = 0;
                  if(_loc17_ >= 0)
                  {
                     chests.RemoveChest(_loc17_);
                  }
                  if(_loc16_.block_numer == BlockTypes.e_BeeHive.block_numer)
                  {
                     this.creatures.AddCreature(CreatureTypes.InsectCreature,param1.x,param1.y,this.creatures.Hero);
                  }
                  if(_loc16_.block_numer == BlockTypes.i_GiftBox1.block_numer)
                  {
                     _loc22_ = BlockTypes.GetGiftBox1Resources();
                     if(_loc22_ != null)
                     {
                        for each(_loc21_ in _loc22_)
                        {
                           this.items.AddResource(param1.x,param1.y,_loc21_._id,_loc21_._count);
                        }
                     }
                  }
                  if(_loc16_.block_numer == BlockTypes.e_DarkChestUnderground.block_numer)
                  {
                     _loc22_ = BlockTypes.GetUndergroundChestRes();
                     if(_loc22_ != null)
                     {
                        for each(_loc21_ in _loc22_)
                        {
                           this.items.AddResource(param1.x,param1.y,_loc21_._id,_loc21_._count);
                        }
                     }
                  }
               }
               _inventory.ReduseItemdurability();
            }
            else
            {
               Game.SoundManager.play_canthit();
               this.effects.AddHitEffect("tile" + param1.x + ";" + param1.y,_loc14_,16777215);
               this.effects.AddDamageEffect("0",param1.x,param1.y,4280059572);
            }
         }
      }
   }
}

