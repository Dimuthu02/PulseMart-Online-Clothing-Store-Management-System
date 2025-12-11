package faqpackage;

public class faqModel {
	private int id;
	private String question;
	private String answer;
	private String category;
	private String publishedDate;

	

	public faqModel(int id, String question, String answer, String category, String publishedDate) {
		this.id = id;
		this.question = question;
		this.answer = answer;
		this.category = category;
		this.publishedDate = publishedDate;

	}

	
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getQuestion() {
		return question;
	}

	public void setQuestion(String question) {
		this.question = question;
	}

	public String getAnswer() {
		return answer;
	}

	public void setAnswer(String answer) {
		this.answer = answer;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public String getPublishedDate() {
		return publishedDate;
	}

	public void setPublishedDate(String publishedDate) {
		this.publishedDate = publishedDate;
	}

}
