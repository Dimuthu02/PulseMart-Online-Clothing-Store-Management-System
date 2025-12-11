package userPackage;

import java.io.IOException;
import java.util.Properties;
import java.util.Random;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/forgotPassword")
public class ForgotPassword extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		RequestDispatcher dispatcher = null;
		HttpSession mySession = request.getSession();
		int otpValue = 0;

		if (email == null || email.trim().isEmpty()) {
			request.setAttribute("status", "empty");
			dispatcher = request.getRequestDispatcher("ForgotPassword.jsp");
			dispatcher.forward(request, response);
			return;
		}

		//  Check if email exists 
		boolean exists = UserController.checkEmailExists(email);
		if (!exists) {
			request.setAttribute("status", "notfound");
			dispatcher = request.getRequestDispatcher("ForgotPassword.jsp");
			dispatcher.forward(request, response);
			return;
		}

	
		Random rand = new Random();
		otpValue = 100000 + rand.nextInt(900000);

		// Email Configuration
		String host = "smtp.gmail.com";
		final String senderEmail = "cartmo198@gmail.com";
		final String senderPassword = "ezez gpuu jkab ftnp"; 
		String subject = "Password Reset OTP";
		String messageContent = "Your OTP for password reset is: " + otpValue + "\nThis OTP is valid for 10 minutes.";

		Properties props = new Properties();
		props.put("mail.smtp.host", host);
		props.put("mail.smtp.socketFactory.port", "465");
		props.put("mail.smtp.socketFactory.class", "javax.net.ssl.SSLSocketFactory");
		props.put("mail.smtp.auth", "true");
		props.put("mail.smtp.port", "465");

		Session session = Session.getInstance(props, new javax.mail.Authenticator() {
			protected PasswordAuthentication getPasswordAuthentication() {
				return new PasswordAuthentication(senderEmail, senderPassword);
			}
		});

		try {
			MimeMessage message = new MimeMessage(session);
			message.setFrom(new InternetAddress(senderEmail));
			message.addRecipient(Message.RecipientType.TO, new InternetAddress(email));
			message.setSubject(subject);
			message.setText(messageContent);

			Transport.send(message);
			System.out.println("OTP email sent successfully.");

			//Store OTP in session
			mySession.setAttribute("otp", otpValue);
			mySession.setAttribute("email", email);

			//Forward to OTP validation page
			request.setAttribute("status", "success");
			dispatcher = request.getRequestDispatcher("ValidateOtp.jsp");
			dispatcher.forward(request, response);
		} catch (MessagingException e) {
			e.printStackTrace();
			request.setAttribute("status", "fail");
			dispatcher = request.getRequestDispatcher("ForgotPassword.jsp");
			dispatcher.forward(request, response);
		}
	}
}
