
package model;

/**
 *
 * @author duyng
 */
public class ProductDetailStatistics extends SalesInvoiceDetail{
    private String TenKH; // Tên khách hàng
    private String Ngayban; // Ngày bán
    private float Tongtien; // Tổng tiền
    
    // Constructor không tham số
    public ProductDetailStatistics(){
        super(); // Gọi constructor của lớp cha
    }
    
    // Constructor có tham số
    public ProductDetailStatistics(String TenKH, String Ngayban, float Tongtien, int Soluongban, int HoadonID){
        super(Soluongban, HoadonID);
        this.TenKH = TenKH;   // Gọi constructor của lớp cha
        this.Ngayban = Ngayban;
        this.Tongtien = Tongtien;
    }

    public String getTenKH() {
        return TenKH;
    }

    public void setTenKH(String TenKH) {
        this.TenKH = TenKH;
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

    @Override
    public String toString() {
        return "ProductDetailStatistics{" + "TenKH=" + TenKH + ", Ngayban=" + Ngayban + ", Tongtien=" + Tongtien + '}';
    }
    
    
}
