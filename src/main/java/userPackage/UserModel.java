package userPackage;

public class UserModel {
	private int id;
	private String name;
	private String email;
	private String mobile;
	private String password;
	private String gender;
	private String role;
	private int heightCm;
	private int chestCm;
	private int waistCm;
	private String addressLine;
	private String city;
	private String postalCode;

	public UserModel(int id, String name, String email, String mobile, String password, String gender, String role,
			int heightCm, int chestCm, int waistCm, String addressLine, String city, String postalCode) {
		this.id = id;
		this.name = name;
		this.email = email;
		this.mobile = mobile;
		this.password = password;
		this.gender = gender;
		this.role = role;
		this.heightCm = heightCm;
		this.chestCm = chestCm;
		this.waistCm = waistCm;
		this.addressLine = addressLine;
		this.city = city;
		this.postalCode = postalCode;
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

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public int getHeightCm() {
		return heightCm;
	}

	public void setHeightCm(int heightCm) {
		this.heightCm = heightCm;
	}

	public int getChestCm() {
		return chestCm;
	}

	public void setChestCm(int chestCm) {
		this.chestCm = chestCm;
	}

	public int getWaistCm() {
		return waistCm;
	}

	public void setWaistCm(int waistCm) {
		this.waistCm = waistCm;
	}

	public String getAddressLine() {
		return addressLine;
	}

	public void setAddressLine(String addressLine) {
		this.addressLine = addressLine;
	}

	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public String getPostalCode() {
		return postalCode;
	}

	public void setPostalCode(String postalCode) {
		this.postalCode = postalCode;
	}

}