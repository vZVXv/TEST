package objects.creatures
{
   import starling.display.DisplayObject;
   import starling.display.Image;
   import starling.textures.Texture;
   import starling.textures.TextureSmoothing;
   import system.Events.Events;
   import system.SaveGame.HeroSave;
   
   public class HeroCreature extends CreatureBase
   {
      
      public static var gender_male:int = 0;
      
      public static var gender_female:int = 1;
      
      public var body:Image;
      
      public var subhand:Image;
      
      public var leg1:Image;
      
      public var leg2:Image;
      
      public var bodies_male:Vector.<String>;
      
      public var bodies_female:Vector.<String>;
      
      public var bodies_armor:Vector.<String>;
      
      public var heads_male:Vector.<String>;
      
      public var heads_female:Vector.<String>;
      
      public var legs:Vector.<String>;
      
      public var bodies_names_inited:Boolean = false;
      
      private var leg1X:Number = 13;
      
      private var leg2X:Number = 19;
      
      private var legY:Number = 22;
      
      private var subhandX:* = 22;
      
      private var subhandY:* = 17;
      
      private var animation_timer:Number = 0;
      
      private var legs_rotated:Boolean = false;
      
      public var _food:Number = 100;
      
      public var _food_max:Number = 100;
      
      public var night_vision_color:uint = 4291559260;
      
      public function HeroCreature(param1:CreatureType)
      {
         super(param1);
         this.InitBodiesTypes();
         this.ChangeBodyByGender(gender_male,0);
         this.MakeSubHand();
         this.ChangeHeadByGender(gender_male,0);
         this.MakeLegs(0);
         this.SortBodyImages();
      }
      
      override public function Destroy() : void
      {
         if(this.body != null)
         {
            removeChild(this.body,true);
            this.body = null;
         }
         if(this.subhand != null)
         {
            removeChild(this.subhand,true);
            this.subhand = null;
         }
         if(this.leg1 != null)
         {
            removeChild(this.leg1,true);
            this.leg1 = null;
         }
         if(this.leg2 != null)
         {
            removeChild(this.leg2,true);
            this.leg2 = null;
         }
         super.Destroy();
      }
      
      public function MakeSubHand() : void
      {
         if(this.subhand != null)
         {
            this.removeChild(this.subhand,true);
            this.subhand = null;
         }
         this.subhand = new Image(Type.texture_atlas.getTexture("subhand"));
         this.subhand.textureSmoothing = TextureSmoothing.NONE;
         this.subhand.y = Type.sprite_shift_y;
         this.subhand.x = this.subhandX;
         this.subhand.y = this.subhandY + Type.sprite_shift_y;
         this.subhand.pivotX = this.subhand.width / 2 + 1;
         this.subhand.pivotY = 0;
         addChild(this.subhand);
      }
      
      public function InitBodiesTypes() : void
      {
         if(this.bodies_names_inited)
         {
            return;
         }
         this.bodies_male = new Vector.<String>(0);
         this.bodies_male.push("body_m_1");
         this.bodies_male.push("body_m_2");
         this.bodies_male.push("body_m_3");
         this.bodies_male.push("body_m_4");
         this.bodies_male.push("body_m_5");
         this.bodies_female = new Vector.<String>(0);
         this.bodies_female.push("body_w_1");
         this.bodies_female.push("body_w_2");
         this.bodies_female.push("body_w_3");
         this.bodies_female.push("body_w_4");
         this.bodies_female.push("body_w_5");
         this.bodies_armor = new Vector.<String>(0);
         this.heads_male = new Vector.<String>(0);
         this.heads_male.push("head_default");
         this.heads_male.push("head_2");
         this.heads_male.push("head_3");
         this.heads_male.push("head_4");
         this.heads_male.push("head_5");
         this.heads_female = new Vector.<String>(0);
         this.heads_female.push("head_w_1");
         this.heads_female.push("head_w_3");
         this.heads_female.push("head_w_2");
         this.heads_female.push("head_w_4");
         this.heads_female.push("head_w_5");
         this.legs = new Vector.<String>(0);
         this.legs.push("leg1");
         this.legs.push("leg2");
         this.legs.push("leg3");
         this.legs.push("leg4");
         this.legs.push("leg5");
         this.legs.push("leg6");
         this.legs.push("leg7");
         this.legs.push("leg8");
         this.legs.push("leg9");
         this.legs.push("leg10");
         this.Type.heads_textures = new Vector.<Texture>();
         this.Type.AddHeadTextures(this.heads_male);
         this.Type.AddHeadTextures(this.heads_female);
         this.Type.AddBodyTextures(this.bodies_male);
         this.Type.AddBodyTextures(this.bodies_female);
         this.Type.AddLegTextures(this.legs);
         this.bodies_names_inited = true;
      }
      
      public function ApplyHeroData(param1:HeroSave) : void
      {
         this.ChangeBodyByGender(param1._gender,param1._bodyType);
         this.ChangeHeadByGender(param1._gender,param1._headType);
         this.MakeLegs(param1._legType);
      }
      
      override public function SetTint(param1:uint) : void
      {
         anim.SetTint(param1);
         head.color = param1;
         hand.SetTint(param1);
         this.subhand.color = param1;
         this.body.color = param1;
         this.leg1.color = param1;
         this.leg2.color = param1;
         if(anim_sh != null)
         {
            anim_sh.SetTint(param1);
         }
         if(water_line != null)
         {
            water_line.color = param1;
         }
         if(_tool_img != null)
         {
            _tool_img.color = param1;
         }
      }
      
      public function ChangeHeadByGender(param1:int, param2:int) : void
      {
         if(param1 == gender_female)
         {
            param2 += this.heads_male.length;
         }
         ChangeHead(param2);
         head.y = Type.sprite_shift_y + 1;
         this.SortBodyImages();
      }
      
      public function ChangeBodyByGender(param1:int, param2:int) : void
      {
         if(param1 == gender_female)
         {
            param2 += this.bodies_male.length;
         }
         this.MakeBody(param2);
      }
      
      private function UpdateWalkAnimation(param1:Number) : *
      {
         var _loc2_:Number = NaN;
         this.animation_timer += param1 * 18 * speed_slowing;
         while(this.animation_timer > 360)
         {
            this.animation_timer -= 360;
         }
         if(Running)
         {
            _loc2_ = this.leg2X - this.leg1X;
            this.leg1.rotation = Math.sin(this.animation_timer) / 2;
            this.leg2.rotation = Math.cos(this.animation_timer) / 2;
            this.leg2.rotation -= Math.PI / 6;
            this.leg1.y = this.legY - 1;
            this.leg2.y = this.legY;
            hand.x = Math.sin(this.animation_timer) + 1;
            if(_tool_img != null)
            {
               _tool_img.x = Math.sin(this.animation_timer) + 1 - 16;
            }
            this.leg1.x = this.leg1X + Math.cos(this.animation_timer) * 2.3 + _loc2_ / 5;
            this.leg2.x = this.leg2X + Math.sin(this.animation_timer) * 1.5 - _loc2_ / 6;
            this.legs_rotated = true;
            this.body.y = Math.cos(this.animation_timer) / 3;
            head.y = Math.sin(this.animation_timer) / 2 + Type.sprite_shift_y + 1.5;
            this.subhand.rotation = Math.sin(this.animation_timer) / 2;
         }
         else if(X_dest_long_path == X && Y_dest_long_path == Y && this.legs_rotated)
         {
            this.leg1.rotation = 0;
            this.leg2.rotation = 0;
            head.y = Type.sprite_shift_y + 1;
            this.legs_rotated = false;
            this.body.y = 0;
            this.subhand.rotation = 0;
            this.leg1.y = this.legY;
            this.leg2.y = this.legY;
            if(_tool_img != null)
            {
               _tool_img.x = -16;
            }
            hand.x = 0;
            this.leg1.x = this.leg1X;
            this.leg2.x = this.leg2X;
         }
      }
      
      public function StopRunAnimation() : void
      {
         this.leg1.rotation = 0;
         this.leg2.rotation = 0;
         head.y = Type.sprite_shift_y + 1;
         this.legs_rotated = false;
         this.body.y = 0;
         this.subhand.rotation = 0;
         this.leg1.y = this.legY;
         this.leg2.y = this.legY;
         if(_tool_img != null)
         {
            _tool_img.x = -16;
         }
         hand.x = 0;
         this.leg1.x = this.leg1X;
         this.leg2.x = this.leg2X;
      }
      
      override public function HeadShake(param1:Number) : void
      {
      }
      
      public function MakeBody(param1:int) : void
      {
         if(this.body != null)
         {
            this.removeChild(this.body,true);
            this.body = null;
         }
         this.body = new Image(Type.body_textures[param1]);
         this.body.textureSmoothing = TextureSmoothing.NONE;
         this.body.y = Type.sprite_shift_y;
         addChild(this.body);
         this.SortBodyImages();
      }
      
      public function MakeLegs(param1:int) : void
      {
         if(this.leg1 != null)
         {
            this.removeChild(this.leg1,true);
            this.leg1 = null;
         }
         this.legY = Type.sprite_shift_y + 22;
         this.leg1 = new Image(Type.legs_textures[param1]);
         this.leg1.textureSmoothing = TextureSmoothing.NONE;
         this.leg1.y = this.legY;
         this.leg1.x = this.leg1X;
         this.leg1.pivotX = this.leg1.width * 0.5;
         this.leg1.pivotY = 0;
         addChild(this.leg1);
         if(this.leg2 != null)
         {
            this.removeChild(this.leg2,true);
            this.leg2 = null;
         }
         this.leg2 = new Image(Type.legs_textures[param1]);
         this.leg2.textureSmoothing = TextureSmoothing.NONE;
         this.leg2.y = Type.sprite_shift_y + 22;
         this.leg2.x = this.leg2X;
         this.leg2.pivotX = this.leg2.width * 0.5;
         this.leg2.pivotY = 0;
         addChild(this.leg2);
         this.SortBodyImages();
      }
      
      public function SortBodyImages() : void
      {
         if(anim_sh != null)
         {
            anim_sh.name = "0";
         }
         if(hand != null)
         {
            hand.name = "1";
         }
         if(_tool != null)
         {
            _tool.name = "2";
         }
         if(this.leg1 != null)
         {
            this.leg1.name = "3";
         }
         if(this.leg2 != null)
         {
            this.leg2.name = "4";
         }
         if(this.body != null)
         {
            this.body.name = "5";
         }
         if(anim != null)
         {
            anim.name = "6";
         }
         if(this.subhand != null)
         {
            this.subhand.name = "7";
         }
         if(head != null)
         {
            head.name = "8";
         }
         if(emotion != null)
         {
            emotion.name = "9";
         }
         if(water_line != null)
         {
            water_line.name = "11";
         }
         this.sortChildren(this.imagesSort);
      }
      
      private function imagesSort(param1:DisplayObject, param2:DisplayObject) : int
      {
         var _loc3_:int = int(param1.name);
         var _loc4_:int = int(param2.name);
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         _loc3_ < _loc4_;
         return -1;
      }
      
      override public function SetHandPosition() : void
      {
         super.SetHandPosition();
         hand.x = 0;
         hand.y = Type.sprite_shift_y;
         this.body.x = 0;
         this.body.scaleX = 1;
         this.leg2.x = this.leg2X;
         this.leg2.scaleX = 1;
         this.leg1.x = this.leg1X;
         this.leg1.scaleX = 1;
         this.subhand.x = this.subhandX;
         this.subhand.scaleX = 1;
         this.sortChildren(this.imagesSort);
      }
      
      override public function Attack(param1:Number) : void
      {
         super.Attack(param1);
      }
      
      override public function Update(param1:Number) : void
      {
         super.Update(param1);
         if(killed == false)
         {
            if(_prop_invisible > 0)
            {
               this.alpha = 0.5;
            }
            else
            {
               this.alpha = 1;
            }
         }
         if(_prop_nightVision > 0 && Light != this.night_vision_color)
         {
            Light = this.night_vision_color;
            LightRadius = 5;
            dispatchEventWith(Events.LIGHT_UPDATE_REQUEST,true);
         }
         else if(_prop_nightVision <= 0 && Light == this.night_vision_color)
         {
            Light = 0;
            LightRadius = 3;
            dispatchEventWith(Events.EQUIPMENT_CHECK,true);
         }
         this.UpdateWalkAnimation(param1);
      }
   }
}

