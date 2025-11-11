
package model;

/**
 *
 * @author duyng
 */
public class ProductStatistics extends Product{
    private int Soluongban;
    private String Ngayban;
    private float Tongtien;
    
    public ProductStatistics() {
        super(); // Gọi constructor của lớp cha
    }

    // Constructor có tham số
    public ProductStatistics(int ID, String Ten, String Xuatxu, int Soluongban, String Ngayban, float Tongtien) {
        super(ID, Ten, Xuatxu); // Gọi constructor của lớp cha
        this.Soluongban = Soluongban;
        this.Ngayban = Ngayban;
        this.Tongtien = Tongtien;
    }

    public int getSoluongban() {
        return Soluongban;
    }

    public void setSoluongban(int Soluongban) {
        this.Soluongban = Soluongban;
    }

    public String getNgayban() {
        return Ngayban;
    }

    public void setNgayban(String Ngayban) {
        this.Ngayban = Ngayban;
    }

    public float getTongtien() {
        return Tongtien;
    }

    public void setTongtien(float Tongtien) {
        this.Tongtien = Tongtien;
    }
    
    
}
