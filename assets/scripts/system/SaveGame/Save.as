package system.SaveGame
{
   import objects.blocks.BlockArray;
   import objects.blockwatchers.BlockWatchersSave;
   import objects.chests.chestsSave;
   import objects.creatures.CreatureSave;
   import objects.resources.RecipesSave;
   import ui.inventorySave;
   import world.Managers.SomeManagersSave;
   
   public class Save
   {
      
      public var _map:BlockArray;
      
      public var _creatures:CreatureSave;
      
      public var _items:inventorySave;
      
      public var _watchers:BlockWatchersSave;
      
      public var _recipes:RecipesSave;
      
      public var _chests:chestsSave;
      
      public var _otherData:SomeManagersSave;
      
      public var _heroData:HeroSave;
      
      public function Save()
      {
         super();
      }
   }
}

