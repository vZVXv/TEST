package ru.antkarlov.utils
{
   import flash.system.System;
   import objects.creatures.CreatureTypes;
   import objects.resources.ResourceTypes;
   import world.Managers.Creatures;
   import world.Managers.TaskManager;
   import world.Managers.TimeManager;
   import world.Managers.WeatherManager;
   import world.Universe;
   
   public class ConsoleMethods
   {
      
      public static var trace:Function = Console.getInstance().trace;
      
      public function ConsoleMethods()
      {
         super();
      }
      
      public static function GC() : void
      {
         System.gc();
         Console.getInstance().trace("GC is running now!",Console.DATA);
      }
      
      public static function TaskComplete(param1:Array) : void
      {
         if(param1.length != 1)
         {
            Console.getInstance().trace("Check parameters count",Console.ERROR);
            return;
         }
         if(Game.instance == null)
         {
            return;
         }
         var _loc2_:int = int(param1[0]);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            TaskManager.SetTaskCompletedGlobal(_loc3_);
            _loc3_++;
         }
      }
      
      public static function itemlist() : void
      {
         if(ResourceTypes.AllResourceTypes == null)
         {
            Console.getInstance().trace("Start the game first",Console.ERROR);
            return;
         }
         var _loc1_:int = int(ResourceTypes.AllResourceTypes.length);
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = ResourceTypes.AllResourceTypes[_loc3_]._id + " - " + ResourceTypes.AllResourceTypes[_loc3_]._sprite;
            Console.getInstance().trace(_loc2_,Console.DATA);
            _loc3_++;
         }
      }
      
      public static function Unload() : void
      {
         if(Universe.instance == null)
         {
            return;
         }
         Universe.instance.Unload();
      }
      
      public static function Time(param1:Array) : void
      {
         if(param1.length != 1)
         {
            Console.getInstance().trace("Check parameters count",Console.ERROR);
            return;
         }
         if(Game.instance == null)
         {
            return;
         }
         var _loc2_:int = int(param1[0]);
         TimeManager.SetTime(_loc2_);
      }
      
      public static function rain(param1:Array) : void
      {
         if(param1.length != 1)
         {
            Console.getInstance().trace("Check parameters count",Console.ERROR);
            return;
         }
         if(Game.instance == null)
         {
            return;
         }
         var _loc2_:int = int(param1[0]);
         if(_loc2_ == 1)
         {
            WeatherManager.StartRain();
         }
         else if(_loc2_ == 0)
         {
            WeatherManager.StopRain();
         }
      }
      
      public static function MobList() : void
      {
         if(CreatureTypes.Types == null)
         {
            Console.getInstance().trace("Start the game first",Console.ERROR);
            return;
         }
         var _loc1_:int = int(CreatureTypes.Types.length);
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = CreatureTypes.Types[_loc3_].typeId + " - " + CreatureTypes.Types[_loc3_].atlas_name;
            Console.getInstance().trace(_loc2_,Console.DATA);
            _loc3_++;
         }
      }
      
      public static function SpawnMob(param1:Array) : void
      {
         if(param1.length != 1)
         {
            Console.getInstance().trace("Check parameters count",Console.ERROR);
            return;
         }
         if(CreatureTypes.Types == null)
         {
            Console.getInstance().trace("Start the game first",Console.ERROR);
            return;
         }
         var _loc2_:int = int(param1[0]);
         var _loc3_:* = int(CreatureTypes.Types.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(CreatureTypes.Types[_loc4_].typeId == _loc2_)
            {
               Creatures.SpawnMob(CreatureTypes.Types[_loc4_]);
               _loc3_--;
               return;
            }
            _loc4_++;
         }
         Console.getInstance().trace("No such creature type id found",Console.ERROR);
      }
      
      public static function New() : void
      {
         if(Game.instance == null)
         {
            return;
         }
         Game.instance.StartGame();
      }
      
      public static function Save() : void
      {
         if(Universe.instance == null)
         {
            return;
         }
         Universe.instance.SaveUniverse();
      }
      
      public static function Load() : void
      {
         if(Universe.instance != null)
         {
            return;
         }
         Game.instance.LoadGame();
      }
      
      public static function addItem(param1:Array) : void
      {
         if(param1.length < 2)
         {
            Console.getInstance().trace("Check parameters count",Console.ERROR);
            return;
         }
         var _loc2_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc4_:* = ResourceTypes.GetResourceType(_loc2_);
         if(Universe._inventory.Add(_loc4_,_loc3_,0,_loc4_._tool_durability) == false)
         {
            Console.getInstance().trace("Inventory is full",Console.RESULT);
         }
         Console.getInstance().trace("Check your inventory!",Console.RESULT);
      }
      
      public static function fademode(param1:Array) : void
      {
         if(param1.length < 1)
         {
            Console.getInstance().trace("Check parameters count",Console.ERROR);
            return;
         }
         var _loc2_:String = param1[0];
         switch(_loc2_)
         {
            case "0":
               Settings._tilesFade = 0;
               Console.getInstance().trace("Fade mode off",Console.RESULT);
               break;
            case "1":
               Settings._tilesFade = 1;
               Console.getInstance().trace("Fade mode on",Console.RESULT);
         }
      }
   }
}

