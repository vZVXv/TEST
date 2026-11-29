package world.Managers
{
   import starling.core.Starling;
   import starling.events.Event;
   import system.Events.DateTimeData;
   import system.Events.Events;
   import system.musicState;
   
   public class MusicChooser extends Manager
   {
      
      private static var _state:musicState;
      
      private var dayMusicFrom:int = 6;
      
      private var nightMusicFrom:int = 21;
      
      private var currentHour:int = 12;
      
      public function MusicChooser()
      {
         super();
         _state = musicState.NORMAL_DAY;
         this.playDayMusic();
         Starling.current.stage.addEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
      }
      
      public function Destroy() : void
      {
         Starling.current.stage.removeEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
      }
      
      private function OnDateTimeChanged(param1:Event, param2:DateTimeData) : *
      {
         this.currentHour = param2._hour;
         this.ChooseState();
      }
      
      override public function Update(param1:Number) : void
      {
      }
      
      private function ChooseState() : void
      {
         if(_state == musicState.NORMAL_DAY)
         {
            if(this.currentHour > this.nightMusicFrom || this.currentHour < this.dayMusicFrom)
            {
               this.playNightMusic();
            }
         }
         else if(_state == musicState.NORMAL_NIGHT)
         {
            if(this.currentHour < this.nightMusicFrom && this.currentHour > this.dayMusicFrom)
            {
               this.playDayMusic();
            }
         }
         else if(_state == musicState.UNKNOW)
         {
            if(this.currentHour > this.nightMusicFrom || this.currentHour < this.dayMusicFrom)
            {
               this.playNightMusic();
            }
            else
            {
               this.playDayMusic();
            }
         }
      }
      
      public function playDayMusic() : void
      {
         Game.SoundManager.playMusicDay();
         _state = musicState.NORMAL_DAY;
      }
      
      public function playNightMusic() : void
      {
         Game.SoundManager.playMusicNight();
         _state = musicState.NORMAL_NIGHT;
      }
   }
}

