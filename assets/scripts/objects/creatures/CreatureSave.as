package objects.creatures
{
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   import objects.GameObject;
   import objects.resources.ResourceTypes;
   
   public class CreatureSave implements IExternalizable
   {
      
      public var _types:Vector.<int>;
      
      public var _currentHP:Vector.<int>;
      
      public var _x:Vector.<int>;
      
      public var _y:Vector.<int>;
      
      public function CreatureSave()
      {
         super();
      }
      
      public function InsertCreatures(param1:Vector.<GameObject>) : void
      {
         var _loc4_:CreatureBase = null;
         this._types = new Vector.<int>();
         this._currentHP = new Vector.<int>();
         this._x = new Vector.<int>();
         this._y = new Vector.<int>();
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(param1[_loc2_] is CreatureBase)
            {
               _loc4_ = param1[_loc2_] as CreatureBase;
               this._types.push(_loc4_.Type.typeId);
               this._currentHP.push(_loc4_.HP);
               this._x.push(_loc4_.X);
               this._y.push(_loc4_.Y);
            }
            _loc2_++;
         }
      }
      
      public function GetCreatures() : Vector.<GameObject>
      {
         var _loc2_:CreatureBase = null;
         var _loc1_:Vector.<GameObject> = new Vector.<GameObject>();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = int(this._types.length);
         var _loc6_:int = int(CreatureTypes.Types.length);
         var _loc7_:int = 0;
         var _loc8_:int = -1;
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            _loc7_ = this._types[_loc3_];
            _loc8_ = -1;
            _loc4_ = 0;
            while(_loc4_ < _loc6_)
            {
               if(CreatureTypes.Types[_loc4_].typeId == _loc7_)
               {
                  _loc8_ = _loc4_;
                  break;
               }
               _loc4_++;
            }
            if(_loc8_ >= 0)
            {
               if(_loc8_ == CreatureTypes.HeroCreature.typeId)
               {
                  _loc2_ = new HeroCreature(CreatureTypes.Types[_loc8_]);
                  _loc2_.Visible = true;
               }
               else if(_loc8_ == CreatureTypes.TheFishGreenCreature.typeId || _loc8_ == CreatureTypes.TheFishSilverCreature.typeId)
               {
                  _loc2_ = new FishCreature(CreatureTypes.Types[_loc8_]);
               }
               else if(_loc8_ == CreatureTypes.Aborigine.typeId)
               {
                  _loc2_ = new AborigineCreature(CreatureTypes.Types[_loc8_]);
                  _loc2_.SetTool(ResourceTypes.res_Knife_iron);
               }
               else if(CreatureTypes.Types[_loc4_]._boss_creature)
               {
                  _loc2_ = new BossCreature(CreatureTypes.Types[_loc8_]);
               }
               else
               {
                  _loc2_ = new CreatureBase(CreatureTypes.Types[_loc8_]);
               }
               _loc2_.SetPosition(this._x[_loc3_],this._y[_loc3_]);
               if(_loc8_ == CreatureTypes.HeroCreature.typeId)
               {
                  _loc2_.HP = this._currentHP[_loc3_];
               }
               else
               {
                  _loc2_.HP = _loc2_.Type.Health;
               }
               _loc1_.push(_loc2_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function Print() : void
      {
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         param1.writeObject(this._types);
         param1.writeObject(this._currentHP);
         param1.writeObject(this._x);
         param1.writeObject(this._y);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         this._types = param1.readObject();
         this._currentHP = param1.readObject();
         this._x = param1.readObject();
         this._y = param1.readObject();
      }
   }
}

