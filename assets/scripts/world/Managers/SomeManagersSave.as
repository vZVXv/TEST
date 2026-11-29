package world.Managers
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class SomeManagersSave implements IExternalizable
   {
      
      public var objectives_ids:Vector.<int>;
      
      public var TimeHour:int;
      
      public var TimeMinutes:int;
      
      public var creatures_neutral:int = 0;
      
      public var creatures_mosters:int = 0;
      
      public var creatures_nightmare:int = 0;
      
      public var player_food:Number = 0;
      
      public var player_health:Number = 0;
      
      public var starving_enabled:int = 0;
      
      public function SomeManagersSave()
      {
         super();
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeObject(this.objectives_ids);
         param1.writeInt(this.TimeHour);
         param1.writeInt(this.TimeMinutes);
         param1.writeInt(this.creatures_neutral);
         param1.writeInt(this.creatures_mosters);
         param1.writeInt(this.creatures_nightmare);
         param1.writeDouble(this.player_food);
         param1.writeDouble(this.player_health);
         param1.writeInt(this.starving_enabled);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this.objectives_ids = param1.readObject();
         this.TimeHour = param1.readInt();
         this.TimeMinutes = param1.readInt();
         this.creatures_neutral = param1.readInt();
         this.creatures_mosters = param1.readInt();
         this.creatures_nightmare = param1.readInt();
         this.player_food = param1.readDouble();
         this.player_health = param1.readDouble();
         this.starving_enabled = param1.readInt();
      }
   }
}

