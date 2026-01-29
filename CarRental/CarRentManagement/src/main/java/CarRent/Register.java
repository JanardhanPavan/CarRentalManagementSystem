package CarRent;

import java.io.IOException;
import java.io.PrintWriter;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class Register extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String carname = req.getParameter("carname");
		System.out.println(carname);
		
		int carid = Integer.parseInt(req.getParameter("carid"));
		System.out.println(carid);
		
		
		String carmodel = req.getParameter("carmodel");
		System.out.println(carmodel);
		
		int carnumber = Integer.parseInt(req.getParameter("carnumber"));
		System.out.println(carnumber);
		
		String carowner = req.getParameter("carownername");
		System.out.println(carowner);
		
		Car car = new Car(carid, carname, carmodel, carnumber, carowner);
		System.out.println(car);
		
		
		EntityManagerFactory emf = Persistence.createEntityManagerFactory("app");
		EntityManager em = emf.createEntityManager();
		EntityTransaction et = em.getTransaction();
		
		et.begin();
		em.persist(car);
		et.commit();
		
		
		
	}
}
