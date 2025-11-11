/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author duyng
 */
public class SalesInvoiceDetail {
    private int ID;
    private int Soluongban;
    private int HoadonID;
    private int MathangID; 
    
    public SalesInvoiceDetail(){
        
    }
    
    public SalesInvoiceDetail(int Soluongban, int HoadonID){
        this.Soluongban = Soluongban;
        this.HoadonID = HoadonID;
    }

    public int getID() {
        return ID;
    }

    public void setID(int ID) {
        this.ID = ID;
    }

    public int getSoluongban() {
        return Soluongban;
    }

    public void setSoluongban(int Soluongban) {
        this.Soluongban = Soluongban;
    }

    public int getHoadonID() {
        return HoadonID;
    }

    public void setHoadonID(int HoadonID) {
        this.HoadonID = HoadonID;
    }

    public int getMathangID() {
        return MathangID;
    }

    public void setMathangID(int MathangID) {
        this.MathangID = MathangID;
    }
    
    
}
