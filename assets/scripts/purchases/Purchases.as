package purchases
{
   public class Purchases
   {
      
      public static var _interface:PurchasesInterface;
      
      public static var _data:Vector.<int> = new Vector.<int>(5,true);
      
      public static var _offered:Vector.<int> = new Vector.<int>(5,true);
      
      public function Purchases()
      {
         var _loc1_:AndroidPurchases = null;
         super();
         if(Main.isIOS == false)
         {
            _loc1_ = AndroidPurchases.GetInstance();
            _interface = _loc1_;
         }
      }
      
      public static function Buy(param1:purchaseType) : void
      {
         if(_interface == null)
         {
            return;
         }
         _interface.Buy(param1);
      }
      
      public static function Restore() : void
      {
         if(_interface == null)
         {
            return;
         }
         _interface.Restore();
      }
      
      public static function Save() : PurchasesSave
      {
         var _loc1_:PurchasesSave = new PurchasesSave();
         _loc1_._data = _data;
         _loc1_._offered = _offered;
         return _loc1_;
      }
      
      public static function Load(param1:PurchasesSave) : void
      {
         _data = param1._data;
         _offered = param1._offered;
      }
      
      public static function SetActive(param1:purchaseType) : void
      {
         _data[param1._id] = 1;
      }
      
      public static function SetInActive(param1:purchaseType) : void
      {
         _data[param1._id] = 0;
      }
      
      public static function GetValue(param1:purchaseType) : int
      {
         return _data[param1._id];
      }
      
      public static function GetOffered(param1:purchaseType) : int
      {
         return _offered[param1._id];
      }
      
      public static function SetOffered(param1:purchaseType) : void
      {
         _offered[param1._id] = 1;
      }
   }
}

