package world.Managers
{
   import flash.geom.Point;
   import objects.GameObject;
   import objects.blocks.BlockTypes;
   import objects.creatures.*;
   import objects.resources.*;
   import starling.core.Starling;
   import starling.events.Event;
   import system.Events.DateTimeData;
   import system.Events.DropInventoryItem;
   import system.Events.Events;
   import system.Events.Food_HP_Changed;
   import system.Events.NotificationRequest;
   import system.Rndm;
   import ui.inventory;
   import world.Map;
   import world.Universe;
   import world.WorldSettings;
   
   public class Creatures extends IVisualManager
   {
      
      private static var _instance:Creatures;
      
      private var creatures:Vector.<GameObject>;
      
      private var SPAWN:Vector.<CreatureSpawn>;
      
      private var Creature_Types:CreatureTypes;
      
      public var Hero:CreatureBase;
      
      public var FreePositionSearchTries:Vector.<int> = new Vector.<int>();
      
      internal var updateTargetsTimeSpent:Number = 0;
      
      internal var updateTargetsTimeMax:int = 1;
      
      public function Creatures()
      {
         super();
         this.Creature_Types = new CreatureTypes();
         this.MakeSpawn();
         Starling.current.stage.addEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
         _instance = this;
      }
      
      public static function SpawnMob(param1:CreatureType) : void
      {
         var _loc3_:CreatureBase = null;
         var _loc4_:CreatureBase = null;
         if(_instance == null || _instance.Hero == null)
         {
            return;
         }
         var _loc2_:Point = _instance.FindFreeNearestCell(_instance.Hero.X,_instance.Hero.Y,param1);
         if(param1._population >= param1._population_max)
         {
            for each(_loc3_ in _instance.VisualObjectsList)
            {
               if(_loc3_.Type.typeId == param1.typeId)
               {
                  if(!(_instance.Hero == null || _instance.Hero.killed))
                  {
                     if(_instance.Hero.X > _loc3_.X + 10 || _instance.Hero.X < _loc3_.X - 10 || _instance.Hero.Y > _loc3_.Y + 10 || _instance.Hero.Y < _loc3_.Y - 10)
                     {
                        _loc3_.SetPosition(_loc2_.x,_loc2_.y);
                        Starling.current.stage.dispatchEventWith(Events.CREATURE_SPAWNED,true,param1);
                        break;
                     }
                  }
               }
            }
         }
         else
         {
            if(!param1._boss_creature)
            {
               if(param1.typeId == CreatureTypes.TheFishGreenCreature.typeId || param1.typeId == CreatureTypes.TheFishSilverCreature.typeId)
               {
                  _loc4_ = new FishCreature(param1);
               }
               else if(param1.typeId == CreatureTypes.Aborigine.typeId)
               {
                  _loc4_ = new AborigineCreature(param1);
               }
               else
               {
                  _loc4_ = new CreatureBase(param1);
               }
            }
            else
            {
               _loc4_ = new BossCreature(param1);
            }
            _loc4_.Manager = _instance;
            _instance.FindFreePosition(_loc4_);
            _instance.VisualObjectsList.push(_loc4_);
            _loc4_.SetPosition(_loc2_.x,_loc2_.y);
         }
      }
      
      private function OnDateTimeChanged(param1:Event, param2:DateTimeData) : *
      {
         if(param2._hour == 22)
         {
            this.CheckPopulation();
         }
         if(param2._hour == 9)
         {
            this.CheckPopulationCratchs();
         }
         if(param2._hour == 13)
         {
            this.HealAllCreaures();
         }
      }
      
      private function HealAllCreaures() : void
      {
         var _loc4_:CreatureBase = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in VisualObjectsList)
         {
            if(_loc4_._rendered_ == false)
            {
               _loc3_++;
            }
            else
            {
               _loc2_++;
               if(_loc4_.HP != _loc4_.HP_max)
               {
                  _loc1_++;
                  _loc4_.HP = _loc4_.HP_max;
               }
            }
         }
      }
      
      private function CheckPopulationCratchs() : *
      {
         var _loc1_:CreatureBase = null;
         var _loc10_:CreatureBase = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:Boolean = false;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:ResourceType = null;
         var _loc20_:CreatureBase = null;
         if(this.SPAWN == null)
         {
            return;
         }
         var _loc2_:Vector.<CreatureTypeCounter> = new Vector.<CreatureTypeCounter>();
         var _loc3_:int = 5;
         var _loc4_:int = 0;
         var _loc5_:int = Map._Map.block_numer.length - 1;
         var _loc6_:int = 0;
         var _loc7_:int = Map._Map.block_numer[0].length - 1;
         var _loc8_:int = 0;
         var _loc9_:int = _loc4_;
         while(_loc9_ < _loc5_)
         {
            _loc13_ = _loc6_;
            while(_loc13_ < _loc7_)
            {
               if(Map._Map.block_numer[int(_loc9_)][int(_loc13_)] == BlockTypes.i_Cratch.block_numer)
               {
                  for each(_loc10_ in VisualObjectsList)
                  {
                     if(_loc10_.Type.can_be_pet && _loc10_.cratchChecked == false && _loc10_.Type.house_animal == false)
                     {
                        if(_loc10_.X > _loc9_ - _loc3_ && _loc10_.X < _loc9_ + _loc3_ && _loc10_.Y < _loc13_ + _loc3_ && _loc10_.Y > _loc13_ - _loc3_)
                        {
                           _loc15_ = false;
                           _loc14_ = 0;
                           while(_loc14_ < _loc2_.length)
                           {
                              if(_loc2_[_loc14_]._type.typeId == _loc10_.Type.typeId)
                              {
                                 ++_loc2_[_loc14_]._counter;
                                 _loc15_ = true;
                                 if(this.CheckFreeSpaceNearCreature(_loc10_.X,_loc10_.Y) >= 2)
                                 {
                                    _loc2_[_loc14_]._pos.push(new Point(_loc10_.X,_loc10_.Y));
                                    break;
                                 }
                              }
                              _loc14_++;
                           }
                           if(_loc15_ == false)
                           {
                              _loc2_.push(new CreatureTypeCounter(_loc10_.Type,1));
                              _loc2_[0]._pos.push(new Point(_loc10_.X,_loc10_.Y));
                           }
                        }
                     }
                     _loc10_.cratchChecked = true;
                  }
                  _loc14_ = 0;
                  while(_loc14_ < _loc2_.length)
                  {
                     if(_loc2_[_loc14_]._counter > 1)
                     {
                        _loc17_ = _loc16_ = _loc2_[_loc14_]._counter / 2;
                        _loc18_ = 0;
                        while(_loc18_ < this.SPAWN.length)
                        {
                           if(this.SPAWN[_loc18_]._type.typeId == _loc2_[_loc14_]._type.typeId)
                           {
                              if(_loc2_[_loc14_]._type._population >= this.SPAWN[_loc18_]._max_count)
                              {
                                 for each(_loc10_ in VisualObjectsList)
                                 {
                                    if(_loc10_.Type.typeId == _loc2_[_loc14_]._type.typeId)
                                    {
                                       if(!(this.Hero == null || this.Hero.killed))
                                       {
                                          if(this.Hero.X > _loc10_.X + 10 || this.Hero.X < _loc10_.X - 10 || this.Hero.Y > _loc10_.Y + 10 || this.Hero.Y < _loc10_.Y - 10)
                                          {
                                             _loc10_.SetPosition(_loc2_[_loc14_]._pos[_loc12_].x,_loc2_[_loc14_]._pos[_loc12_].y);
                                             Starling.current.stage.dispatchEventWith(Events.CREATURE_SPAWNED,true,_loc2_[_loc14_]._type);
                                             break;
                                          }
                                       }
                                    }
                                 }
                              }
                              else if(_loc2_[_loc14_]._type._population - 1 < this.SPAWN[_loc18_]._max_count)
                              {
                                 _loc12_ = 0;
                                 while(_loc12_ < Math.min(_loc17_,_loc2_[_loc14_]._pos.length))
                                 {
                                    _loc1_ = new CreatureBase(_loc2_[_loc14_]._type);
                                    _loc1_.Manager = this;
                                    _loc1_.SetPosition(_loc2_[_loc14_]._pos[_loc12_].x,_loc2_[_loc14_]._pos[_loc12_].y);
                                    VisualObjectsList.push(_loc1_);
                                    _loc8_++;
                                    Starling.current.stage.dispatchEventWith(Events.CREATURE_SPAWNED,true,_loc2_[_loc14_]._type);
                                    _loc12_++;
                                 }
                              }
                           }
                           _loc18_++;
                        }
                     }
                     _loc14_++;
                  }
               }
               _loc13_++;
            }
            _loc9_++;
         }
         for each(_loc10_ in VisualObjectsList)
         {
            _loc10_.cratchChecked = false;
         }
         if(Universe.chests != null)
         {
            for each(_loc10_ in VisualObjectsList)
            {
               if(_loc10_.Type.house_animal)
               {
                  if(Universe.chests.SearchChest(_loc10_.X - 2,_loc10_.Y - 2,_loc10_.X + 2,_loc10_.Y + 2,_loc10_.Type.house_block_number).length > 0)
                  {
                     _loc19_ = _loc10_.Type.house_resource_spawn;
                     if(ResourceTypes.CheckCanDropTreasure(ResourceTypes.treasure_tuki))
                     {
                        _loc19_ = ResourceTypes.treasure_tuki;
                     }
                     if(!Universe.chests.FindChestTypeAndPlaceItem(_loc10_.X - 2,_loc10_.Y - 2,_loc10_.X + 2,_loc10_.Y + 2,_loc10_.Type.house_block_number,_loc19_))
                     {
                        if(this.CheckFreeSpaceNearCreature(_loc10_.X,_loc10_.Y) >= 2)
                        {
                           if(Rndm.integer(0,10) > 5)
                           {
                              if(_loc10_.Type._population >= _loc10_.Type._population_max)
                              {
                                 for each(_loc20_ in VisualObjectsList)
                                 {
                                    if(_loc20_.Type.typeId == _loc10_.Type.typeId)
                                    {
                                       if(!(this.Hero == null || this.Hero.killed))
                                       {
                                          if(this.Hero.X > _loc20_.X + 10 || this.Hero.X < _loc20_.X - 10 || this.Hero.Y > _loc20_.Y + 10 || this.Hero.Y < _loc20_.Y - 10)
                                          {
                                             _loc20_.SetPosition(_loc10_.X,_loc10_.Y);
                                             Starling.current.stage.dispatchEventWith(Events.CREATURE_SPAWNED,true,_loc10_.Type);
                                             break;
                                          }
                                       }
                                    }
                                 }
                              }
                              else if(_loc10_.Type._population - 1 < _loc10_.Type._population_max)
                              {
                                 _loc1_ = new CreatureBase(_loc10_.Type);
                                 _loc1_.Manager = this;
                                 _loc1_.SetPosition(_loc10_.X,_loc10_.Y);
                                 VisualObjectsList.push(_loc1_);
                                 _loc8_++;
                                 Starling.current.stage.dispatchEventWith(Events.CREATURE_SPAWNED,true,_loc10_.Type);
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         var _loc11_:int = int(_loc2_.length);
         _loc12_ = 0;
         while(_loc12_ < _loc11_)
         {
            _loc2_[_loc12_].Destroy();
            _loc2_[_loc12_] = null;
            _loc12_++;
         }
         _loc2_ = null;
         _loc1_ = null;
      }
      
      private function CheckFreeSpaceNearCreature(param1:int, param2:int) : int
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = -1;
         while(_loc4_ < 1)
         {
            _loc5_ = -1;
            while(_loc5_ < 1)
            {
               if(!(_loc4_ == 0 && _loc5_ == 0))
               {
                  if(Math.abs(_loc4_) != Math.abs(_loc5_))
                  {
                     if(Map._Map.walkable[int(param1 + _loc4_)][int(param2 + _loc5_)] && this.CheckCellFree(int(param1 + _loc4_),int(param2 + _loc5_)))
                     {
                        _loc3_++;
                     }
                  }
               }
               _loc5_++;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function CheckPopulation() : void
      {
         var _loc2_:CreatureBase = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(this.SPAWN == null)
         {
            return;
         }
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < CreatureTypes.Types.length)
         {
            _loc4_ = 0;
            while(_loc4_ < this.SPAWN.length)
            {
               if(CreatureTypes.Types[_loc3_].typeId == this.SPAWN[_loc4_]._type.typeId)
               {
                  _loc5_ = 0;
                  for(; CreatureTypes.Types[_loc3_]._population < this.SPAWN[_loc4_]._max_count && _loc5_ < this.SPAWN[_loc4_]._growth; _loc5_++)
                  {
                     if(CreatureTypes.Types[_loc3_].typeId == CreatureTypes.TheFishGreenCreature.typeId || CreatureTypes.Types[_loc3_].typeId == CreatureTypes.TheFishSilverCreature.typeId)
                     {
                        _loc2_ = new FishCreature(CreatureTypes.Types[_loc3_]);
                     }
                     else
                     {
                        if(CreatureTypes.Types[_loc3_].typeId == CreatureTypes.Aborigine.typeId)
                        {
                           _loc2_ = new AborigineCreature(CreatureTypes.Types[_loc3_]);
                           _loc2_.Manager = this;
                           if((_loc2_ as AborigineCreature).PlaceInTribe() == false)
                           {
                              this.FindFreePosition(_loc2_);
                           }
                           continue;
                        }
                        if(CreatureTypes.Types[_loc3_]._boss_creature)
                        {
                           _loc2_ = new BossCreature(CreatureTypes.Types[_loc3_]);
                        }
                        else
                        {
                           _loc2_ = new CreatureBase(CreatureTypes.Types[_loc3_]);
                        }
                     }
                     _loc2_.Manager = this;
                     if(CreatureTypes.Types[_loc3_].behavior == CreatureBehavior._Monster && CreatureTypes.Types[_loc3_]._nightCreature)
                     {
                        if(this.FindFreeMosterPosition(_loc2_) == false)
                        {
                           this.FindFreePosition(_loc2_);
                        }
                     }
                     else
                     {
                        this.FindFreePosition(_loc2_);
                     }
                     VisualObjectsList.push(_loc2_);
                     _loc1_++;
                  }
               }
               _loc4_++;
            }
            _loc3_++;
         }
         _loc2_ = null;
      }
      
      public function Unload() : void
      {
         var _loc1_:CreatureBase = null;
         _instance = null;
         for each(_loc1_ in VisualObjectsList)
         {
            _loc1_.Destroy();
            _loc1_ = null;
         }
         this.Hero.Destroy();
         this.Hero = null;
         VisualObjectsList = null;
         this.SPAWN = null;
         Starling.current.stage.removeEventListener(Events.DATE_TIME_CHANGED,this.OnDateTimeChanged);
      }
      
      public function Save() : CreatureSave
      {
         var _loc1_:CreatureSave = new CreatureSave();
         _loc1_.InsertCreatures(VisualObjectsList);
         return _loc1_;
      }
      
      public function Load(param1:CreatureSave) : void
      {
         var _loc4_:CreatureBase = null;
         VisualObjectsList = param1.GetCreatures();
         var _loc2_:int = 0;
         var _loc3_:int = int(VisualObjectsList.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = VisualObjectsList[_loc2_] as CreatureBase;
            if(_loc4_ is HeroCreature)
            {
               this.Hero = _loc4_;
            }
            _loc4_.Manager = this;
            _loc2_++;
         }
      }
      
      public function MakeSpawn() : void
      {
         var _loc2_:CreatureSpawn = null;
         this.SPAWN = new Vector.<CreatureSpawn>();
         var _loc1_:int = 1;
         if(WorldSettings.creatures_nightmare == 1)
         {
            _loc1_ = 2;
         }
         if(WorldSettings.creatures_neutral == 1)
         {
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.RabbitCreature,20,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.SwineCreature,20,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.InsectCreature,20,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.HenCreature,20,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.KrabCreature,20,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.TheFishGreenCreature,20,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.TheFishSilverCreature,20,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.FlowerCreature,10 * _loc1_,1 * _loc1_));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.SlimeCreature,20,1 * _loc1_));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.LichCreature,7,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.WoodGoblin,10,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.QueenSpiderCreature,5,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.WolfCreature,20,1 * _loc1_));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.SpiderCreature,23,1 * _loc1_));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.YetiCreature,5,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.Aborigine,3,1));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.BatCreature,40,5 * _loc1_));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.SkeliCreature,40,5 * _loc1_));
            AborigineCreature.TribeCenterSearched = false;
         }
         if(WorldSettings.creatures_mosters == 1)
         {
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.SwamperCreature,30,1 * _loc1_));
            this.SPAWN.push(new CreatureSpawn(CreatureTypes.MushroomCreature,30,1 * _loc1_));
         }
         for each(_loc2_ in this.SPAWN)
         {
            _loc2_._type._population_max = _loc2_._max_count;
         }
      }
      
      public function AddCreature(param1:CreatureType, param2:int, param3:int, param4:CreatureBase = null) : void
      {
         var _loc5_:CreatureBase = new CreatureBase(param1);
         _loc5_.Manager = this;
         _loc5_.SetPosition(param2,param3);
         VisualObjectsList.push(_loc5_);
         _loc5_.TargetCreature = param4;
      }
      
      public function MakeNewUnder() : void
      {
      }
      
      public function MakeNew() : void
      {
         var _loc1_:CreatureBase = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         VisualObjectsList = new Vector.<GameObject>();
         this.Hero = new HeroCreature(CreatureTypes.HeroCreature);
         this.Hero.Visible = true;
         this.Hero.Manager = this;
         this.FindFreePosition(this.Hero,0,true);
         VisualObjectsList.push(this.Hero);
         if(WorldSettings.creatures_neutral == 1)
         {
            _loc2_ = 0;
            while(_loc2_ < 20)
            {
               _loc1_ = new CreatureBase(CreatureTypes.RabbitCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 20)
            {
               _loc1_ = new CreatureBase(CreatureTypes.HenCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 20)
            {
               _loc1_ = new CreatureBase(CreatureTypes.KrabCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 20)
            {
               _loc1_ = new CreatureBase(CreatureTypes.SwineCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 20)
            {
               _loc1_ = new CreatureBase(CreatureTypes.InsectCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
            _loc3_ = 5;
            if(WorldSettings.creatures_mosters == 1)
            {
               _loc3_ = 10;
            }
            if(WorldSettings.creatures_nightmare == 1)
            {
               _loc3_ = 20;
            }
            _loc2_ = 0;
            while(_loc2_ < _loc3_)
            {
               _loc1_ = new CreatureBase(CreatureTypes.FlowerCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 20)
            {
               _loc1_ = new FishCreature(CreatureTypes.TheFishGreenCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 20)
            {
               _loc1_ = new FishCreature(CreatureTypes.TheFishSilverCreature);
               _loc1_.Manager = this;
               this.FindFreePosition(_loc1_);
               VisualObjectsList.push(_loc1_);
               _loc2_++;
            }
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new AborigineCreature(CreatureTypes.Aborigine);
            _loc1_.Manager = this;
            if((_loc1_ as AborigineCreature).PlaceInTribe() == false)
            {
               this.FindFreePosition(_loc1_);
            }
            VisualObjectsList.push(_loc1_);
            _loc1_.SetTool(ResourceTypes.res_Knife_iron);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 25)
         {
            _loc1_ = new CreatureBase(CreatureTypes.SkeliCreature);
            _loc1_.Manager = this;
            this.FindFreePosition(_loc1_);
            VisualObjectsList.push(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 25)
         {
            _loc1_ = new CreatureBase(CreatureTypes.BatCreature);
            _loc1_.Manager = this;
            this.FindFreePosition(_loc1_);
            VisualObjectsList.push(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 20)
         {
            _loc1_ = new CreatureBase(CreatureTypes.WolfCreature);
            _loc1_.Manager = this;
            this.FindFreePosition(_loc1_);
            VisualObjectsList.push(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 20)
         {
            _loc1_ = new CreatureBase(CreatureTypes.SpiderCreature);
            _loc1_.Manager = this;
            this.FindFreePosition(_loc1_);
            VisualObjectsList.push(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new BossCreature(CreatureTypes.YetiCreature);
            _loc1_.Manager = this;
            this.FindFreePosition(_loc1_);
            VisualObjectsList.push(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new BossCreature(CreatureTypes.QueenSpiderCreature);
            _loc1_.Manager = this;
            this.FindFreePosition(_loc1_);
            VisualObjectsList.push(_loc1_);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new BossCreature(CreatureTypes.WoodGoblin);
            _loc1_.Manager = this;
            this.FindFreePosition(_loc1_);
            VisualObjectsList.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function FindFreePosition(param1:CreatureBase, param2:int = 0, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         if(Map._Map != null)
         {
            _loc4_ = true;
            _loc5_ = 0;
            _loc6_ = 0;
            _loc7_ = 1;
            _loc8_ = Map._Map.x_size - 1;
            _loc9_ = 1;
            _loc10_ = Map._Map.y_size / 2 - 1;
            if(param1.Type._undergroundCreature)
            {
               param2 = 1;
            }
            if(param2 == 1 && param3 == false)
            {
               _loc9_ = Map._Map.y_size / 2 + 1;
               _loc10_ = Map._Map.y_size - 1;
            }
            else if(param2 == 0 && param3 == true)
            {
               _loc7_ = Map._Map.x_size * 0.3;
               _loc8_ = Map._Map.x_size - 1 - Map._Map.x_size * 0.3;
               _loc9_ = Map._Map.y_size / 2 * 0.3;
               _loc10_ = Map._Map.y_size / 2 - 1 - Map._Map.y_size / 2 * 0.3;
            }
            else if(param2 == 1 && param3 == true)
            {
               _loc7_ = Map._Map.x_size * 0.3;
               _loc8_ = Map._Map.x_size - 1 - Map._Map.x_size * 0.3;
               _loc9_ = Map._Map.y_size / 2 + Map._Map.y_size / 2 * 0.3;
               _loc10_ = Map._Map.y_size - 1 - Map._Map.y_size / 2 * 0.3;
            }
            _loc11_ = 0;
            while(_loc4_)
            {
               _loc5_ = Rndm.integer(_loc7_,_loc8_);
               _loc6_ = Rndm.integer(_loc9_,_loc10_);
               if(this.Hero != null)
               {
                  if(_loc5_ < this.Hero.X + 6 && _loc5_ > this.Hero.X - 6 && _loc6_ < this.Hero.Y + 6 && _loc6_ > this.Hero.Y - 6)
                  {
                     continue;
                  }
               }
               if(this.CheckWalkable(_loc5_,_loc6_,param1.Type.ground_water_type))
               {
                  if(this.CheckCellFree(_loc5_,_loc6_))
                  {
                     if(param3)
                     {
                        if(Map._Map.block_numer[int(_loc5_)][int(_loc6_)] != BlockTypes.e_Grass.block_numer)
                        {
                           continue;
                        }
                     }
                     if(param1.Type.prefered_block_number > 0 && _loc11_ < 30)
                     {
                        if(param1.Type.prefered_block_number != Map._Map.block_numer[int(_loc5_)][int(_loc6_)])
                        {
                           _loc11_++;
                           continue;
                        }
                     }
                     if(param1.Type.prefered_block_number > 0)
                     {
                        this.FreePositionSearchTries.push(_loc11_);
                     }
                     _loc4_ = false;
                     param1.SetPosition(_loc5_,_loc6_);
                  }
               }
            }
         }
      }
      
      private function FindFreeMosterPosition(param1:CreatureBase) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(Map._Map != null)
         {
            _loc2_ = true;
            _loc3_ = 0;
            _loc4_ = 0;
            _loc5_ = 0;
            _loc6_ = 20;
            while(_loc2_)
            {
               _loc3_ = Rndm.integer(Math.max(1,this.Hero.X - 10),Math.min(Map._Map.x_size - 1,this.Hero.X + 10));
               _loc4_ = Rndm.integer(Math.max(1,this.Hero.Y - 10),Math.min(Map._Map.y_size - 1,this.Hero.Y + 10));
               if(this.Hero != null)
               {
                  if(_loc3_ < this.Hero.X + 6 && _loc3_ > this.Hero.X - 6 && _loc4_ < this.Hero.Y + 6 && _loc4_ > this.Hero.Y - 6)
                  {
                     continue;
                  }
               }
               if(this.CheckWalkable(_loc3_,_loc4_,param1.Type.ground_water_type))
               {
                  if(this.CheckCellFree(_loc3_,_loc4_))
                  {
                     if(this.CheckDarkCell(_loc3_,_loc4_))
                     {
                        _loc2_ = false;
                        param1.SetPosition(_loc3_,_loc4_);
                     }
                  }
               }
               if(++_loc5_ > _loc6_)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      public function FindTeleportPoint(param1:int, param2:int, param3:int, param4:int) : Point
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Vector.<Point> = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         while(true)
         {
            _loc5_ = Math.max(0,param1 - param3);
            _loc6_ = Math.min(Map._Map.x_size - 1,param1 + param3);
            _loc7_ = Math.max(0,param2 - param3);
            _loc8_ = Math.min(Map._Map.y_size - 1,param2 + param3);
            _loc9_ = new Vector.<Point>();
            _loc10_ = _loc5_;
            while(_loc10_ < _loc6_)
            {
               _loc11_ = _loc7_;
               while(_loc11_ < _loc8_)
               {
                  if(this.CheckCellFree(_loc10_,_loc11_) && this.CheckWalkable(_loc10_,_loc11_,param4))
                  {
                     _loc9_.push(new Point(_loc10_,_loc11_));
                  }
                  _loc11_++;
               }
               _loc10_++;
            }
            if(_loc9_.length > 0)
            {
               break;
            }
            param3--;
            if(param3 < 2)
            {
               return new Point(param1,param2);
            }
         }
         _loc12_ = Rndm.integer(0,_loc9_.length - 1);
         return _loc9_[int(_loc12_)];
      }
      
      public function SpawnBaseAcolyte(param1:int, param2:int, param3:CreatureType, param4:int) : void
      {
         var _loc5_:CreatureBase = null;
         var _loc7_:Point = null;
         var _loc6_:int = 0;
         while(_loc6_ < param4)
         {
            _loc5_ = new CreatureBase(param3);
            _loc5_.Manager = this;
            _loc7_ = this.FindFreeNearestCell(param1,param2,param3);
            _loc5_.SetPosition(_loc7_.x,_loc7_.y);
            VisualObjectsList.push(_loc5_);
            Starling.current.stage.dispatchEventWith(Events.TELEPORT_EFFECT,true,new Point(_loc7_.x,_loc7_.y));
            _loc6_++;
         }
      }
      
      public function FindRespawnPoint() : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Point = null;
         var _loc1_:Point = new Point(0,0);
         var _loc2_:int = 99999;
         var _loc3_:int = 1;
         while(_loc3_ < Map._Map.x_size - 2)
         {
            _loc4_ = 1;
            while(_loc4_ < Map._Map.y_size - 2)
            {
               if(Map._Map.block_numer[int(_loc3_)][int(_loc4_)] == BlockTypes.i_Bed.block_numer)
               {
                  _loc5_ = Math.sqrt(Math.pow(this.Hero.X - _loc3_,2) + Math.pow(this.Hero.Y - _loc4_,2));
                  if(_loc5_ < _loc2_)
                  {
                     _loc1_.x = _loc3_;
                     _loc1_.y = _loc4_;
                     _loc2_ = _loc5_;
                  }
               }
               _loc4_++;
            }
            _loc3_++;
         }
         if(_loc2_ != 99999)
         {
            _loc6_ = this.FindFreeNearestCell(_loc1_.x,_loc1_.y,this.Hero.Type);
            if(_loc6_ != null)
            {
               this.Hero.SetPosition(_loc6_.x,_loc6_.y);
               this.Hero.X_dest_long_path = _loc6_.x;
               this.Hero.Y_dest_long_path = _loc6_.y;
               return true;
            }
            return false;
         }
         return false;
      }
      
      public function FindFreeNearestCell(param1:int, param2:int, param3:CreatureType) : Point
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Vector.<Point> = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc4_:int = 1;
         while(true)
         {
            _loc5_ = Math.max(0,param1 - _loc4_);
            _loc6_ = Math.min(Map._Map.x_size - 1,param1 + _loc4_);
            _loc7_ = Math.max(0,param2 - _loc4_);
            _loc8_ = Math.min(Map._Map.y_size - 1,param2 + _loc4_);
            _loc9_ = new Vector.<Point>();
            _loc10_ = _loc5_;
            while(_loc10_ <= _loc6_)
            {
               _loc11_ = _loc7_;
               while(_loc11_ <= _loc8_)
               {
                  if(this.CheckCellFree(_loc10_,_loc11_) && this.CheckWalkable(_loc10_,_loc11_,param3.ground_water_type))
                  {
                     _loc9_.push(new Point(_loc10_,_loc11_));
                  }
                  _loc11_++;
               }
               _loc10_++;
            }
            if(_loc9_.length > 0)
            {
               break;
            }
            if(++_loc4_ > 10)
            {
               return null;
            }
         }
         _loc12_ = Rndm.integer(0,_loc9_.length - 1);
         return _loc9_[int(_loc12_)];
      }
      
      public function FindTribeCenter() : Point
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         var _loc1_:int = 10;
         while(_loc1_ < Map._Map.x_size - 12)
         {
            _loc2_ = 10;
            while(_loc2_ < Map._Map.y_size - 12)
            {
               if(Map._Map.block_numer[int(_loc1_)][int(_loc2_)] == BlockTypes.i_CampfireTribe.block_numer)
               {
                  return new Point(_loc1_,_loc2_);
               }
               _loc2_++;
            }
            _loc1_++;
         }
         return null;
      }
      
      public function CheckCellFree(param1:int, param2:int) : Boolean
      {
         var _loc6_:CreatureBase = null;
         var _loc3_:Boolean = true;
         if(this.Hero != null)
         {
            if(this.Hero.X == param1 && this.Hero.Y == param2 || this.Hero.X_dest == param1 && this.Hero.Y_dest == param2)
            {
               return false;
            }
         }
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc4_ = 0;
         _loc5_ = int(VisualObjectsList.length);
         while(_loc4_ < _loc5_)
         {
            _loc6_ = VisualObjectsList[int(_loc4_)] as CreatureBase;
            if(_loc6_ != null)
            {
               if(_loc6_.X <= param1 && _loc6_.X + (_loc6_._XSize - 1) >= param1 && _loc6_.Y <= param2 && _loc6_.Y + (_loc6_._YSize - 1) >= param2 || _loc6_.X_dest <= param1 && _loc6_.X_dest + (_loc6_._XSize - 1) >= param1 && _loc6_.Y_dest <= param2 && _loc6_.Y_dest + (_loc6_._YSize - 1) >= param2)
               {
                  return false;
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function GetCreatureInCell(param1:int, param2:int) : CreatureBase
      {
         var _loc5_:CreatureBase = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         _loc4_ = int(VisualObjectsList.length);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = VisualObjectsList[int(_loc3_)] as CreatureBase;
            if(_loc5_ != null)
            {
               if(_loc5_.X <= param1 && _loc5_.X + (_loc5_._XSize - 1) >= param1 && _loc5_.Y <= param2 && _loc5_.Y + (_loc5_._YSize - 1) >= param2 || _loc5_.X_dest <= param1 && _loc5_.X_dest + (_loc5_._XSize - 1) >= param1 && _loc5_.Y_dest <= param2 && _loc5_.Y_dest + (_loc5_._YSize - 1) >= param2)
               {
                  return _loc5_;
               }
            }
            _loc3_++;
         }
         for each(_loc5_ in VisualObjectsList)
         {
            if(_loc5_.X <= param1 && _loc5_.X + (_loc5_._XSize - 1) >= param1 && _loc5_.Y <= param2 && _loc5_.Y + (_loc5_._YSize - 1) >= param2 || _loc5_.X_dest <= param1 && _loc5_.X_dest + (_loc5_._XSize - 1) >= param1 && _loc5_.Y_dest <= param2 && _loc5_.Y_dest + (_loc5_._YSize - 1) >= param2)
            {
               return _loc5_;
            }
         }
         return null;
      }
      
      public function CheckDarkCell(param1:int, param2:int) : Boolean
      {
         if(param1 < 1 || param1 > Map._Map.x_size - 2 || param2 < 1 || param2 > Map._Map.y_size - 2)
         {
            return false;
         }
         return Map._Map.fov_map[int(param1)][int(param2)] == 0 && (Map._Map._MapDiscover[int(param1)][int(param2)] == TimeManager.CurrentColor || Map._Map._MapDiscover[int(param1)][int(param2)] == 0);
      }
      
      public function CheckWalkable(param1:int, param2:int, param3:int = 0) : Boolean
      {
         if(param1 < 1 || param1 > Map._Map.x_size - 2 || param2 < 1 || param2 > Map._Map.y_size - 2)
         {
            return false;
         }
         if(param3 == CreatureType._type_only_water || param3 == CreatureType._type_ground_water)
         {
            if(Map._Map.block_numer[int(param1)][int(param2)] == BlockTypes.e_Water.block_numer || Map._Map.block_numer[int(param1)][int(param2)] == BlockTypes.e_Water_shadow_up.block_numer)
            {
               return true;
            }
         }
         if(param3 == CreatureType._type_only_water)
         {
            return false;
         }
         return Map._Map.walkable[int(param1)][int(param2)];
      }
      
      public function SetDamage(param1:int, param2:int, param3:int, param4:DamageType) : String
      {
         var _loc7_:CreatureBase = null;
         var _loc8_:EquipmentResultProprty = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:DropInventoryItem = null;
         var _loc5_:String = "";
         var _loc6_:int = 0;
         for each(_loc7_ in VisualObjectsList)
         {
            if(_loc7_.X == param1 && _loc7_.Y == param2 || _loc7_.X_dest == param1 && _loc7_.Y_dest == param2)
            {
               _loc6_++;
               if(_loc7_ is HeroCreature)
               {
                  if(inventory.equipment_properties == null || inventory.equipment_properties.props == null)
                  {
                     return "";
                  }
                  for each(_loc8_ in inventory.equipment_properties.props)
                  {
                     if(_loc8_._type._id == EquipmentProperties._dodge._id && param4.Name != DamageType.MAGIC.Name)
                     {
                        _loc9_ = Rndm.integer(0,100);
                        if(_loc9_ <= _loc8_._value)
                        {
                           return lang.menu[74];
                        }
                     }
                     else if(_loc8_._type._id == EquipmentProperties._magic_armor._id && param4.Name == DamageType.MAGIC.Name)
                     {
                        param3 -= _loc8_._value;
                     }
                     else if(_loc8_._type._id == EquipmentProperties._armor._id && param4.Name != DamageType.MAGIC.Name)
                     {
                        param3 -= _loc8_._value;
                     }
                     else if(_loc8_._type._id == EquipmentProperties._resist_dark._id && param4.Name == DamageType.DARK.Name || _loc8_._type._id == EquipmentProperties._resist_fire._id && param4.Name == DamageType.FIRE.Name || _loc8_._type._id == EquipmentProperties._resist_poison._id && param4.Name == DamageType.POISON.Name || _loc8_._type._id == EquipmentProperties._resist_cold._id && param4.Name == DamageType.FROST.Name)
                     {
                        param3 -= int(Math.floor(Number(param3) * Number(_loc8_._value) / 100));
                     }
                  }
                  if(param4.Name == DamageType.WEB.Name)
                  {
                     _loc7_._slow_timer = 3;
                  }
                  if(param3 <= 0)
                  {
                     _loc10_ = Rndm.integer(0,2);
                     if(_loc10_ == 0)
                     {
                        param3 = 1;
                     }
                     else
                     {
                        param3 = 0;
                     }
                  }
                  _loc5_ = param3.toString();
               }
               _loc7_.Hit(param3,null);
               if(_loc7_ is HeroCreature)
               {
                  Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_hp,_loc7_.HP,_loc7_.HP_max));
                  if(_loc7_.HP <= 0)
                  {
                     if(this.FindRespawnPoint())
                     {
                        _loc7_.HP = _loc7_.HP_max / 3;
                        Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_hp,_loc7_.HP,_loc7_.HP_max));
                        Starling.current.stage.dispatchEventWith(Events.LIGHT_UPDATE_REQUEST,true,null);
                        Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[26],lang.notifications[26],ResourceTypes.res_PlayerSkull._texture,"NoID"));
                     }
                     else
                     {
                        _loc11_ = new DropInventoryItem(ResourceTypes.res_PlayerSkull,1,1,false);
                        Starling.current.stage.dispatchEventWith(Events.DROP_INVENTORY_ITEM,true,_loc11_);
                        Starling.current.stage.dispatchEventWith(Events.NOTIFICATION_REQUEST,true,new NotificationRequest(lang.notifications[15],lang.notifications[16],ResourceTypes.res_PlayerSkull._texture,"NoID"));
                        Starling.current.stage.dispatchEventWith(Events.DATE_TIME_CHANGED,true,new DateTimeData(4294901760,0,666,0));
                     }
                  }
               }
               break;
            }
         }
         if(_loc6_ == 0)
         {
            _loc5_ = "none";
         }
         return _loc5_;
      }
      
      private function CheckDistance(param1:CreatureBase, param2:CreatureBase) : int
      {
         if(param1 == null || param2 == null)
         {
            return 99999;
         }
         var _loc3_:int = Math.abs(param1.X - param2.X);
         var _loc4_:int = Math.abs(param1.Y - param2.Y);
         return Math.sqrt(Math.pow(_loc3_,2) + Math.pow(_loc4_,2));
      }
      
      override public function Update(param1:Number) : void
      {
         var _loc3_:CreatureBase = null;
         var _loc4_:CreatureBase = null;
         this.updateTargetsTimeSpent += param1;
         if(VisualObjectsList == null)
         {
            return;
         }
         var _loc2_:int = 0;
         for each(_loc3_ in VisualObjectsList)
         {
            if(_loc3_.KillMe == true && _loc3_._rendered == false)
            {
               VisualObjectsList.splice(_loc2_,1);
               _loc3_.Destroy();
               _loc3_ = null;
               break;
            }
            if(!(_loc3_.KillMe == true || _loc3_._rendered == false))
            {
               if(_loc3_.Type.ManualControl == false)
               {
                  if(_loc3_.TargetCreature == null && _loc3_.Type.behavior != CreatureBehavior._Defender)
                  {
                     if(this.Hero.HP > 0 && this.Hero._prop_invisible <= 0)
                     {
                        _loc3_.X_dest_long_path = this.Hero.X;
                        _loc3_.Y_dest_long_path = this.Hero.Y;
                        _loc3_.TargetCreature = this.Hero;
                     }
                  }
                  else if(_loc3_.TargetCreature != null && _loc3_.TargetCreature.HP > 0)
                  {
                     _loc3_.X_dest_long_path = _loc3_.TargetCreature.X;
                     _loc3_.Y_dest_long_path = _loc3_.TargetCreature.Y;
                  }
                  else if(_loc3_.TargetCreature != null && _loc3_.TargetCreature.HP <= 0)
                  {
                     _loc3_.TargetCreature = null;
                  }
                  else
                  {
                     _loc3_.X_dest_long_path = _loc3_.X;
                     _loc3_.Y_dest_long_path = _loc3_.Y;
                  }
                  if(_loc3_.TargetCreature != null && _loc3_.TargetCreature._prop_invisible > 0)
                  {
                     _loc3_.TargetCreature = null;
                  }
               }
               _loc3_.Update(param1);
               _loc2_++;
            }
         }
         if(this.updateTargetsTimeSpent > this.updateTargetsTimeMax)
         {
            for each(_loc3_ in VisualObjectsList)
            {
               if(_loc3_.Visible != false)
               {
                  if(_loc3_.Type.typeId == CreatureTypes.Aborigine.typeId)
                  {
                     if(_loc3_.TargetCreature == null || _loc3_.TargetCreature.HP <= 0)
                     {
                        for each(_loc4_ in VisualObjectsList)
                        {
                           if(_loc4_.Type.behavior == CreatureBehavior._Monster)
                           {
                              if(this.CheckDistance(_loc3_,_loc4_) < 6)
                              {
                                 _loc3_.TargetCreature = _loc4_;
                                 break;
                              }
                           }
                        }
                     }
                  }
               }
            }
            this.updateTargetsTimeSpent = 0;
         }
      }
   }
}

