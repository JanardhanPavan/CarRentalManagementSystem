package CarRent;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class Booking {
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int bid;
	private int cid;
	private String username;
	private String startdate;
	private String enddate;
	public int getbid() {
		return bid;
	}
	public void setBid(int bid) {
		this.bid = bid;
	}
	
	public int getCid() {
		return cid;
	}
	public void setCid(int cid) {
		this.cid = cid;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getStartDate() {
		return startdate;
	}
	public void setStartDate(String startdate) {
		this.startdate = startdate;
	}
	public String getEndDate() {
		return enddate;
	}
	public void setEndDate(String enddate) {
		this.enddate = enddate;
	}
	public Booking(int cid, String username, String startdate, String enddate) {
		super();
		this.bid = bid;
		this.cid = cid;
		this.username = username;
		this.startdate = startdate;
		this.enddate = enddate;
	}
	
	public Booking() {
		super();
	}
	@Override
	public String toString() {
		return "Booking [cid=" + cid + ", username=" + username + ", startdate=" + startdate
				+ ", enddate=" + enddate + "]";
	}
	
	
	
}
