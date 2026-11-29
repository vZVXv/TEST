package purchases
{
   public class AndroidPurchases extends PurchasesInterface
   {
      
      private static var _instance:AndroidPurchases;
      
      public var isInited:Boolean = false;
      
      public function AndroidPurchases()
      {
         super();
         try
         {
            this.Init();
         }
         catch(err:Error)
         {
         }
      }
      
      public static function GetInstance() : AndroidPurchases
      {
         if(_instance == null)
         {
            _instance = new AndroidPurchases();
         }
         return _instance;
      }
      
      private function Init() : void
      {
      }
   }
}

