package eshopPackage;

public class reviewModel {

    private int review_id;
    private String item_name;
    private String review_text;
    private String customer_name;
    private int star_mark;
    
    public reviewModel(int review_id, String item_name, String review_text, String customer_name, int star_mark) {
        super();
        this.review_id = review_id;
        this.item_name = item_name;
        this.review_text = review_text;
        this.customer_name = customer_name;
        this.star_mark = star_mark;
    }
    
    public int getReview_id() {
        return review_id;
    }
    public void setReview_id(int review_id) {
        this.review_id = review_id;
    }
    public String getItem_name() {
        return item_name;
    }
    public void setItem_name(String item_name) {
        this.item_name = item_name;
    }
    public String getReview_text() {
        return review_text;
    }
    public void setReview_text(String review_text) {
        this.review_text = review_text;
    }
    public String getCustomer_name() {
        return customer_name;
    }
    public void setCustomer_name(String customer_name) {
        this.customer_name = customer_name;
    }
    public int getStar_mark() {
        return star_mark;
    }
    public void setStar_mark(int star_mark) {
        this.star_mark = star_mark;
    }
}