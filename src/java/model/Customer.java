/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author duyng
 */
public class Customer {
    private int ID;
    private String Ten;
    private String Tendangnhap;
    private String Matkhau;
    private String Diachi;
    private String Email;
    private String Sodienthoai;
    private String Ghichu;
    
    public Customer() {}
    
    public Customer(String Ten, String Tendangnhap, String Matkhau, String Diachi, String Email, String Sodienthoai, String Ghichu){
        this.Ten = Ten;
        this.Tendangnhap = Tendangnhap;
        this.Matkhau = Matkhau;
        this.Diachi = Diachi; 
        this.Email = Email; 
        this.Sodienthoai = Sodienthoai;
        this.Ghichu = Ghichu;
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

    public String getTendangnhap() {
        return Tendangnhap;
    }

    public void setTendangnhap(String Tendangnhap) {
        this.Tendangnhap = Tendangnhap;
    }

    public String getMatkhau() {
        return Matkhau;
    }

    public void setMatkhau(String Matkhau) {
        this.Matkhau = Matkhau;
    }

    public String getDiachi() {
        return Diachi;
    }

    public void setDiachi(String Diachi) {
        this.Diachi = Diachi;
    }

    public String getEmail() {
        return Email;
    }

    public void setEmail(String Email) {
        this.Email = Email;
    }

    public String getSodienthoai() {
        return Sodienthoai;
    }

    public void setSodienthoai(String Sodienthoai) {
        this.Sodienthoai = Sodienthoai;
    }

    public String getGhichu() {
        return Ghichu;
    }

    public void setGhichu(String Ghichu) {
        this.Ghichu = Ghichu;
    }
    
    
}
