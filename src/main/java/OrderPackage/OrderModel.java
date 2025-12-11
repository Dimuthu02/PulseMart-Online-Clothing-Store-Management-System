package OrderPackage;

public class OrderModel {
	
	private int id;
	private String product_name;
	private String shipping_name;
	private String shipping_address;
	private String quantity;
	private String total_amount;
	
	
	public OrderModel(int id, String product_name, String shipping_name, String shipping_address, String quantity, String total_amount) {
		super();
		this.id = id;
		this.product_name = product_name;
		this.shipping_name = shipping_name;
		this.shipping_address = shipping_address;
		this.quantity = quantity;
		this.total_amount = total_amount;
	

	}


	public int getId() {
		return id;
	}


	public void setId(int id) {
		this.id = id;
	}


	public String getProduct_name() {
		return product_name;
	}


	public void setProduct_name(String product_name) {
		this.product_name = product_name;
	}


	public String getShipping_name() {
		return shipping_name;
	}


	public void setShipping_name(String shipping_name) {
		this.shipping_name = shipping_name;
	}


	public String getShipping_address() {
		return shipping_address;
	}


	public void setShipping_address(String shipping_address) {
		this.shipping_address = shipping_address;
	}


	public String getQuantity() {
		return quantity;
	}


	public void setQuantity(String quantity) {
		this.quantity = quantity;
	}


	public String gettotal_amount() {
		return total_amount;
	}


	public void setTotal_price(String total_amount) {
		this.total_amount = total_amount;
	}


	
}
