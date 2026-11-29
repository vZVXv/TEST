package system.SaveGame
{
   import flash.net.SharedObject;
   import flash.net.registerClassAlias;
   import objects.blocks.BlockArray;
   import objects.blockwatchers.BlockWatchersSave;
   import objects.chests.chestSave;
   import objects.chests.chestsSave;
   import objects.creatures.CreatureSave;
   import objects.resources.RecipesSave;
   import objects.resources.ResourceTypes;
   import ui.inventorySave;
   import world.Managers.SomeManagersSave;
   
   public class Saver
   {
      
      public static var Slots:Vector.<SaveSlot>;
      
      private static var _slots_save_name:String = "pixelterra_slots";
      
      private static var _game_save_name:String = "pixelterra_save_";
      
      public function Saver()
      {
         super();
         Slots = new Vector.<SaveSlot>();
      }
      
      public static function UpdateSlot(param1:int, param2:int, param3:String = "") : void
      {
         var _loc4_:SharedObject = SharedObject.getLocal(_slots_save_name);
         _loc4_.data["VERSIONS"][param1] = param2;
         _loc4_.flush();
      }
      
      public static function GetSlots() : void
      {
         var _loc2_:int = 0;
         var _loc3_:SharedObject = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:SaveSlot = null;
         Slots = new Vector.<SaveSlot>();
         var _loc1_:SharedObject = SharedObject.getLocal(_slots_save_name);
         if(_loc1_.data.hasOwnProperty("VERSIONS") == false)
         {
            _loc1_.clear();
            _loc2_ = 0;
            while(_loc2_ < 10)
            {
               try
               {
                  _loc3_ = SharedObject.getLocal(_game_save_name + _loc2_);
                  _loc3_.clear();
                  _loc3_.flush();
               }
               catch(err:Error)
               {
               }
               _loc2_++;
            }
         }
         if(_loc1_.data.hasOwnProperty("DATES"))
         {
            _loc4_ = _loc1_.data["DATES"].concat();
            _loc5_ = _loc1_.data["NAMES"].concat();
            _loc6_ = _loc1_.data["SEEDS"].concat();
            _loc7_ = _loc1_.data["SAVE_PATHS"].concat();
            _loc8_ = _loc1_.data["VERSIONS"].concat();
            _loc9_ = 0;
            _loc10_ = int(_loc4_.length);
            _loc9_ = 0;
            while(_loc9_ < _loc10_)
            {
               _loc11_ = new SaveSlot(_loc7_[_loc9_],_loc5_[_loc9_],_loc4_[_loc9_],_loc6_[_loc9_],_loc8_[_loc9_]);
               Slots.push(_loc11_);
               _loc9_++;
            }
         }
      }
      
      public static function GetSlot(param1:int) : SaveSlot
      {
         GetSlots();
         var _loc2_:int = 0;
         while(_loc2_ < Saver.Slots.length)
         {
            if(Saver.Slots[_loc2_]._save_slot == param1)
            {
               return Saver.Slots[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public static function DeleteSlot(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SharedObject = SharedObject.getLocal(_slots_save_name);
         if(_loc2_.data.hasOwnProperty("SAVE_PATHS"))
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.data["SAVE_PATHS"].length)
            {
               if(_loc2_.data["SAVE_PATHS"][_loc3_] == param1)
               {
                  _loc2_.data["DATES"].splice(_loc3_,1);
                  _loc2_.data["NAMES"].splice(_loc3_,1);
                  _loc2_.data["SEEDS"].splice(_loc3_,1);
                  _loc2_.data["SAVE_PATHS"].splice(_loc3_,1);
                  _loc2_.data["VERSIONS"].splice(_loc3_,1);
                  GetSlots();
                  _loc2_.flush();
                  return;
               }
               _loc3_++;
            }
         }
      }
      
      public static function SaveSlots() : void
      {
         var _loc1_:SharedObject = SharedObject.getLocal(_slots_save_name);
         var _loc2_:int = 0;
         var _loc3_:int = int(Slots.length);
         var _loc4_:Array = new Array();
         var _loc5_:Array = new Array();
         var _loc6_:Array = new Array();
         var _loc7_:Array = new Array();
         var _loc8_:Array = new Array();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_.push(Slots[_loc2_]._date);
            _loc5_.push(Slots[_loc2_]._name);
            _loc6_.push(Slots[_loc2_]._seed);
            _loc7_.push(Slots[_loc2_]._save_slot);
            _loc8_.push(Slots[_loc2_]._version);
            _loc2_++;
         }
         _loc1_.data["DATES"] = _loc4_;
         _loc1_.data["NAMES"] = _loc5_;
         _loc1_.data["SEEDS"] = _loc6_;
         _loc1_.data["SAVE_PATHS"] = _loc7_;
         _loc1_.data["VERSIONS"] = _loc8_;
         _loc1_.flush();
      }
      
      public static function SaveGame(param1:int, param2:Save) : void
      {
         registerClassAlias("BlockArray",BlockArray);
         registerClassAlias("CreatureSave",CreatureSave);
         registerClassAlias("inventorySave",inventorySave);
         registerClassAlias("BlockWatchersSave",BlockWatchersSave);
         registerClassAlias("RecipesSave",RecipesSave);
         registerClassAlias("ChestSave",chestSave);
         registerClassAlias("ChestsSave",chestsSave);
         registerClassAlias("SomeManagersSave",SomeManagersSave);
         registerClassAlias("HeroSave",HeroSave);
         var _loc3_:SharedObject = SharedObject.getLocal(_game_save_name + param1);
         _loc3_.clear();
         _loc3_.data["MAP"] = param2._map;
         _loc3_.data["CREATURES"] = param2._creatures;
         _loc3_.data["ITEMS"] = param2._items;
         _loc3_.data["WATCHERS"] = param2._watchers;
         _loc3_.data["RECIPES"] = param2._recipes;
         _loc3_.data["CHESTS"] = param2._chests;
         _loc3_.data["OTHER"] = param2._otherData;
         _loc3_.data["HERO"] = param2._heroData;
         _loc3_.data["MAP_DISCOVER"] = param2._map._MapDiscover;
         _loc3_.data["TREASURES"] = ResourceTypes.SaveTreasures();
         _loc3_.flush();
      }
      
      public static function LoadGame(param1:int) : Save
      {
         var _loc4_:int = 0;
         registerClassAlias("BlockArray",BlockArray);
         registerClassAlias("CreatureSave",CreatureSave);
         registerClassAlias("inventorySave",inventorySave);
         registerClassAlias("BlockWatchersSave",BlockWatchersSave);
         registerClassAlias("RecipesSave",RecipesSave);
         registerClassAlias("ChestSave",chestSave);
         registerClassAlias("ChestsSave",chestsSave);
         registerClassAlias("SomeManagersSave",SomeManagersSave);
         registerClassAlias("HeroSave",HeroSave);
         registerClassAlias("MapDiscover",Vector.<Vector.<int>> as Class);
         var _loc2_:SharedObject = SharedObject.getLocal(_game_save_name + param1);
         var _loc3_:Save = new Save();
         _loc3_._map = _loc2_.data["MAP"] as BlockArray;
         _loc3_._creatures = _loc2_.data["CREATURES"] as CreatureSave;
         _loc3_._items = _loc2_.data["ITEMS"] as inventorySave;
         _loc3_._watchers = _loc2_.data["WATCHERS"] as BlockWatchersSave;
         _loc3_._recipes = _loc2_.data["RECIPES"] as RecipesSave;
         _loc3_._chests = _loc2_.data["CHESTS"] as chestsSave;
         _loc3_._otherData = _loc2_.data["OTHER"] as SomeManagersSave;
         if(_loc2_.data.hasOwnProperty("HERO"))
         {
            _loc3_._heroData = _loc2_.data["HERO"] as HeroSave;
         }
         else
         {
            _loc3_._heroData = new HeroSave();
         }
         _loc3_._map.MakeNewDiscover();
         if(_loc2_.data.hasOwnProperty("MAP_DISCOVER"))
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_._map._MapDiscover.length)
            {
               _loc3_._map._MapDiscover[int(_loc4_)] = (_loc2_.data["MAP_DISCOVER"] as Vector.<Object>)[_loc4_] as Vector.<uint>;
               if(_loc3_._map._MapDiscover[int(_loc4_)] == null)
               {
                  _loc3_._map.MakeNewDiscover();
                  break;
               }
               _loc4_++;
            }
         }
         if(_loc2_.data.hasOwnProperty("TREASURES"))
         {
            ResourceTypes.LoadTreasures(_loc2_.data["TREASURES"] as Vector.<int>);
         }
         return _loc3_;
      }
   }
}

