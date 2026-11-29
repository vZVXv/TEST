package sys
{
   import objects.creatures.CreatureBase;
   import world.Map;
   
   public class PathFinder
   {
      
      public static var _queue:Array;
      
      public static var startCell:Object;
      
      public static var endCell:Object;
      
      private static var iterations:int = 0;
      
      public function PathFinder()
      {
         super();
      }
      
      public static function isStart(param1:int, param2:int) : *
      {
         if(param1 == startCell.x && param2 == startCell.y)
         {
            return true;
         }
         return false;
      }
      
      public static function isEnd(param1:int, param2:int) : *
      {
         if(param1 == endCell.x && param2 == endCell.y)
         {
            return true;
         }
         return false;
      }
      
      public static function findNextCell(param1:Object) : *
      {
         var _loc5_:Number = NaN;
         var _loc2_:int = 0;
         var _loc3_:Object = param1;
         var _loc4_:Array = new Array();
         _loc2_ = 0;
         while(_loc2_ < _queue.length)
         {
            if(_queue[_loc2_].counter < _loc3_.counter && Math.abs(_queue[_loc2_].x - _loc3_.x) <= 1 && Math.abs(_queue[_loc2_].y - _loc3_.y) <= 1 && (Math.abs(_queue[_loc2_].x - _loc3_.x) == 0 || Math.abs(_queue[_loc2_].y - _loc3_.y) == 0))
            {
               _loc4_.push(_queue[_loc2_]);
            }
            _loc2_++;
         }
         if(_loc4_.length > 0)
         {
            _loc3_ = _loc4_[0];
            _loc5_ = Number(_loc3_.counter);
            _loc2_ = 1;
            while(_loc2_ < _loc4_.length)
            {
               if(_loc3_.counter < _loc5_)
               {
                  _loc5_ = Number(_loc3_.counter);
                  _loc3_ = _loc4_[_loc2_];
               }
               _loc2_++;
            }
         }
         return _loc3_;
      }
      
      private static function getSign(param1:int) : int
      {
         return param1 / Math.abs(param1);
      }
      
      public static function getStupidPath(param1:int, param2:int, param3:int, param4:int, param5:CreatureBase) : Array
      {
         var _loc11_:int = 0;
         var _loc6_:int = param3 - param1;
         var _loc7_:int = param4 - param2;
         var _loc8_:Boolean = true;
         var _loc9_:Array = new Array();
         var _loc10_:Array = new Array();
         startCell = {
            "x":param1,
            "y":param2,
            "counter":10
         };
         _loc9_.push(startCell);
         if(Math.abs(_loc6_) < 2 && Math.abs(_loc7_) < 2 && (Math.abs(_loc6_) == 0 || Math.abs(_loc7_) == 0))
         {
            _loc9_.push({
               "x":param3,
               "y":param4,
               "counter":10
            });
            return _loc9_;
         }
         if(Math.abs(_loc6_) > Math.abs(_loc7_))
         {
            if(Check(param1 + getSign(_loc6_),param2,param5))
            {
               _loc10_.push({
                  "x":param1 + getSign(_loc6_),
                  "y":param2,
                  "counter":2
               });
            }
            else if(Check(param1,param2 + getSign(_loc7_),param5))
            {
               _loc10_.push({
                  "x":param1,
                  "y":param2 + getSign(_loc7_),
                  "counter":2
               });
            }
         }
         else if(Check(param1,param2 + getSign(_loc7_),param5))
         {
            _loc10_.push({
               "x":param1,
               "y":param2 + getSign(_loc7_),
               "counter":2
            });
         }
         else if(Check(param1 + getSign(_loc6_),param2,param5))
         {
            _loc10_.push({
               "x":param1 + getSign(_loc6_),
               "y":param2,
               "counter":2
            });
         }
         if(Check(param1 - getSign(_loc6_),param2,param5))
         {
            _loc10_.push({
               "x":param1 - getSign(_loc6_),
               "y":param2,
               "counter":1
            });
         }
         if(Check(param1,param2 - getSign(_loc7_),param5))
         {
            _loc10_.push({
               "x":param1,
               "y":param2 - getSign(_loc7_),
               "counter":1
            });
         }
         if(_loc10_.length > 0)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc10_.length)
            {
               if(_loc10_[_loc11_].counter == 2)
               {
                  _loc9_.push(_loc10_[_loc11_]);
                  return _loc9_;
               }
               _loc11_++;
            }
            _loc11_ = 0;
            while(_loc11_ < _loc10_.length)
            {
               if(_loc10_[_loc11_].counter == 1)
               {
                  _loc9_.push(_loc10_[_loc11_]);
                  return _loc9_;
               }
               _loc11_++;
            }
            return null;
         }
         return null;
      }
      
      public static function getBestPath(param1:int, param2:int, param3:int, param4:int, param5:CreatureBase) : Array
      {
         startCell = {
            "x":param1,
            "y":param2,
            "counter":10
         };
         endCell = {
            "x":param3,
            "y":param4,
            "counter":0
         };
         findPath(param5);
         var _loc6_:Array = new Array();
         var _loc7_:Object = startCell;
         _loc6_.push(_loc7_);
         var _loc8_:int = 0;
         if(_queue != null)
         {
            while(_loc7_.counter > 0)
            {
               if(_loc8_ > 100)
               {
                  return null;
               }
               _loc8_++;
               _loc7_ = findNextCell(_loc7_);
               _loc6_.push(_loc7_);
            }
            return _loc6_;
         }
         return null;
      }
      
      public static function findPath(param1:CreatureBase) : Array
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         _queue = new Array();
         var _loc5_:int = 0;
         _loc2_ = Math.max(0,param1.X - 7);
         while(_loc2_ < Math.min(Map._Map.walkable.length,param1.X + 7))
         {
            _loc3_ = Math.max(0,param1.Y - 7);
            while(_loc3_ < Math.min(Map._Map.walkable[_loc2_].length,param1.Y + 7))
            {
               if(isEnd(_loc2_,_loc3_))
               {
                  _loc4_ = {
                     "x":_loc2_,
                     "y":_loc3_,
                     "counter":0
                  };
                  break;
               }
               _loc3_++;
            }
            _loc2_++;
         }
         _queue.push(_loc4_);
         iterations = 0;
         checkQueue(0,1,param1);
         if(iterations > 20)
         {
            _queue = null;
         }
         return _queue;
      }
      
      private static function Check(param1:int, param2:int, param3:CreatureBase) : Boolean
      {
         if(param1 == param3.X && param2 == param3.Y)
         {
            return true;
         }
         return param3.CheckCanFitSpace(param1,param2,param3.Type.ground_water_type) && param3.Manager.CheckCellFree(param1,param2);
      }
      
      private static function checkQueue(param1:int, param2:int, param3:CreatureBase) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:int = int(_queue.length);
         _loc5_ = param1;
         while(_loc5_ < _loc4_)
         {
            if(_queue[_loc5_].y != 0 && Check(_queue[_loc5_].x,_queue[_loc5_].y - 1,param3))
            {
               _loc6_ = {
                  "x":_queue[_loc5_].x,
                  "y":_queue[_loc5_].y - 1,
                  "counter":param2
               };
               if(isStart(_loc6_.x,_loc6_.y))
               {
                  return;
               }
               if(canBeAddedToQueue(_loc6_))
               {
                  _queue.push(_loc6_);
               }
            }
            if(_queue[_loc5_].x != Map._Map.walkable.length - 1 && Check(_queue[_loc5_].x + 1,_queue[_loc5_].y,param3))
            {
               _loc6_ = {
                  "x":_queue[_loc5_].x + 1,
                  "y":_queue[_loc5_].y,
                  "counter":param2
               };
               if(isStart(_loc6_.x,_loc6_.y))
               {
                  return;
               }
               if(canBeAddedToQueue(_loc6_))
               {
                  _queue.push(_loc6_);
               }
            }
            if(_queue[_loc5_].y != Map._Map.walkable[_queue[_loc5_].x].length - 1 && Check(_queue[_loc5_].x,_queue[_loc5_].y + 1,param3))
            {
               _loc6_ = {
                  "x":_queue[_loc5_].x,
                  "y":_queue[_loc5_].y + 1,
                  "counter":param2
               };
               if(isStart(_loc6_.x,_loc6_.y))
               {
                  return;
               }
               if(canBeAddedToQueue(_loc6_))
               {
                  _queue.push(_loc6_);
               }
            }
            if(_queue[_loc5_].x != 0 && Check(_queue[_loc5_].x - 1,_queue[_loc5_].y,param3))
            {
               _loc6_ = {
                  "x":_queue[_loc5_].x - 1,
                  "y":_queue[_loc5_].y,
                  "counter":param2
               };
               if(isStart(_loc6_.x,_loc6_.y))
               {
                  return;
               }
               if(canBeAddedToQueue(_loc6_))
               {
                  _queue.push(_loc6_);
               }
            }
            _loc5_++;
         }
         var _loc8_:int = int(iterations + 1);
         iterations = _loc8_;
         if(_queue.length < 50 && iterations < 100)
         {
            checkQueue(_loc4_,param2 + 1,param3);
         }
      }
      
      public static function canBeAddedToQueue(param1:Object) : Boolean
      {
         var _loc2_:* = int(_queue.length - 1);
         while(_loc2_ >= 0)
         {
            if(param1.x == _queue[_loc2_].x && param1.y == _queue[_loc2_].y)
            {
               if(param1.counter >= _queue[_loc2_].counter)
               {
                  return false;
               }
               _queue.splice(_loc2_,1);
               return true;
            }
            _loc2_--;
         }
         return true;
      }
   }
}

