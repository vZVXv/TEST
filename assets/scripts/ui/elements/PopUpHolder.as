package ui.elements
{
   import starling.display.Sprite;
   
   public class PopUpHolder extends Sprite
   {
      
      private var popups:Vector.<PopUp>;
      
      internal var i:int;
      
      internal var l:int;
      
      internal var tempPopUp:PopUp;
      
      public function PopUpHolder()
      {
         super();
         this.popups = new Vector.<PopUp>();
      }
      
      public function Add(param1:int, param2:int, param3:int, param4:String, param5:Number = 1.5) : *
      {
         this.CloaseAll();
         var _loc6_:PopUp = new PopUp(param1,param2,param3,param4);
         _loc6_.time_max = param5;
         this.popups.push(_loc6_);
         addChild(_loc6_);
      }
      
      public function Destroy() : void
      {
         this.l = this.popups.length;
         if(this.l > 0)
         {
            this.i = 0;
            while(this.i < this.l)
            {
               this.tempPopUp = this.popups[this.i];
               if(this.tempPopUp != null)
               {
                  this.popups.splice(this.i,1);
                  this.tempPopUp.Destroy();
                  this.tempPopUp = null;
               }
               ++this.i;
            }
         }
         this.popups = null;
         if(parent != null)
         {
            removeFromParent(true);
         }
      }
      
      public function CloaseAll() : void
      {
         this.l = this.popups.length;
         if(this.l > 0)
         {
            this.i = 0;
            while(this.i < this.l)
            {
               this.tempPopUp = this.popups[this.i];
               if(this.tempPopUp != null)
               {
                  this.tempPopUp.time_exist += 500;
               }
               ++this.i;
            }
         }
      }
      
      public function Update(param1:Number) : void
      {
         this.l = this.popups.length;
         if(this.l > 0)
         {
            this.i = 0;
            while(this.i < this.l)
            {
               this.tempPopUp = this.popups[this.i];
               if(this.tempPopUp != null)
               {
                  if(this.tempPopUp.time_exist > this.tempPopUp.time_max)
                  {
                     this.tempPopUp.alpha -= param1 * 2;
                  }
                  else
                  {
                     this.tempPopUp.time_exist += param1;
                  }
                  if(this.tempPopUp.alpha < 0.05)
                  {
                     this.popups.splice(this.i,1);
                     this.tempPopUp.Destroy();
                     this.tempPopUp = null;
                     break;
                  }
               }
               ++this.i;
            }
         }
      }
   }
}

