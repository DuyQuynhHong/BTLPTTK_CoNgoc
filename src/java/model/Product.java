/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author duyng
 */
public class Product {
    private int ID;
    private String Ten;
    private String Xuatxu;
    private String Mota;
    
    public Product() {}
    
    public Product(int ID, String Ten, String Xuatxu){
        this.ID = ID;
        this.Ten = Ten;
        this.Xuatxu = Xuatxu;
    }

    public int getID() {
        return ID;
    }

    public void setID(int ID) {
        this.ID = ID;
    }

    public String getTen() {
        return Ten;
    }

    public void setTen(String Ten) {
        this.Ten = Ten;
    }

    public String getXuatxu() {
        return Xuatxu;
    }

    public void setXuatxu(String Xuatxu) {
        this.Xuatxu = Xuatxu;
    }

    public String getMota() {
        return Mota;
    }

    public void setMota(String Mota) {
        this.Mota = Mota;
    }
    
    
}
