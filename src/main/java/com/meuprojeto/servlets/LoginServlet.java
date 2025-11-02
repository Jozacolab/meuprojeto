package com.meuprojeto.servlets;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
   private static final long serialVersionUID = 1L;
     
   protected void doGet(HttpServletRequest request, HttpServletResponse response)
           throws ServletException, IOException {
       request.getRequestDispatcher("/index.jsp").forward(request, response);
   }
   
   protected void doPost(HttpServletRequest request, HttpServletResponse response)
           throws ServletException, IOException {
       String login = request.getParameter("login");
       String senha = request.getParameter("senha");
       
       if (autenticar(login, senha)) {
           // Redireciona para a página de consulta de CEP após login bem-sucedido
           response.sendRedirect(request.getContextPath() + "/consultaCEP");
       } else {
           request.setAttribute("erro", "Login ou senha inválidos");
           request.getRequestDispatcher("/index.jsp").forward(request, response);
       }
   }
  
   private boolean autenticar(String login, String senha) {
       return "admin".equals(login) && "123456".equals(senha);
   }
}

