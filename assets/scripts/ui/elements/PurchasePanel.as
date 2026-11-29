package ui.elements
{
   import flash.net.SharedObject;
   import flash.net.registerClassAlias;
   import purchases.Purchases;
   import purchases.PurchasesSave;
   import purchases.purchaseType;
   import starling.core.Starling;
   import starling.display.Sprite;
   import starling.events.Event;
   import system.Events.*;
   import visual.screen;
   
   public class PurchasePanel extends Sprite
   {
      
      public var _discription:purchaseDiscription;
      
      public var _purchases:Vector.<purchaseObject>;
      
      public var _buttons:Vector.<button>;
      
      private var PurchasesObj:Purchases;
      
      internal var selected_purchase:int = -1;
      
      private var purchasesSaveName:String = "PixelTerraPurchasesSave";
      
      public function PurchasePanel(param1:Vector.<purchaseObject>, param2:int, param3:int)
      {
         var _loc5_:button = null;
         super();
         this.PurchasesObj = new Purchases();
         this.LoadPurchases();
         this._discription = new purchaseDiscription(screen.width / 2,param3 - screen.width / 2);
         this._discription.x = screen.width / 2;
         this._purchases = param1;
         addChild(this._discription);
         var _loc4_:int = int(this._purchases.length);
         this._buttons = new Vector.<button>();
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = new button(button.type_menu_long_blue_btn,-1,this._purchases[_loc6_]._type.Name,false);
            _loc5_.ShowText(this._purchases[_loc6_]._name,7);
            _loc5_.x = param2;
            _loc5_.y = _loc6_ * _loc5_.height + 10 * (_loc6_ + 1);
            this._buttons.push(_loc5_);
            addChild(_loc5_);
            _loc6_++;
         }
         _loc5_ = null;
         Starling.current.stage.addEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         Starling.current.stage.addEventListener(Events.STORE_ITEM_BOUGHT,this.OnItemBought);
      }
      
      public function Destroy() : void
      {
         var _loc1_:button = null;
         this._discription.Destroy();
         for each(_loc1_ in this._buttons)
         {
            _loc1_.Destroy();
            _loc1_ = null;
         }
         Starling.current.stage.removeEventListener(Events.BUTTON_END_TOUCH,this.OnButtonEndTouch);
         Starling.current.stage.removeEventListener(Events.STORE_ITEM_BOUGHT,this.OnItemBought);
         if(this.parent != null)
         {
            parent.removeChild(this,true);
         }
      }
      
      private function OnItemBought(param1:Event, param2:purchaseType) : *
      {
         if(this.selected_purchase == param2._id)
         {
            this._discription._button.ShowText(lang.store[13],9);
         }
      }
      
      private function OnButtonEndTouch(param1:Event, param2:String) : *
      {
         var _loc5_:int = 0;
         if(this.selected_purchase >= 0)
         {
            if(param2 == "ActivationPurchaseBTN")
            {
               if(Purchases.GetOffered(this._purchases[this.selected_purchase]._type) == 1)
               {
                  _loc5_ = Purchases.GetValue(this._purchases[this.selected_purchase]._type);
                  if(_loc5_ == 1)
                  {
                     this._discription._button.ShowText(lang.store[13],9);
                     Purchases.SetInActive(this._purchases[this.selected_purchase]._type);
                  }
                  else if(_loc5_ == 0)
                  {
                     this._discription._button.ShowText(lang.store[14],9);
                     Purchases.SetActive(this._purchases[this.selected_purchase]._type);
                  }
               }
               else if(Main.isPC == false)
               {
                  Purchases.Buy(this._purchases[this.selected_purchase]._type);
               }
               else
               {
                  Purchases.SetOffered(this._purchases[this.selected_purchase]._type);
                  this._discription._button.ShowText(lang.store[13],9);
               }
               this.SavePurchases();
            }
         }
         var _loc3_:int = int(this._purchases.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(this._purchases[_loc4_]._type.Name == param2)
            {
               _loc5_ = Purchases.GetValue(this._purchases[_loc4_]._type);
               this._discription.Set(this._purchases[_loc4_]._icon,this._purchases[_loc4_]._text,true);
               if(Purchases.GetOffered(this._purchases[_loc4_]._type) == 1)
               {
                  if(_loc5_ == 1)
                  {
                     this._discription._button.ShowText(lang.store[14],9);
                  }
                  else if(_loc5_ == 0)
                  {
                     this._discription._button.ShowText(lang.store[13],9);
                  }
               }
               else
               {
                  this._discription._button.ShowText(lang.store[15],9);
               }
               this.selected_purchase = _loc4_;
               break;
            }
            _loc4_++;
         }
      }
      
      private function SavePurchases() : void
      {
         registerClassAlias("PurchasesSave",PurchasesSave);
         var _loc1_:SharedObject = SharedObject.getLocal(this.purchasesSaveName);
         _loc1_.data["SaveData"] = Purchases.Save();
      }
      
      private function LoadPurchases() : void
      {
         registerClassAlias("PurchasesSave",PurchasesSave);
         var _loc1_:SharedObject = SharedObject.getLocal(this.purchasesSaveName);
         if(_loc1_.data["SaveData"] != null)
         {
            Purchases.Load(_loc1_.data["SaveData"]);
         }
      }
   }
}

