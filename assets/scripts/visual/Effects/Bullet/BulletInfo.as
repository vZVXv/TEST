package visual.Effects.Bullet
{
   public class BulletInfo
   {
      
      public var _type:BulletType;
      
      public var _X:int = 0;
      
      public var _Y:int = 0;
      
      public var _X_dest:int = 0;
      
      public var _Y_dest:int = 0;
      
      public function BulletInfo(param1:BulletType, param2:int, param3:int, param4:int, param5:int)
      {
         super();
         this._type = param1;
         this._X = param2;
         this._Y = param3;
         this._X_dest = param4;
         this._Y_dest = param5;
      }
   }
}

