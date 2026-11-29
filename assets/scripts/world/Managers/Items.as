package world.Managers
{
   import flash.geom.Point;
   import objects.GameObject;
   import objects.resources.*;
   import world.Map;
   
   public class Items extends IVisualManager
   {
      
      public var CheckForCollection:Boolean = false;
      
      private var X_hero:int = 0;
      
      private var Y_hero:int = 0;
      
      public function Items()
      {
         super();
         VisualObjectsList = new Vector.<GameObject>();
      }
      
      public function Unload() : void
      {
         var _loc1_:ResourceBase = null;
         for each(_loc1_ in VisualObjectsList)
         {
            _loc1_.Destroy();
            _loc1_ = null;
         }
         VisualObjectsList = null;
      }
      
      public function AddResource(param1:int, param2:int, param3:int, param4:int = 1, param5:Boolean = true, param6:int = 0, param7:int = -1, param8:int = -1, param9:int = 1) : void
      {
         var _loc10_:ResourceType = ResourceTypes.GetResourceType(param3);
         if(_loc10_ == null)
         {
            return;
         }
         var _loc11_:int = 30;
         if(param5 == false)
         {
            _loc11_ = 5;
         }
         var _loc12_:ResourceBase = new ResourceBase(_loc10_,param1,param2,_loc11_,param4,param6,param9);
         _loc12_.CheckMe = param5;
         var _loc13_:Point = this.FindFreePlace(param1,param2);
         if(param7 != -1 && param8 != -1)
         {
            _loc13_.x = param7;
            _loc13_.y = param8;
         }
         VisualObjectsList.push(_loc12_);
         _loc12_.MoveTo(_loc13_.x,_loc13_.y);
         if(param5 == false)
         {
            if(_loc13_.x == param1 && _loc13_.y == param2)
            {
               _loc12_.CheckMe = true;
            }
         }
      }
      
      private function FindFreePlace(param1:int, param2:int) : Point
      {
         var _loc5_:Point = null;
         var _loc6_:GameObject = null;
         var _loc3_:Vector.<Point> = new Vector.<Point>();
         _loc3_.push(new Point(param1 - 1,param2));
         _loc3_.push(new Point(param1,param2 - 1));
         _loc3_.push(new Point(param1 + 1,param2));
         _loc3_.sort(this.randomSort);
         _loc3_.push(new Point(param1,param2));
         _loc3_.push(new Point(param1,param2 + 1));
         var _loc4_:Boolean = false;
         for each(_loc5_ in _loc3_)
         {
            if(Map._Map.walkable[int(_loc5_.x)][int(_loc5_.y)] != false)
            {
               _loc4_ = true;
               for each(_loc6_ in VisualObjectsList)
               {
                  if(_loc6_.X == _loc5_.x && _loc6_.Y == _loc5_.y)
                  {
                     _loc4_ = false;
                     break;
                  }
               }
               if(_loc4_)
               {
                  return _loc5_;
               }
            }
         }
         return new Point(param1,param2);
      }
      
      public function randomSort(param1:Point, param2:Point) : Number
      {
         if(Math.random() < 0.5)
         {
            return -1;
         }
         return 1;
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc4_:ResourceBase = null;
         if(VisualObjectsList == null)
         {
            return;
         }
         this.CheckForCollection = false;
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         for each(_loc4_ in VisualObjectsList)
         {
            if(_loc4_.KillMe == true && _loc4_._rendered == false)
            {
               VisualObjectsList.splice(_loc2_,1);
               _loc4_.Destroy();
               _loc4_ = null;
               break;
            }
            if(!(_loc4_.KillMe == true || _loc4_._rendered == false))
            {
               if(_loc4_.CheckMe == true)
               {
                  _loc4_.CheckMe = false;
                  _loc3_ = true;
               }
               _loc4_.Update(param1);
               _loc2_++;
            }
         }
         if(_loc3_)
         {
            this.CheckForCollection = true;
         }
      }
      
      public function GetItems(param1:int, param2:int) : Vector.<ResourceBase>
      {
         var _loc4_:GameObject = null;
         var _loc3_:Vector.<ResourceBase> = new Vector.<ResourceBase>();
         this.X_hero = param1;
         this.Y_hero = param2;
         for each(_loc4_ in VisualObjectsList)
         {
            if(_loc4_.X == param1 && _loc4_.Y == param2)
            {
               _loc3_.push(_loc4_ as ResourceBase);
            }
         }
         return _loc3_;
      }
      
      public function CollectItems(param1:*) : void
      {
         var _loc2_:int = 0;
         var _loc3_:GameObject = null;
         for each(_loc2_ in param1)
         {
            for each(_loc3_ in VisualObjectsList)
            {
               if((_loc3_ as ResourceBase)._id == _loc2_)
               {
                  _loc3_.KillMe = true;
                  break;
               }
            }
         }
      }
   }
}

