package ui.elements
{
   import starling.display.Sprite;
   
   public class NotificationsHolder extends Sprite
   {
      
      public static var _notification_answer:int = -1;
      
      private var _activeNotification:Notification;
      
      private var _notificationsList:Vector.<NotificationParams>;
      
      private var zoneBanner:ZonesBanner;
      
      private var _ShowZoneBanner:Boolean = false;
      
      public function NotificationsHolder()
      {
         super();
         this._notificationsList = new Vector.<NotificationParams>();
      }
      
      public function Add(param1:NotificationParams) : *
      {
         var _loc2_:int = int(this._notificationsList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._notificationsList[int(_loc3_)]._text == param1._text)
            {
               return;
            }
            _loc3_++;
         }
         this._notificationsList.push(param1);
      }
      
      private function CreateNewNotification(param1:NotificationParams) : void
      {
         var _loc2_:Notification = new Notification(param1);
         _loc2_.alpha = 0.2;
         this._activeNotification = _loc2_;
         addChild(_loc2_);
      }
      
      public function Destroy() : void
      {
         var _loc1_:int = 0;
         if(this.zoneBanner != null)
         {
            this.zoneBanner.Destroy();
            this.zoneBanner = null;
         }
         if(this._activeNotification != null)
         {
            this._activeNotification.Destroy();
            this._activeNotification.dispose();
            this._activeNotification = null;
         }
         while(_loc1_ < this._notificationsList.length)
         {
            this._notificationsList[_loc1_] = null;
            _loc1_++;
         }
         this._notificationsList = null;
         if(parent != null)
         {
            removeFromParent(true);
         }
      }
      
      public function Update(param1:Number) : void
      {
         var _loc2_:NotificationParams = null;
         if(this._activeNotification != null)
         {
            if(this._activeNotification.time_exist > this._activeNotification.time_max)
            {
               this._activeNotification.alpha -= param1 * 2;
            }
            else
            {
               if(this._activeNotification.alpha < 1)
               {
                  this._activeNotification.alpha += param1 * 2;
                  if(this._activeNotification.alpha > 1)
                  {
                     this._activeNotification.alpha = 1;
                  }
               }
               this._activeNotification.time_exist += param1;
               if(this._activeNotification.progressBar != null)
               {
                  this._activeNotification.progressBar.SetProgress(this._activeNotification.time_exist,this._activeNotification.time_max);
               }
            }
            if(this._activeNotification.alpha < 0.05)
            {
               this._activeNotification.Destroy();
               this._activeNotification = null;
               return;
            }
         }
         else if(this._notificationsList != null && this._notificationsList.length > 0)
         {
            _loc2_ = this._notificationsList.pop();
            this.CreateNewNotification(_loc2_);
         }
         if(this._ShowZoneBanner)
         {
            if(this.zoneBanner == null)
            {
               this.zoneBanner = new ZonesBanner();
               this.zoneBanner.alpha = 0;
               addChild(this.zoneBanner);
            }
            if(this.zoneBanner.alpha < 1)
            {
               this.zoneBanner.alpha += param1 * 2;
            }
            if(this.zoneBanner != null && this.zoneBanner.alpha > 0.9)
            {
               this.zoneBanner.Update(param1);
            }
         }
         else if(this.zoneBanner != null)
         {
            this.zoneBanner.alpha -= param1 * 2;
            if(this.zoneBanner.alpha == 0)
            {
               this.zoneBanner.Destroy();
               this.zoneBanner = null;
            }
         }
      }
      
      public function ShowZoneBanner() : void
      {
         this._ShowZoneBanner = true;
      }
      
      public function HideZoneBanner() : Boolean
      {
         var _loc1_:Boolean = false;
         if(this._ShowZoneBanner)
         {
            this._ShowZoneBanner = false;
            return this.zoneBanner.GetResult();
         }
         return false;
      }
   }
}

