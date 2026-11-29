package system.SaveGame
{
   public class SaveSlot
   {
      
      public var _name:String = "";
      
      public var _date:String = "01.01.1976 00:00";
      
      public var _seed:String = "0";
      
      public var _save_slot:int = 0;
      
      public var _version:int = 1000000;
      
      public function SaveSlot(param1:int, param2:String, param3:String, param4:String, param5:int)
      {
         super();
         this._save_slot = param1;
         this._name = param2;
         this._date = param3;
         this._seed = param4;
         this._version = param5;
      }
   }
}

