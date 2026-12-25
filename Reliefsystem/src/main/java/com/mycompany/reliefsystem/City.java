
package com.mycompany.reliefsystem;
//كلاس المدينة فيه احداثيات زائد اسم المدينة 
public class City {
    //المتغيرات
    private String nameCity;
    private int xCity;
    private int yCity;
//الكونستراكتر الباني فيه المتغيرات التي نضيفها
    public City(String nameCity, int xCity, int yCity) {
        this.nameCity = nameCity;
        this.xCity = xCity;
        this.yCity = yCity;
    }
//دوال الغيت والسيت للمتغيرات
    public String getNameCity() {
        return nameCity;
    }

    public void setNameCity(String nameCity) {
        this.nameCity = nameCity;
    }

    public int getxCity() {
        return xCity;
    }

    public void setxCity(int xCity) {
        this.xCity = xCity;
    }

    public int getyCity() {
        return yCity;
    }

    public void setyCity(int yCity) {
        this.yCity = yCity;
    }
    
//دالة لحساب المسافة نعرف فيها اسم الكلاس تبع المركز وناخذ منه اوبجيكت اسمه سي لكي نستدعي دوال الغييت والسيت الخاصة بكلاس السينتير 
  
    public double calculateDistance(Center c){
        // متغيرات باسم دلتا اكس ودلتا واي لاجراء المعادلة
        int deltaX=c.getxCenter()-this.xCity;
        int deltaY=c.getyCenter()-this.yCity;
        return Math.sqrt((deltaX*deltaX)+(deltaY*deltaY));
        
    }
}
