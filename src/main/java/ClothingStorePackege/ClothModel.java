	package ClothingStorePackege;

public class ClothModel {
	private int id;
	private String name;
	private String brand;
	private String price;
	private String discription;
	private String imagePath;
	public ClothModel(int id, String name, String brand, String price, String discription, String imagePath) {
		super();
		this.id = id;
		this.name = name;
		this.brand = brand;
		this.price = price;
		this.discription = discription;
		this.imagePath = imagePath;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getBrand() {
		return brand;
	}
	public void setBrand(String brand) {
		this.brand = brand;
	}
	public String getPrice() {
		return price;
	}
	public void setPrice(String price) {
		this.price = price;
	}
	public String getDiscription() {
		return discription;
	}
	public void setDiscription(String discription) {
		this.discription = discription;
	}
	public String getimagePath() {
		return imagePath;
	}
	public void setimagePath(String imagePath) {
		this.imagePath = imagePath;
	}
	

}
