package visual.Effects.Bullet
{
   import objects.creatures.DamageType;
   
   public class BulletTypes
   {
      
      public static var _type_blue_fire:BulletType = new BulletType("_bullet_blue_fire",3,DamageType.DARK,8);
      
      public static var _type_arrow:BulletType = new BulletType("resource_arrow_iron",5,DamageType.COMMON,1);
      
      public static var _type_spider_web:BulletType = new BulletType("resource_spider_web",3,DamageType.WEB,9);
      
      public function BulletTypes()
      {
         super();
      }
      
      public static function MakeTypes() : void
      {
         _type_blue_fire = new BulletType("_bullet_blue_fire",3,DamageType.DARK,8);
         _type_arrow = new BulletType("resource_arrow_iron",5,DamageType.COMMON,1);
         _type_spider_web = new BulletType("resource_spider_web",3,DamageType.WEB,9);
      }
   }
}

