package world
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   import system.Rndm;
   
   public class IsleCreator
   {
      
      private static const PARTICLE_ITERATIONS:uint = 110;
      
      private static const PARTICLE_LENGTH:uint = 110;
      
      private static const OUTER_BLUR:Number = 0.75;
      
      private static const INNER_BLUR:Number = 0.88;
      
      public function IsleCreator()
      {
         super();
      }
      
      public static function PerlinIsland(param1:int, param2:int) : Vector.<Vector.<uint>>
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc15_:uint = 0;
         var _loc16_:uint = 0;
         var _loc5_:Vector.<Vector.<uint>> = new Vector.<Vector.<uint>>(param1,true);
         var _loc6_:Vector.<Vector.<uint>> = new Vector.<Vector.<uint>>(param1,true);
         var _loc7_:Vector.<Vector.<uint>> = new Vector.<Vector.<uint>>(param1,true);
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            _loc5_[int(_loc3_)] = new Vector.<uint>(param2,true);
            _loc6_[int(_loc3_)] = new Vector.<uint>(param2,true);
            _loc7_[int(_loc3_)] = new Vector.<uint>(param2,true);
            _loc4_ = 0;
            while(_loc4_ < param2)
            {
               _loc6_[int(_loc3_)][int(_loc4_)] = 0;
               _loc4_++;
            }
            _loc3_++;
         }
         var _loc8_:BitmapData = new BitmapData(param1,param2,false,0);
         var _loc9_:uint = uint(Rndm.integer(0,10000));
         _loc8_.perlinNoise(param1,param2,8,_loc9_,false,true,7,true);
         var _loc10_:Vector.<uint> = _loc8_.getVector(_loc8_.rect);
         _loc3_ = 0;
         while(_loc3_ < _loc10_.length)
         {
            _loc15_ = _loc3_ % param1;
            _loc16_ = uint(_loc3_ / param2);
            _loc5_[int(_loc15_)][int(_loc16_)] = _loc10_[int(_loc3_)] & 0xFF;
            _loc3_++;
         }
         _loc5_ = Normilize(_loc5_,param1,param2);
         _loc6_ = RollingParticleMap(_loc6_,param1,param2);
         _loc6_ = Normilize(_loc6_,param1,param2);
         var _loc11_:Number = Math.min(param1,param2) / 2;
         var _loc12_:Number = 0;
         var _loc13_:Number = 0;
         var _loc14_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            _loc4_ = 0;
            while(_loc4_ < param2)
            {
               _loc13_ = Number(Math.abs(_loc3_ - _loc11_));
               _loc14_ = Number(Math.abs(_loc4_ - _loc11_));
               _loc12_ = Number((_loc13_ + _loc14_) / 2) / _loc11_;
               _loc7_[int(_loc3_)][int(_loc4_)] = _loc6_[int(_loc3_)][int(_loc4_)] * (_loc5_[int(_loc3_)][int(_loc4_)] / 256);
               _loc4_++;
            }
            _loc3_++;
         }
         return Normilize(_loc7_,param1,param2);
      }
      
      private static function Normilize(param1:Vector.<Vector.<uint>>, param2:int, param3:int) : Vector.<Vector.<uint>>
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc8_:Number = NaN;
         var _loc6_:uint = 1000000;
         var _loc7_:uint = 0;
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc5_ = 0;
            while(_loc5_ < param3)
            {
               if(param1[int(_loc4_)][int(_loc5_)] > _loc7_)
               {
                  _loc7_ = param1[int(_loc4_)][int(_loc5_)];
               }
               if(param1[int(_loc4_)][int(_loc5_)] < _loc6_)
               {
                  _loc6_ = param1[int(_loc4_)][int(_loc5_)];
               }
               _loc5_++;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc5_ = 0;
            while(_loc5_ < param3)
            {
               _loc8_ = (param1[int(_loc4_)][int(_loc5_)] - _loc6_) / (_loc7_ - _loc6_);
               param1[int(_loc4_)][int(_loc5_)] = Math.round(_loc8_ * 256);
               if(_loc4_ == 0 || _loc4_ == param2 - 1 || _loc5_ == 0 || _loc5_ == param3 - 1)
               {
                  param1[int(_loc4_)][int(_loc5_)] = param1[int(_loc4_)][int(_loc5_)] * 0.4;
               }
               if(_loc4_ == 1 || _loc4_ == param2 - 2 || _loc5_ == 1 || _loc5_ == param3 - 2)
               {
                  param1[int(_loc4_)][int(_loc5_)] = param1[int(_loc4_)][int(_loc5_)] * 0.7;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return param1;
      }
      
      private static function RollingParticleMap(param1:Vector.<Vector.<uint>>, param2:*, param3:*) : Vector.<Vector.<uint>>
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:Array = null;
         var _loc9_:uint = 0;
         var _loc4_:uint = 0;
         while(_loc4_ < PARTICLE_ITERATIONS)
         {
            _loc5_ = param2 / 2;
            _loc6_ = param3 / 2;
            _loc5_ = param2 / 2 + Rndm.integer(-param2 / 4,param2 / 4);
            _loc6_ = param3 / 2 + Rndm.integer(-param3 / 4,param3 / 4);
            _loc7_ = 0;
            while(_loc7_ < PARTICLE_LENGTH)
            {
               _loc5_ += Math.round(Rndm.float(0,1) * 2 - 1);
               _loc6_ += Math.round(Rndm.float(0,1) * 2 - 1);
               if(_loc5_ < 1 || _loc5_ > param2 - 2 || _loc6_ < 1 || _loc6_ > param3 - 2)
               {
                  break;
               }
               _loc8_ = getNeighborhood(_loc5_,_loc6_,param2,param3);
               _loc9_ = 0;
               while(_loc9_ < _loc8_.length)
               {
                  if(param1[int(_loc8_[int(_loc9_)].x)][int(_loc8_[int(_loc9_)].y)] < param1[int(_loc5_)][int(_loc6_)])
                  {
                     _loc5_ = uint(_loc8_[int(_loc9_)].x);
                     _loc6_ = uint(_loc8_[int(_loc9_)].y);
                     break;
                  }
                  _loc9_++;
               }
               ++param1[int(_loc5_)][int(_loc6_)];
               _loc7_++;
            }
            _loc4_++;
         }
         return param1;
      }
      
      private static function getNeighborhood(param1:uint, param2:uint, param3:int, param4:int) : Array
      {
         var _loc7_:int = 0;
         var _loc5_:Array = new Array();
         var _loc6_:int = -1;
         while(_loc6_ <= 1)
         {
            _loc7_ = -1;
            while(_loc7_ <= 1)
            {
               if(Boolean(_loc6_) || Boolean(_loc7_))
               {
                  if(param1 + _loc6_ >= 0 && param1 + _loc6_ < param3 && param2 + _loc7_ >= 0 && param2 + _loc7_ < param4)
                  {
                     _loc5_.push(new Point(param1 + _loc6_,param2 + _loc7_));
                  }
               }
               _loc7_++;
            }
            _loc6_++;
         }
         shuffle(_loc5_);
         return _loc5_;
      }
      
      private static function shuffle(param1:Array, param2:uint = 1) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc3_:uint = 0;
         while(_loc3_ < param2)
         {
            _loc4_ = param1.length;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               swap(param1,_loc5_,int(Rndm.float(0,1) * param1.length));
               _loc5_++;
            }
            _loc3_++;
         }
      }
      
      private static function swap(param1:Array, param2:uint, param3:uint) : void
      {
         var _loc4_:* = param1[int(param2)];
         param1[int(param2)] = param1[int(param3)];
         param1[int(param3)] = _loc4_;
      }
   }
}

