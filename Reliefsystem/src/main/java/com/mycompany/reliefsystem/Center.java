
package com.mycompany.reliefsystem;

//كلاس مركز الاغاثة فيه الاسم و المتغيرات تبع الاحداثيات
public class Center {
    private String nameCenter;
    private int xCenter;
    private int yCenter;

    public Center(String nameCenter, int xCenter, int yCenter) {
        this.nameCenter = nameCenter;
        this.xCenter = xCenter;
        this.yCenter = yCenter;
    }
    // دوال الاسم والاحداثيات
    public String getNameCenter() {
        return nameCenter;
    }

    public void setNameCenter(String nameCenter) {
        this.nameCenter = nameCenter;
    }

    public int getxCenter() {
        return xCenter;
    }

    public void setxCenter(int xCenter) {
        this.xCenter = xCenter;
    }

    public int getyCenter() {
        return yCenter;
    }

    public void setyCenter(int yCenter) {
        this.yCenter = yCenter;
    }

    
    
}
