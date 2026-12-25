
package com.mycompany.reliefsystem;
public class Reliefsystem {
    public static void main(String[] args) {
        //كلاس المدينة واوبجيكت منه يضم اربعة مدن واحداثياتها
        City[] cities={
        new City("Homs",10,20),
        new City("HAMA",35,12),
        new City("LATAKIA",40,75),
        new City("Damascus",60,25)
        };
        //كلاس السينتير فيه اوبجيكت يضم مركزين  واسمائهم واحداثياتهم
        Center[] centers={
        new Center("ALALI",50,40),
        new Center("ALMAHMOD",20,10)
        };
        //استدعاء دالة البروت فورسبقلبها الاوبجيكتين 
        useBruteForce(cities,centers);
    }
      public static void useBruteForce(City[] cities,Center[] centers){
          //حلقة تمر على جميع المدن 
      for (int i = 0; i < cities.length; i++) {
          //تعريف متغير اقل مسافة ونضع فيه اكير عدد عشري 
         double  minDistance= Double.MAX_VALUE;
         //رقم اقرب مركز ووضعناه سالب لاننا لم نختر اي مركز بعد
            int newarstCenterIndex=-1;
            //حلقة فور داخل حلقة المدن تمرق عللى جميع المراكز
                 for (int j = 0; j < centers.length; j++) {
                     //تعريف متغير المسافة الحالية باستدعاء دالة المسافة في كلاس المدينة ونخزنها للنتيجة داخله
                       double currentDistance=cities[i].calculateDistance(centers[j]);
                       //شرط فيه مقارنة المساحة الحالية اذا اصغر من المسافة الدبل ماكس
                           if(currentDistance<minDistance){
                               //نخزن المسافة الحالية اذا تحقق الشرط داخل المتغير الدبل ماكس
                                 minDistance=currentDistance;
                                 //نضع هنا رقم المركز 
                                     newarstCenterIndex=j;
                             }
                    }      
                         // هذا الشرط للتاكد من ان وجدنا مركز اغاثة قريب 
                         if (newarstCenterIndex != -1) {
                             //طباعة النتيجة النهائية للمدينة
                               System.out.println(cities[i].getNameCity() + " -> " + centers[newarstCenterIndex].getNameCenter() + " (" + minDistance + ")");
                                      }
                }
 
   }
}
