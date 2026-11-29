package world
{
   import flash.geom.Point;
   import objects.blocks.Block;
   import objects.blocks.BlockArray;
   import objects.blocks.BlockReSpawn;
   import objects.blocks.BlockTypes;
   import objects.resources.Craft;
   import objects.resources.ResourceTypes;
   import sys.PointMark;
   import system.Rndm;
   
   public class Map
   {
      
      public static var _Map:BlockArray;
      
      private static var ReSpawn:Vector.<BlockReSpawn>;
      
      private static var Blocks:BlockTypes = new BlockTypes();
      
      private static var Resources:ResourceTypes = new ResourceTypes();
      
      public static var river_count:int = 4;
      
      public static var rocky:int = 0;
      
      public static var difficulty:int = 0;
      
      private static var _house_door_left:int = 0;
      
      private static var _house_door_right:int = 1;
      
      private static var _house_door_bottom:int = 2;
      
      private var s_MapWidth:int;
      
      private var s_MapHeight:int;
      
      public var preview:Vector.<Vector.<uint>>;
      
      internal var _preview_color_water_deep:uint = 4684697;
      
      internal var _preview_color_water:uint = 4281574886;
      
      internal var _preview_color_sand:uint = 4293649578;
      
      internal var _preview_color_grass:uint = 4285904736;
      
      internal var _preview_color_ground:uint = 4288773479;
      
      internal var _preview_color_rocks1:uint = 4290485127;
      
      internal var _preview_color_rocks2:uint = 4290489764;
      
      internal var _preview_color_rocks3:uint = 4287861651;
      
      internal var _preview_color_darkTerrain:uint = 4285160026;
      
      internal var _preview_color_lava:uint = 4289094990;
      
      internal var _preview_color_tribe:uint = 4294967295;
      
      internal var _preview_color_exit:uint = 4294967295;
      
      internal var _preview_color_snow:uint = 4289383117;
      
      internal var _preview_color_snow_stone:uint = 4285438879;
      
      internal var _preview_color_ice:uint = 4287231487;
      
      private var _genDung_init:Number = 45;
      
      private var deathLimit:int = 3;
      
      private var birthLimit:int = 4;
      
      public function Map()
      {
         super();
      }
      
      public static function SetBottlesWithRecipes() : void
      {
         if(difficulty == 0)
         {
            return;
         }
         var _loc1_:* = 0;
         var _loc2_:int = 0;
         while(_loc2_ < Craft._AllReceipts.length)
         {
            if(Craft._AllReceipts[int(_loc2_)]._visible == false)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc1_ > 0)
         {
            _loc3_ = Rndm.integer(0,_Map.x_size - 1);
            _loc4_ = Rndm.integer(0,_Map.y_size - 1);
            if(_Map.walkable[int(_loc3_)][int(_loc4_)])
            {
               _Map.SetBlock(_loc3_,_loc4_,BlockTypes.e_Bottle,_Map.block_numer[int(_loc3_)][int(_loc4_)],true);
               _loc1_--;
            }
         }
      }
      
      public static function ReSpawnObjects() : void
      {
         var _loc3_:int = 0;
         var _loc5_:BlockReSpawn = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:PointMark = null;
         if(ReSpawn == null)
         {
            return;
         }
         var _loc1_:int = _Map.x_size * _Map.y_size / 2;
         var _loc2_:Vector.<PointMark> = new Vector.<PointMark>(_loc1_,true);
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_[int(_loc3_)] = new PointMark(0,0);
            _loc3_++;
         }
         var _loc4_:int = 0;
         for each(_loc5_ in ReSpawn)
         {
            _loc6_ = 0;
            _loc7_ = 0;
            _loc8_ = 0;
            if(_loc5_._isUnderground)
            {
               _loc4_ = _Map.y_size / 2;
            }
            else
            {
               _loc4_ = 0;
            }
            _loc3_ = 0;
            while(_loc3_ < _Map.x_size - 1)
            {
               _loc11_ = _loc4_;
               while(_loc11_ < _Map.y_size / 2 + _loc4_ - 1)
               {
                  if(_Map.block_numer[int(_loc3_)][int(_loc11_)] == _loc5_._block.block_numer)
                  {
                     _loc6_++;
                  }
                  else if(_Map.block_numer[int(_loc3_)][int(_loc11_)] == _loc5_._blockNumber_ground && _Map.fov_map[int(_loc3_)][int(_loc11_)] == 0)
                  {
                     _loc2_[int(_loc7_)].x = _loc3_;
                     _loc2_[int(_loc7_)].y = _loc11_;
                     _loc2_[int(_loc7_)]._checked = false;
                     _loc7_++;
                  }
                  _loc11_++;
               }
               _loc3_++;
            }
            _loc9_ = _loc6_;
            while(_loc5_._maxCount > _loc9_)
            {
               _loc9_++;
               _loc12_ = _loc2_[int(Rndm.integer(0,_loc7_))];
               if(!_loc12_._checked)
               {
                  _Map.SetBlock(_loc12_.x,_loc12_.y,_loc5_._block,-1,true);
                  _loc12_._checked = true;
                  if(++_loc8_ > 4)
                  {
                     break;
                  }
               }
            }
            _loc10_ = "[Underground:" + _loc5_._isUnderground + "][" + _loc5_._block.sprite_names[0] + "][Exist: " + _loc6_ + "][Max: " + _loc5_._maxCount + "][FreePlace: " + _loc7_ + "][spawned: " + _loc8_ + "]";
         }
      }
      
      public function Unload() : void
      {
         _Map.Unload();
         _Map = null;
         Blocks = null;
         Resources = null;
      }
      
      public function MakeNew(param1:int, param2:int, param3:Boolean = false) : void
      {
         this.s_MapWidth = param1;
         this.s_MapHeight = param2;
         _Map = new BlockArray();
         _Map.Init(param1,param2);
         if(param3)
         {
            this.generate();
            return;
         }
         this.generateDungeon();
         var _loc4_:BlockArray = _Map;
         _Map = new BlockArray();
         _Map.Init(param1,param2);
         var _loc5_:BlockArray = _Map;
         this.generate();
         this.MakeDungeonEnters(_loc5_,_loc4_,20);
         _Map = new BlockArray();
         _Map.Init(param1,0);
         _Map.Sum(_loc5_,_loc4_);
         this.s_MapHeight = _Map.block_numer[0].length;
         _Map.y_size = this.s_MapHeight;
         this.MakeReSpawn();
      }
      
      public function Load(param1:BlockArray) : void
      {
         _Map = param1;
         this.MakeReSpawn();
         this.s_MapWidth = param1.solidity.length;
         this.s_MapHeight = param1.solidity[0].length;
      }
      
      private function MakeDungeonEnters(param1:BlockArray, param2:BlockArray, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = Math.min(param1.block_numer.length,param2.block_numer.length);
         var _loc8_:int = Math.min(param1.block_numer[0].length,param2.block_numer[0].length);
         while(_loc6_ < param3)
         {
            _loc4_ = Rndm.integer(1,_loc7_ - 1);
            _loc5_ = Rndm.integer(1,_loc8_ - 1);
            if(param1.walkable[int(_loc4_)][int(_loc5_)] && param2.walkable[int(_loc4_)][int(_loc5_)] && param2.walkable[int(_loc4_)][int(_loc5_ + 1)])
            {
               param1.SetBlock(int(_loc4_),int(_loc5_),BlockTypes.e_underground_enter);
               this.preview[int(_loc4_)][int(_loc5_)] = this._preview_color_exit;
               _loc6_++;
            }
         }
      }
      
      private function generateDungeon() : void
      {
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         this.preview = new Vector.<Vector.<uint>>(this.s_MapWidth,true);
         _loc1_ = 0;
         while(_loc1_ < this.s_MapWidth)
         {
            this.preview[int(_loc1_)] = new Vector.<uint>(this.s_MapHeight,true);
            _loc1_++;
         }
         var _loc2_:Vector.<Vector.<uint>> = new Vector.<Vector.<uint>>(this.s_MapWidth,true);
         var _loc3_:Vector.<Vector.<uint>> = new Vector.<Vector.<uint>>(this.s_MapWidth,true);
         _loc1_ = 0;
         while(_loc1_ < this.s_MapWidth)
         {
            _loc2_[int(_loc1_)] = new Vector.<uint>(this.s_MapHeight,true);
            _loc3_[int(_loc1_)] = new Vector.<uint>(this.s_MapHeight,true);
            _loc1_++;
         }
         var _loc4_:Vector.<int> = new Vector.<int>();
         var _loc5_:Vector.<int> = new Vector.<int>();
         _loc6_ = 0;
         while(_loc6_ < this.s_MapWidth - 1)
         {
            _loc18_ = 0;
            while(_loc18_ < this.s_MapHeight - 1)
            {
               if(Rndm.integer(0,100) < this._genDung_init - 5)
               {
                  _loc2_[int(_loc6_)][int(_loc18_)] = 1;
               }
               else
               {
                  _loc2_[int(_loc6_)][int(_loc18_)] = 0;
               }
               if(Rndm.integer(0,100) < this._genDung_init - 13)
               {
                  _loc3_[int(_loc6_)][int(_loc18_)] = 1;
               }
               else
               {
                  _loc3_[int(_loc6_)][int(_loc18_)] = 0;
               }
               _loc18_++;
            }
            _loc6_++;
         }
         var _loc7_:int = 3;
         _loc6_ = 0;
         while(_loc6_ < _loc7_)
         {
            _loc2_ = this.doSimulationStep(_loc2_);
            _loc3_ = this.doSimulationStep(_loc3_);
            _loc6_++;
         }
         var _loc8_:Number = this.s_MapWidth * 0.3;
         var _loc9_:int = 0;
         var _loc10_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < this.s_MapWidth - 1)
         {
            _loc18_ = 0;
            while(_loc18_ < this.s_MapHeight - 1)
            {
               _loc9_ = Rndm.integer(0,100);
               _loc10_ = Math.sqrt(Math.pow(_loc6_ - this.s_MapWidth / 2,2) + Math.pow(_loc18_ - this.s_MapHeight / 2,2));
               if(_loc6_ == 0 || _loc6_ == this.s_MapWidth - 2 || _loc18_ == 0 || _loc18_ == this.s_MapHeight - 2)
               {
                  _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_darkTerrainStoneUNBREAKABLE);
                  this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_darkTerrain;
               }
               else if(_loc2_[int(_loc6_)][int(_loc18_)] == 1)
               {
                  if(_loc18_ < this.s_MapHeight / 3 + _loc9_ / 50)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_stone_snowed);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_snow_stone;
                  }
                  else if(_loc18_ > this.s_MapHeight * 2 / 3 + _loc9_ / 50)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_spider_Stone);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_snow_stone;
                  }
                  else if(_loc8_ < _loc10_)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_Stone);
                     _loc4_.push(_loc6_);
                     _loc5_.push(_loc18_);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_rocks1;
                  }
                  else
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_darkTerrainStone);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_darkTerrain;
                  }
               }
               else if(_loc3_[int(_loc6_)][int(_loc18_)] == 1)
               {
                  if(_loc18_ < this.s_MapHeight / 3 + _loc9_ / 50)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_ice);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_ice;
                  }
                  else if(_loc8_ < _loc10_)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_Water);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_water;
                  }
                  else
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_lava);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_lava;
                  }
               }
               else if(_loc18_ < this.s_MapHeight / 3 + _loc9_ / 50)
               {
                  _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_snow_ground);
                  this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_snow;
                  if(_loc9_ == 99)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_DarkChestUnderground,-1,true);
                  }
                  else if(_loc9_ > 90)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_decor_stone_snowed);
                  }
                  else if(_loc9_ > 89)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_CrystalBlue,-1,true);
                  }
                  else if(_loc9_ > 75)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_iceTree);
                  }
                  else if(_loc9_ > 74)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_MushroomGreen);
                  }
                  else if(_loc9_ > 73)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_MushroomBlue);
                  }
               }
               else if(_loc18_ > this.s_MapHeight * 2 / 3 + _loc9_ / 50)
               {
                  _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_spider_ground);
                  this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_snow;
                  if(_loc9_ == 99)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_DarkChestUnderground,-1,true);
                  }
                  else if(_loc9_ > 90)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_spider_ground_decor);
                  }
                  else if(_loc9_ > 89)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_CrystalRed,-1,true);
                  }
                  else if(_loc9_ > 88)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_MushroomRed);
                  }
                  else if(_loc9_ > 87)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_MushroomBlue);
                  }
               }
               else
               {
                  if(_loc8_ < _loc10_)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_Ground);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_ground;
                  }
                  else
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_darkTerrainDecored);
                     this.preview[int(_loc6_)][int(_loc18_)] = this._preview_color_ground;
                  }
                  if(_loc9_ == 99)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_DarkChestUnderground);
                  }
                  else if(_loc9_ > 98)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_MushroomRed);
                  }
                  else if(_loc9_ > 97)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_MushroomGreen);
                  }
                  else if(_loc9_ > 96)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_CrystalRed);
                  }
                  else if(_loc9_ > 80)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_MushroomTree);
                  }
               }
               _loc18_++;
            }
            _loc6_++;
         }
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         do
         {
            _loc11_ = Rndm.integer(1,this.s_MapWidth - 1);
            _loc12_ = Rndm.integer(1,this.s_MapHeight - 1);
            _loc10_ = Math.sqrt(Math.pow(_loc11_ - this.s_MapWidth / 2,2) + Math.pow(_loc12_ - this.s_MapHeight / 2,2));
         }
         while(!(_Map.block_numer[int(_loc11_)][int(_loc12_)] == BlockTypes.e_Ground.block_numer && _loc8_ < _loc10_));
         _Map.SetBlock(_loc11_,_loc12_,BlockTypes.e_FlowerBlue);
         this.preview[int(_loc11_)][int(_loc12_)] = 4294967295;
         var _loc13_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < this.s_MapWidth - 2)
         {
            _loc18_ = 1;
            while(_loc18_ < this.s_MapHeight - 2)
            {
               if(_Map.block_numer[int(_loc6_)][int(_loc18_)] == BlockTypes.e_ice.block_numer)
               {
                  if(_Map.block_numer[int(_loc6_)][int(_loc18_ + 1)] == BlockTypes.e_lava.block_numer)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_Water);
                  }
               }
               if(_Map.block_numer[int(_loc6_)][int(_loc18_)] == BlockTypes.e_Water.block_numer)
               {
                  if(_Map.block_numer[int(_loc6_)][int(_loc18_ - 1)] == BlockTypes.e_lava.block_numer || _Map.block_numer[int(_loc6_)][int(_loc18_ + 1)] == BlockTypes.e_lava.block_numer)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_darkTerrainDecored);
                  }
                  else if(_Map.block_numer[int(_loc6_)][int(_loc18_ - 1)] != BlockTypes.e_Papirus_S.block_numer && _Map.block_numer[int(_loc6_)][int(_loc18_ - 1)] != BlockTypes.e_Papirus_M.block_numer && _Map.block_numer[int(_loc6_)][int(_loc18_ - 1)] != BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc6_)][int(_loc18_ - 1)] != BlockTypes.e_WaterDecor.block_numer && _Map.block_numer[int(_loc6_)][int(_loc18_ - 1)] != BlockTypes.e_Water_deep.block_numer && _Map.block_numer[int(_loc6_)][int(_loc18_ - 1)] != BlockTypes.e_Water_shadow_up.block_numer)
                  {
                     _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_Water_shadow_up);
                  }
                  else
                  {
                     _loc13_ = Rndm.integer(0,100);
                     if(_loc13_ < 10)
                     {
                        _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_WaterDecor);
                     }
                     else if(_loc13_ < 15)
                     {
                        _Map.SetBlock(_loc6_,_loc18_,BlockTypes.e_Papirus_M);
                     }
                  }
               }
               _loc18_++;
            }
            _loc6_++;
         }
         var _loc14_:* = 8;
         var _loc15_:* = 7;
         var _loc16_:* = 6;
         var _loc17_:* = 5;
         while(_loc14_ > 0)
         {
            _loc13_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc13_],_loc5_[_loc13_],BlockTypes.e_StoneCoal);
            _loc4_.removeAt(_loc13_);
            _loc5_.removeAt(_loc13_);
            _loc14_--;
         }
         while(_loc15_ > 0)
         {
            _loc13_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc13_],_loc5_[_loc13_],BlockTypes.e_StoneIron);
            _loc4_.removeAt(_loc13_);
            _loc5_.removeAt(_loc13_);
            _loc15_--;
         }
         while(_loc16_ > 0)
         {
            _loc13_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc13_],_loc5_[_loc13_],BlockTypes.e_StoneTitan);
            _loc4_.removeAt(_loc13_);
            _loc5_.removeAt(_loc13_);
            _loc16_--;
         }
         while(_loc17_ > 0)
         {
            _loc13_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc13_],_loc5_[_loc13_],BlockTypes.e_StoneObsidian);
            _loc4_.removeAt(_loc13_);
            _loc5_.removeAt(_loc13_);
            _loc17_--;
         }
         _loc6_ = 2;
         while(_loc6_ < this.s_MapWidth - 2)
         {
            _loc18_ = 2;
            while(_loc18_ < this.s_MapHeight - 2)
            {
               if(_Map.block_numer[int(_loc6_)][int(_loc18_)] == BlockTypes.e_StoneCoal.block_numer || _Map.block_numer[int(_loc6_)][int(_loc18_)] == BlockTypes.e_StoneIron.block_numer || _Map.block_numer[int(_loc6_)][int(_loc18_)] == BlockTypes.e_StoneTitan.block_numer || _Map.block_numer[int(_loc6_)][int(_loc18_)] == BlockTypes.e_StoneObsidian.block_numer)
               {
                  _loc19_ = -1;
                  while(_loc19_ < 1)
                  {
                     _loc20_ = -1;
                     while(_loc20_ < 1)
                     {
                        _loc13_ = Rndm.integer(0,3);
                        if(_loc13_ < 3)
                        {
                           _Map.SetBlock(_loc6_ + _loc19_,_loc18_ + _loc20_,BlockTypes.GetBlockType(_Map.block_numer[int(_loc6_)][int(_loc18_)]));
                        }
                        _loc20_++;
                     }
                     _loc19_++;
                  }
               }
               _loc18_++;
            }
            _loc6_++;
         }
      }
      
      public function countAliveNeighbours(param1:Vector.<Vector.<uint>>, param2:int, param3:int) : int
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = -1;
         while(_loc5_ < 2)
         {
            _loc6_ = -1;
            while(_loc6_ < 2)
            {
               _loc7_ = param2 + _loc5_;
               _loc8_ = param3 + _loc6_;
               if(!(_loc5_ == 0 && _loc6_ == 0))
               {
                  if(_loc7_ < 0 || _loc8_ < 0 || _loc7_ >= param1.length || _loc8_ >= param1[0].length)
                  {
                     _loc4_ += 1;
                  }
                  else if(param1[int(_loc7_)][int(_loc8_)] == 1)
                  {
                     _loc4_ += 1;
                  }
               }
               _loc6_++;
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function doSimulationStep(param1:Vector.<Vector.<uint>>) : Vector.<Vector.<uint>>
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Vector.<Vector.<uint>> = new Vector.<Vector.<uint>>(this.s_MapWidth,true);
         var _loc3_:int = 0;
         while(_loc3_ < this.s_MapWidth)
         {
            _loc2_[int(_loc3_)] = new Vector.<uint>(this.s_MapHeight,true);
            _loc3_++;
         }
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = 0;
            while(_loc5_ < param1[0].length)
            {
               _loc6_ = this.countAliveNeighbours(param1,_loc4_,_loc5_);
               if(param1[_loc4_][_loc5_])
               {
                  if(_loc6_ < this.deathLimit)
                  {
                     _loc2_[int(_loc4_)][int(_loc5_)] = 0;
                  }
                  else
                  {
                     _loc2_[int(_loc4_)][int(_loc5_)] = 1;
                  }
               }
               else if(_loc6_ > this.birthLimit)
               {
                  _loc2_[int(_loc4_)][int(_loc5_)] = 1;
               }
               else
               {
                  _loc2_[int(_loc4_)][int(_loc5_)] = 0;
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function MakeReSpawn() : void
      {
         ReSpawn = new Vector.<BlockReSpawn>();
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneCoal,BlockTypes.e_Stonepieces.block_numer,30,false));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneCoal,BlockTypes.e_Stone.block_numer,30,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneIron,BlockTypes.e_Stone.block_numer,30,false));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneIron,BlockTypes.e_Stone.block_numer,30,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneObsidian,BlockTypes.e_Stone.block_numer,25,false));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneObsidian,BlockTypes.e_Stone.block_numer,25,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneTitan,BlockTypes.e_Stone.block_numer,25,false));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_StoneTitan,BlockTypes.e_Stone.block_numer,25,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_CrystalBlue,BlockTypes.e_snow_ground.block_numer,30,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_CrystalRed,BlockTypes.e_darkTerrainDecored.block_numer,30,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_MushroomTree,BlockTypes.e_darkTerrainDecored.block_numer,40,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_MushroomRed,BlockTypes.e_darkTerrainDecored.block_numer,50,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_MushroomGreen,BlockTypes.e_spider_ground.block_numer,50,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_MushroomBlue,BlockTypes.e_snow_ground.block_numer,50,true));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_BeeHive,BlockTypes.e_Ground.block_numer,10,false));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_pumkin,BlockTypes.e_Ground.block_numer,8,false));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_Mushrooms,BlockTypes.e_Grass.block_numer,30,false));
         ReSpawn.push(new BlockReSpawn(BlockTypes.e_spider_stone_mithril,BlockTypes.e_spider_Stone.block_numer,23,true));
      }
      
      private function generate() : void
      {
         var _loc7_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:int = 0;
         this.preview = new Vector.<Vector.<uint>>(this.s_MapWidth,true);
         var _loc1_:int = 0;
         while(_loc1_ < this.s_MapWidth)
         {
            this.preview[int(_loc1_)] = new Vector.<uint>(this.s_MapHeight,true);
            _loc1_++;
         }
         var _loc2_:Vector.<Vector.<uint>> = IsleCreator.PerlinIsland(this.s_MapWidth,this.s_MapHeight);
         var _loc3_:int = 0;
         var _loc4_:Vector.<int> = new Vector.<int>();
         var _loc5_:Vector.<int> = new Vector.<int>();
         var _loc6_:Boolean = false;
         _loc7_ = 0;
         while(_loc7_ < this.s_MapWidth - 1)
         {
            _loc22_ = 0;
            while(_loc22_ < this.s_MapHeight - 1)
            {
               if(_loc2_[_loc7_][_loc22_] < 35)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Water);
                  this.preview[_loc7_][_loc22_] = this._preview_color_water;
               }
               else if(_loc2_[_loc7_][_loc22_] < 45)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Sand);
                  this.preview[_loc7_][_loc22_] = this._preview_color_sand;
               }
               else if(_loc2_[_loc7_][_loc22_] < 85 - rocky)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Grass);
                  this.preview[_loc7_][_loc22_] = this._preview_color_grass;
               }
               else if(_loc2_[_loc7_][_loc22_] < 115 - rocky)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Ground);
                  this.preview[_loc7_][_loc22_] = this._preview_color_ground;
               }
               else if(_loc2_[_loc7_][_loc22_] < 130 - rocky)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Stonepieces);
                  this.preview[_loc7_][_loc22_] = this._preview_color_rocks1;
               }
               else if(_loc2_[_loc7_][_loc22_] < 135 - rocky)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Stone_half);
                  this.preview[_loc7_][_loc22_] = this._preview_color_rocks2;
               }
               else if(_loc2_[_loc7_][_loc22_] < 175 - rocky)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Stone);
                  this.preview[_loc7_][_loc22_] = this._preview_color_rocks2;
                  _loc4_.push(_loc7_);
                  _loc5_.push(_loc22_);
               }
               else if(_loc2_[_loc7_][_loc22_] < 200 - rocky / 2)
               {
                  _loc3_ = Rndm.integer(0,100);
                  if(_loc3_ > 30)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_darkTerrainStone);
                  }
                  else
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_darkTerrainStone_lava);
                     _loc6_ = true;
                  }
                  this.preview[_loc7_][_loc22_] = this._preview_color_darkTerrain;
               }
               else
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_lava);
                  this.preview[_loc7_][_loc22_] = this._preview_color_lava;
               }
               _loc22_++;
            }
            _loc7_++;
         }
         if(_loc6_ == false)
         {
            _Map.SetBlock(int(Math.floor(this.s_MapWidth / 2)),int(Math.floor(this.s_MapHeight / 2)),BlockTypes.e_darkTerrainStone_lava);
         }
         var _loc8_:int = 3;
         var _loc9_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < this.s_MapWidth - 1)
         {
            _loc22_ = 0;
            while(_loc22_ < this.s_MapHeight - 1)
            {
               if(_Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_Ground.block_numer)
               {
                  _loc3_ = Rndm.integer(0,100);
                  if(_loc3_ == 0)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Stone);
                  }
                  else if(_loc3_ == 1)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Stone_half);
                  }
                  else if(_loc3_ <= 10)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Tree_ground);
                  }
                  else if(_loc3_ <= 15)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Grass_tuft);
                  }
                  else if(_loc3_ <= 16)
                  {
                     _loc3_ = Rndm.integer(0,5);
                     if(_loc3_ < 3)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_BeeHive);
                     }
                  }
                  else if(_loc3_ <= 18)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Mushrooms);
                  }
                  else if(_loc3_ <= 19)
                  {
                     _loc3_ = Rndm.integer(0,5);
                     if(_loc3_ < 2)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.i_Carrot3);
                     }
                     else if(_loc3_ < 3)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.i_Wheat3);
                     }
                     else if(_loc3_ < 4)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Potato_x);
                     }
                     else if(_loc3_ < 5)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Corn_x);
                     }
                     else if(_loc3_ < 6)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Latuk_x);
                     }
                     else if(_loc3_ < 10 && difficulty != 2)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.i_GiftBox1);
                     }
                  }
               }
               else if(_Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_Grass.block_numer)
               {
                  _loc3_ = Rndm.integer(0,100);
                  if(_loc3_ <= 2)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_BerriesStrub);
                  }
                  else if(_loc3_ <= 10)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Strub_grass);
                  }
                  else if(_loc3_ <= 25)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Tree_grass);
                  }
                  else if(_loc3_ <= 27)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Mushrooms);
                  }
                  else if(_loc3_ <= 29)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_FlowerBlue);
                  }
                  else if(_loc3_ <= 31)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_FlowerRed);
                  }
               }
               else if(_Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_Sand.block_numer)
               {
                  _loc3_ = Rndm.integer(0,100);
                  if(_loc3_ <= 15)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Tree_sand);
                  }
                  else if(_loc3_ <= 19)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_sand_cactus);
                  }
                  else if(_loc3_ <= 30)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_sand_decor);
                  }
                  else if(_loc3_ <= 40)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Sand_half);
                  }
               }
               _loc22_++;
            }
            _loc7_++;
         }
         var _loc10_:* = 8;
         var _loc11_:* = 7;
         var _loc12_:* = 6;
         var _loc13_:* = 5;
         while(_loc10_ > 0)
         {
            _loc3_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc3_],_loc5_[_loc3_],BlockTypes.e_StoneCoal);
            _loc4_.removeAt(_loc3_);
            _loc5_.removeAt(_loc3_);
            _loc10_--;
         }
         while(_loc11_ > 0)
         {
            _loc3_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc3_],_loc5_[_loc3_],BlockTypes.e_StoneIron);
            _loc4_.removeAt(_loc3_);
            _loc5_.removeAt(_loc3_);
            _loc11_--;
         }
         while(_loc12_ > 0)
         {
            _loc3_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc3_],_loc5_[_loc3_],BlockTypes.e_StoneTitan);
            _loc4_.removeAt(_loc3_);
            _loc5_.removeAt(_loc3_);
            _loc12_--;
         }
         while(_loc13_ > 0)
         {
            _loc3_ = Rndm.integer(0,_loc5_.length - 1);
            _Map.SetBlock(_loc4_[_loc3_],_loc5_[_loc3_],BlockTypes.e_StoneObsidian);
            _loc4_.removeAt(_loc3_);
            _loc5_.removeAt(_loc3_);
            _loc13_--;
         }
         _loc7_ = 2;
         while(_loc7_ < this.s_MapWidth - 2)
         {
            _loc22_ = 2;
            while(_loc22_ < this.s_MapHeight - 2)
            {
               if(_Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_StoneCoal.block_numer || _Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_StoneIron.block_numer || _Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_StoneTitan.block_numer || _Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_StoneObsidian.block_numer)
               {
                  _loc23_ = -1;
                  while(_loc23_ < 1)
                  {
                     _loc24_ = -1;
                     while(_loc24_ < 1)
                     {
                        _loc3_ = Rndm.integer(0,3);
                        if(_loc3_ < 3)
                        {
                           _Map.SetBlock(_loc7_ + _loc23_,_loc22_ + _loc24_,BlockTypes.GetBlockType(_Map.block_numer[int(_loc7_)][int(_loc22_)]));
                        }
                        _loc24_++;
                     }
                     _loc23_++;
                  }
               }
               _loc22_++;
            }
            _loc7_++;
         }
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         while(_loc18_ < river_count)
         {
            _loc14_ = Rndm.integer(1,this.s_MapWidth - 1);
            _loc15_ = Rndm.integer(1,this.s_MapHeight - 1);
            _loc3_ = Rndm.bit();
            if(_loc3_ == 0)
            {
               _loc16_ = -1;
            }
            else
            {
               _loc16_ = 1;
            }
            _loc3_ = Rndm.bit();
            if(_loc3_ == 0)
            {
               _loc17_ = -1;
            }
            else
            {
               _loc17_ = 1;
            }
            while(_loc14_ > 0 && _loc14_ < this.s_MapWidth - 1 && _loc15_ > 0 && _loc15_ < this.s_MapHeight - 1)
            {
               _loc3_ = Rndm.bit();
               if(_loc3_ == 0)
               {
                  _Map.SetBlock(_loc14_ + _loc16_,_loc15_,BlockTypes.e_Water);
                  this.preview[_loc14_ + _loc16_][_loc15_] = this._preview_color_water;
                  _loc14_ += _loc16_;
                  _loc3_ = Rndm.bit();
                  if(_loc3_ == 0)
                  {
                     _Map.SetBlock(_loc14_,_loc15_ + _loc17_,BlockTypes.e_Water);
                     this.preview[_loc14_][_loc15_ + _loc17_] = this._preview_color_water;
                  }
               }
               else
               {
                  _Map.SetBlock(_loc14_,_loc15_ + _loc17_,BlockTypes.e_Water);
                  this.preview[_loc14_][_loc15_ + _loc17_] = this._preview_color_water;
                  _loc15_ += _loc17_;
                  _loc3_ = Rndm.bit();
                  if(_loc3_ == 0)
                  {
                     _Map.SetBlock(_loc14_ + _loc16_,_loc15_,BlockTypes.e_Water);
                     this.preview[_loc14_ + _loc16_][_loc15_] = this._preview_color_water;
                  }
               }
            }
            _loc18_++;
         }
         var _loc19_:int = this.s_MapWidth / 2;
         var _loc20_:int = this.s_MapHeight / 2;
         _loc7_ = 0;
         while(_loc7_ < this.s_MapWidth - 1)
         {
            _loc22_ = 0;
            while(_loc22_ < this.s_MapHeight - 1)
            {
               _loc3_ = Rndm.integer(0,20);
               if(_Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_lava.block_numer)
               {
                  if(_Map.block_numer[int(_loc7_ - 1)][int(_loc22_)] != BlockTypes.e_lava.block_numer)
                  {
                     _Map.SetBlock(_loc7_ - 1,_loc22_,BlockTypes.e_darkTerrain);
                     this.preview[_loc7_ - 1][_loc22_] = this._preview_color_darkTerrain;
                     if(_loc3_ < 3)
                     {
                        _Map.SetBlock(_loc7_ - 1,_loc22_,BlockTypes.e_CrystalRed);
                     }
                     else if(_loc3_ < 4)
                     {
                        _Map.SetBlock(_loc7_ - 1,_loc22_,BlockTypes.e_DarkChest);
                     }
                  }
                  if(_Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] != BlockTypes.e_lava.block_numer)
                  {
                     _Map.SetBlock(_loc7_,_loc22_ - 1,BlockTypes.e_darkTerrain);
                     this.preview[_loc7_][_loc22_ - 1] = this._preview_color_darkTerrain;
                     if(_loc3_ < 3)
                     {
                        _Map.SetBlock(_loc7_,_loc22_ - 1,BlockTypes.e_CrystalRed);
                     }
                     else if(_loc3_ < 4)
                     {
                        _Map.SetBlock(_loc7_,_loc22_ - 1,BlockTypes.e_DarkChest);
                     }
                  }
                  if(_Map.block_numer[int(_loc7_ + 1)][int(_loc22_)] != BlockTypes.e_lava.block_numer)
                  {
                     _Map.SetBlock(_loc7_ + 1,_loc22_,BlockTypes.e_darkTerrain);
                     this.preview[_loc7_ + 1][_loc22_] = this._preview_color_darkTerrain;
                     if(_loc3_ < 3)
                     {
                        _Map.SetBlock(_loc7_ + 1,_loc22_,BlockTypes.e_CrystalRed);
                     }
                     else if(_loc3_ < 4)
                     {
                        _Map.SetBlock(_loc7_ + 1,_loc22_,BlockTypes.e_DarkChest);
                     }
                  }
                  if(_Map.block_numer[int(_loc7_)][int(_loc22_ + 1)] != BlockTypes.e_lava.block_numer)
                  {
                     this.preview[_loc7_][_loc22_ + 1] = this._preview_color_darkTerrain;
                     _Map.SetBlock(_loc7_,_loc22_ + 1,BlockTypes.e_darkTerrain);
                     if(_loc3_ < 3)
                     {
                        _Map.SetBlock(_loc7_,_loc22_ + 1,BlockTypes.e_CrystalRed);
                     }
                     else if(_loc3_ < 4)
                     {
                        _Map.SetBlock(_loc7_,_loc22_ + 1,BlockTypes.e_DarkChest);
                     }
                  }
               }
               _loc3_ = _loc19_ - Math.abs(_loc7_ - _loc19_) - Rndm.integer(0,2);
               if(_loc3_ < 3)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Water);
                  this.preview[_loc7_][_loc22_] = this._preview_color_water;
               }
               _loc3_ = _loc20_ - Math.abs(_loc22_ - _loc20_) - Rndm.integer(0,2);
               if(_loc3_ < 3)
               {
                  _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Water);
                  this.preview[_loc7_][_loc22_] = this._preview_color_water;
               }
               _loc22_++;
            }
            _loc7_++;
         }
         var _loc21_:Vector.<Point> = new Vector.<Point>();
         _loc7_ = 1;
         while(_loc7_ < this.s_MapWidth - 1)
         {
            _loc22_ = 1;
            while(_loc22_ < this.s_MapHeight - 1)
            {
               if(_Map.block_numer[int(_loc7_ - 1)][int(_loc22_ - 1)] == BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_ + 1)][int(_loc22_ + 1)] == BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_ + 1)][int(_loc22_ - 1)] == BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_ - 1)][int(_loc22_ + 1)] == BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] == BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_)][int(_loc22_ + 1)] == BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_ + 1)][int(_loc22_)] == BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_ - 1)][int(_loc22_)] == BlockTypes.e_Water.block_numer)
               {
                  _loc21_.push(new Point(_loc7_,_loc22_));
               }
               _loc22_++;
            }
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < this.s_MapWidth)
         {
            _loc22_ = 0;
            while(_loc22_ < this.s_MapHeight)
            {
               if(_loc7_ == 0 || _loc22_ == 0 || _loc7_ == this.s_MapWidth - 1 || _loc22_ == this.s_MapHeight - 1)
               {
                  _loc21_.push(new Point(_loc7_,_loc22_));
               }
               if(_loc7_ == 1 || _loc22_ == 1 || _loc7_ == this.s_MapWidth - 2 || _loc22_ == this.s_MapHeight - 2)
               {
                  _loc21_.push(new Point(_loc7_,_loc22_));
               }
               _loc22_++;
            }
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc21_.length)
         {
            _Map.SetBlock(_loc21_[_loc7_].x,_loc21_[_loc7_].y,BlockTypes.e_Water_deep);
            this.preview[_loc21_[_loc7_].x][_loc21_[_loc7_].y] = this._preview_color_water_deep;
            _loc7_++;
         }
         this.MakeTheTribe();
         _loc7_ = 0;
         while(_loc7_ < this.s_MapWidth - 2)
         {
            _loc22_ = 1;
            while(_loc22_ < this.s_MapHeight - 2)
            {
               if(_Map.block_numer[int(_loc7_)][int(_loc22_)] == BlockTypes.e_Water.block_numer)
               {
                  if(_Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] != BlockTypes.e_Papirus_S.block_numer && _Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] != BlockTypes.e_Papirus_M.block_numer && _Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] != BlockTypes.e_Water.block_numer && _Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] != BlockTypes.e_WaterDecor.block_numer && _Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] != BlockTypes.e_Water_deep.block_numer && _Map.block_numer[int(_loc7_)][int(_loc22_ - 1)] != BlockTypes.e_Water_shadow_up.block_numer)
                  {
                     _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Water_shadow_up);
                  }
                  else
                  {
                     _loc3_ = Rndm.integer(0,100);
                     if(_loc3_ < 10)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_WaterDecor);
                     }
                     else if(_loc3_ < 15)
                     {
                        _Map.SetBlock(_loc7_,_loc22_,BlockTypes.e_Papirus_M);
                     }
                  }
               }
               _loc22_++;
            }
            _loc7_++;
         }
      }
      
      private function SearchBlockType(param1:Block) : Point
      {
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.s_MapWidth - 2)
         {
            _loc3_ = 1;
            while(_loc3_ < this.s_MapHeight - 2)
            {
               if(_Map.block_numer[int(_loc2_)][int(_loc3_)] == param1.block_numer)
               {
                  return new Point(_loc2_,_loc3_);
               }
               _loc3_++;
            }
            _loc2_++;
         }
         return null;
      }
      
      private function MakeTheTribe() : void
      {
         var _loc12_:int = 0;
         var _loc1_:Point = this.SearchBlockType(BlockTypes.e_darkTerrainStone_lava);
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:int = _loc1_.x;
         var _loc3_:int = _loc1_.y;
         var _loc4_:Block = BlockTypes.e_darkTerrain;
         var _loc5_:Block = BlockTypes.e_Stonepieces;
         var _loc6_:uint = this._preview_color_darkTerrain;
         var _loc7_:int = 4;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Boolean = Rndm.boolean(0.4);
         var _loc11_:int = _loc2_ - _loc7_;
         while(_loc11_ < _loc2_ + _loc7_)
         {
            _loc12_ = _loc3_ - _loc7_;
            for(; _loc12_ < _loc3_ + _loc7_; _loc12_++)
            {
               _loc8_ = _loc2_ - _loc11_;
               _loc9_ = _loc3_ - _loc12_;
               _loc10_ = Rndm.boolean(0.3);
               if(_loc10_ == false)
               {
                  if(Math.pow(_loc7_,2) < Math.pow(_loc8_,2) + Math.pow(_loc9_,2))
                  {
                     continue;
                  }
                  if(Math.pow(_loc7_,2) <= Math.pow(_loc8_,2) + Math.pow(_loc9_,2))
                  {
                     continue;
                  }
               }
               if(_loc10_ == false)
               {
                  _Map.SetBlock(_loc11_,_loc12_,_loc4_);
               }
               else
               {
                  _Map.SetBlock(_loc11_,_loc12_,_loc5_,_loc5_.block_numer);
               }
            }
            _loc11_++;
         }
         this.MakeHouse(_loc2_ - _loc7_,_loc3_,_house_door_right,_loc4_);
         this.MakeHouse(_loc2_ + _loc7_,_loc3_,_house_door_left,_loc4_);
         this.MakeHouse(_loc2_,_loc3_ - _loc7_,_house_door_bottom,_loc4_);
         _Map.SetBlock(_loc2_,_loc3_,BlockTypes.i_CampfireTribe);
      }
      
      private function MakeHouse(param1:int, param2:int, param3:int, param4:Block) : void
      {
         var _loc11_:int = 0;
         var _loc5_:int = 2;
         if(param1 - _loc5_ < 5 || param1 + _loc5_ > _Map.x_size - 5 || param2 - _loc5_ < 5 || param2 + _loc5_ > _Map.y_size - 5)
         {
            return;
         }
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         switch(param3)
         {
            case _house_door_left:
               _loc6_ = param1 - _loc5_;
               _loc7_ = param2;
               _loc8_ = param1 + _loc5_ - 2;
               _loc9_ = param2 - 1;
               break;
            case _house_door_right:
               _loc6_ = param1 + _loc5_ - 1;
               _loc7_ = param2;
               _loc8_ = param1 - _loc5_ + 1;
               _loc9_ = param2 - 1;
               break;
            case _house_door_bottom:
               _loc6_ = param1 - 1;
               _loc7_ = param2 + _loc5_ - 1;
               _loc8_ = param1;
               _loc9_ = param2 - _loc5_ + 1;
         }
         var _loc10_:int = param1 - _loc5_;
         while(_loc10_ < param1 + _loc5_)
         {
            _loc11_ = param2 - _loc5_;
            while(_loc11_ < param2 + _loc5_)
            {
               if(_loc10_ == param1 - _loc5_ || _loc10_ == param1 + _loc5_ - 1 || _loc11_ == param2 - _loc5_ || _loc11_ == param2 + _loc5_ - 1)
               {
                  if(_loc10_ == _loc6_ && _loc11_ == _loc7_)
                  {
                     _Map.SetBlock(_loc10_,_loc11_,BlockTypes.i_Stone_floor);
                  }
                  else
                  {
                     _Map.SetBlock(_loc10_,_loc11_,BlockTypes.e_darkTerrainStone,BlockTypes.i_Stone_floor.block_numer);
                  }
               }
               else
               {
                  _Map.SetBlock(_loc10_,_loc11_,BlockTypes.i_Stone_floor);
               }
               _loc11_++;
            }
            _loc10_++;
         }
         _Map.SetBlock(_loc8_,_loc9_,BlockTypes.i_Bed_simple,BlockTypes.i_Stone_floor.block_numer);
      }
   }
}

