package CarRent;

import java.io.IOException;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/bookcar")
public class BookCar extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int carid = Integer.parseInt(req.getParameter("carid"));
		String username = req.getParameter("username");
		String startdate = req.getParameter("sdate");
		String enddate = req.getParameter("edate");
		
		Booking booking = new Booking(carid, username, startdate, enddate);
		
		EntityManagerFactory emf = Persistence.createEntityManagerFactory("app");
		EntityManager em = emf.createEntityManager();
		EntityTransaction et = em.getTransaction();
		
		et.begin();
		em.persist(booking);
		Car carToUpdateStatus = em.find(Car.class , carid);
		carToUpdateStatus.setStatus("booked");
		em.merge(carToUpdateStatus);
		
		et.commit();
		
		resp.getWriter().print("----Car Booked Sucessfully----");
		resp.getWriter().print(carid+" -> "+carToUpdateStatus.getCarname());
		
	}
}
