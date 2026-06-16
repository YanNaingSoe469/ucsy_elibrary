package beans;

import java.io.Serializable;

public class Category implements Serializable {
	private String title;
	
	public Category() {
		
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

}
