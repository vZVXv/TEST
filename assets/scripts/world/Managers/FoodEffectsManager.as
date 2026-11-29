package world.Managers
{
   import objects.creatures.HeroCreature;
   import objects.resources.ResourceEffect;
   import starling.core.Starling;
   import system.Events.Events;
   import system.Events.Food_HP_Changed;
   import world.WorldSettings;
   
   public class FoodEffectsManager extends Manager
   {
      
      public var _effects:Vector.<ResourceEffect>;
      
      public var _hero:HeroCreature;
      
      private var food_hit_damage:Number = 0;
      
      private var food_update_val:Number = 0;
      
      private var initNotify:Boolean = false;
      
      public function FoodEffectsManager(param1:HeroCreature)
      {
         super();
         this._hero = param1;
         this._effects = new Vector.<ResourceEffect>();
      }
      
      public function Add(param1:ResourceEffect) : void
      {
         var _loc4_:Number = NaN;
         if(this._hero == null)
         {
            return;
         }
         if(param1._effectType == ResourceEffect._e_food)
         {
            _loc4_ = this._hero._food + this._hero._food_max * param1._percent / 100 + param1._value;
            if(this._hero._food > 0 && _loc4_ <= 0)
            {
               this._hero._food = Math.min(this._hero._food,5);
            }
            else
            {
               this._hero._food += this._hero._food_max * param1._percent / 100;
               this._hero._food += param1._value;
            }
            if(this._hero._food < 0)
            {
               this._hero._food = 0;
            }
            if(this._hero._food > this._hero._food_max)
            {
               this._hero._food = this._hero._food_max;
            }
            Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_food,this._hero._food,this._hero._food_max));
            return;
         }
         if(param1._effectType == ResourceEffect._e_hp)
         {
            this._hero.HP += this._hero.HP_max * param1._percent / 100;
            this._hero.HP += param1._value;
            if(this._hero.HP > this._hero.HP_max)
            {
               this._hero.HP = this._hero.HP_max;
            }
            Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_hp,this._hero.HP,this._hero.HP_max));
            return;
         }
         if(param1._effectType == ResourceEffect._e_damage)
         {
            this._hero.Hit(this._hero.HP_max * param1._percent / 100,null);
            this._hero.Hit(param1._value,null);
            Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_hp,this._hero.HP,this._hero.HP_max));
            return;
         }
         if(param1._effectType == ResourceEffect._e_strength)
         {
            this._hero._prop_overpower = 30;
         }
         if(param1._effectType == ResourceEffect._e_night_vision)
         {
            this._hero._prop_nightVision = 80;
         }
         if(param1._effectType == ResourceEffect._e_invisible)
         {
            this._hero._prop_invisible = 15;
         }
         var _loc2_:int = int(this._effects.length);
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._effects[_loc3_]._id == param1._id)
            {
               return;
            }
            if(this._effects[_loc3_]._effectType == param1._effectType)
            {
               this._effects[_loc3_]._spentTime = 0;
            }
            _loc3_++;
         }
      }
      
      public function Unload() : void
      {
         var _loc1_:int = int(this._effects.length);
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this._effects[_loc2_] = null;
            _loc2_++;
         }
         this._effects = null;
         this._hero = null;
      }
      
      override public function Update(param1:Number) : void
      {
         if(this._hero == null)
         {
            return;
         }
         if(this.initNotify == false)
         {
            Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_food,this._hero._food,this._hero._food_max));
            Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_hp,this._hero.HP,this._hero.HP_max));
            this.initNotify = true;
         }
         if(this._hero._prop_nightVision > 0)
         {
            this._hero._prop_nightVision -= param1 / 5;
         }
         if(this._hero._prop_invisible > 0)
         {
            this._hero._prop_invisible -= param1 / 5;
         }
         var _loc2_:int = int(this._effects.length);
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._effects[_loc3_]._spentTime > this._effects[_loc3_]._maxDuration)
            {
               this._effects.slice(_loc3_,1);
            }
            _loc3_++;
         }
         if(WorldSettings.starving_enabled == 1)
         {
            this.food_update_val += param1;
            if(this.food_update_val > 10)
            {
               this._hero._food -= this.food_update_val / 8;
               this.food_update_val = 0;
               if(this._hero._food < 0)
               {
                  this._hero._food = 0;
               }
               Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_food,this._hero._food,this._hero._food_max));
            }
            if(this._hero._food == 0)
            {
               this.food_hit_damage += param1;
            }
            if(this.food_hit_damage > 10)
            {
               this._hero.Hit(this.food_hit_damage / 5,null);
               this.food_hit_damage = 0;
               Starling.current.stage.dispatchEventWith(Events.HP_FOOD_CHANGED,true,new Food_HP_Changed(Food_HP_Changed._type_hp,this._hero.HP,this._hero.HP_max));
            }
         }
      }
   }
}

