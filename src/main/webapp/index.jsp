<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sistema de Login</title>
<style>
/* Reset básico */
* {
 margin: 0;
 padding: 0;
 box-sizing: border-box;
}
/* Fundo canvas */
#bg {
 position: fixed;
 top: 0;
 left: 0;
 width: 100vw;
 height: 100vh;
 z-index: -1;
 background: linear-gradient(135deg, #1e1e2f, #3a3a5a);
}
/* Container do formulário */
.container {
 display: flex;
 justify-content: center;
 align-items: center;
 height: 100vh;
}
/* Formulário */
.Login-form {
 background-color: rgba(0, 0, 0, 0.8);
 padding: 40px 30px;
 border-radius: 15px;
 color: #fff;
 width: 350px;
 text-align: center;
 box-shadow: 0 0 30px rgba(0, 0, 0, 0.5);
}
.Login-form input[type="text"],
.Login-form input[type="password"] {
 width: 100%;
 padding: 10px;
 margin: 10px 0;
 border: none;
 border-radius: 8px;
}
.password-container {
 position: relative;
 width: 100%;
}
.password-container input {
 padding-right: 40px;
 width: 100%;
}
.toggle-password {
 position: absolute;
 right: 10px;
 top: 50%;
 transform: translateY(-50%);
 background: none;
 border: none;
 color: #666;
 cursor: pointer;
 font-size: 14px;
}
.toggle-password:hover {
 color: #fff;
}
.Login-form input[type="submit"] {
 background-color: #4CAF50;
 color: white;
 padding: 12px;
 width: 100%;
 border: none;
 border-radius: 8px;
 cursor: pointer;
 font-size: 16px;
 transition: 0.3s;
}
.Login-form input[type="submit"]:hover {
 background-color: #45a049;
 transform: scale(1.03);
}
.Login-form a {
 color: #ccc;
 text-decoration: none;
 font-size: 14px;
}
.Login-form a:hover {
 text-decoration: underline;
}
/* Loading animation */
.loading {
   display: inline-block;
   width: 20px;
 height: 20px;
 border: 3px solid rgba(255,255,255,.3);
 border-radius: 50%;
 border-top-color: #00aaff;
 animation: spin 1s ease-in-out infinite;
}
@keyframes spin {
   to { transform: rotate(360deg); }
}
/* Error states */
.error-message {
   background: rgba(231, 76, 60, 0.2);
   border: 1px solid #e74c3c;
   border-radius: 8px;
   padding: 10px 15px;
   margin: 10px 0;
   color: #e74c3c;
   text-align: center;
}
/* Success message */
.success-message {
   background: rgba(46, 204, 113, 0.2);
   border: 1px solid #2ecc71;
   border-radius: 8px;
   padding: 15px;
   margin: 10px 0;
   color: #2ecc71;
   text-align: center;
}
.success-message a {
 color: #2ecc71;
 font-weight: bold;
 text-decoration: none;
}
.success-message a:hover {
 text-decoration: underline;
}
</style>
</head>
<body>
<canvas id="bg"></canvas>
<div class="container">
 <form class="Login-form" method="POST" action="<%= request.getContextPath() %>/login">
   <%-- Mostrar mensagens de erro --%>
   <%
       String erro = (String) request.getAttribute("erro");
       if (erro != null) {
   %>
       <div class="error-message">
           Erro: <%= erro %>
       </div>
   <%
       }
   %>
  
   <%-- Mostrar mensagens de sucesso --%>
   <%
       String sucesso = (String) request.getAttribute("sucesso");
       if (sucesso != null) {
   %>
       <div class="success-message">
           <%= sucesso %>
           <br><br>
           <a href="<%= request.getContextPath() %>/login">Fazer Login Novamente</a>
       </div>
   <%
       }
   %>
  
   <%-- Mostrar formulário apenas se não houver mensagem de sucesso --%>
   <% if (sucesso == null) { %>
       <label for="login">Login:</label><br>
       <input type="text" id="login" name="login" required>
       <br><br>
      
       <label for="senha">Senha:</label><br>
       <div class="password-container">
         <input type="password" id="senha" name="senha" required>
         <button type="button" class="toggle-password" onclick="togglePassword()">
           👁️
         </button>
       </div>
       <br><br>
      
       <input type="submit" value="Entrar">
       <br><br>
       <a href="#">Esqueceu a Senha?</a>
   <% } %>
 </form>
</div>
<script>
// Função para mostrar/ocultar senha
function togglePassword() {
 const senhaInput = document.getElementById('senha');
 const toggleBtn = document.querySelector('.toggle-password');
  if (senhaInput.type === 'password') {
   senhaInput.type = 'text';
   toggleBtn.textContent = '🔒';
 } else {
   senhaInput.type = 'password';
   toggleBtn.textContent = '👁️';
 }
}
// Canvas animation code (mantido igual)
window.addEventListener('load', () => {
 const canvas = document.getElementById("bg");
 const ctx = canvas.getContext("2d");
 function resizeCanvas() {
   canvas.width = window.innerWidth;
   canvas.height = window.innerHeight;
 }
 resizeCanvas();
 window.addEventListener("resize", resizeCanvas);
 const mouse = { x: null, y: null, radius: 120 };
 window.addEventListener("mousemove", (e) => { mouse.x = e.x; mouse.y = e.y; });
 class Particle {
   constructor(x, y, size, speedX, speedY) {
     this.x = x;
     this.y = y;
     this.size = size;
     this.speedX = speedX;
     this.speedY = speedY;
   }
   update() {
     this.x += this.speedX;
     this.y += this.speedY;
     if (this.x + this.size > canvas.width || this.x - this.size < 0) this.speedX *= -1;
     if (this.y + this.size > canvas.height || this.y - this.size < 0) this.speedY *= -1;
     const dx = mouse.x - this.x;
     const dy = mouse.y - this.y;
     const distance = Math.sqrt(dx*dx + dy*dy);
     if (distance < mouse.radius) {
       const angle = Math.atan2(dy, dx);
       const force = (mouse.radius - distance) / mouse.radius;
       this.x -= Math.cos(angle) * force * 4;
       this.y -= Math.sin(angle) * force * 4;
     }
   }
   draw() {
     ctx.fillStyle = "rgba(255,255,255,0.8)";
     ctx.beginPath();
     ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
     ctx.fill();
   }
 }
 let particlesArray = [];
 function initParticles() {
   particlesArray = [];
   for (let i = 0; i < 150; i++) {
     const size = Math.random() * 3 + 1;
     const x = Math.random() * canvas.width;
     const y = Math.random() * canvas.height;
     const speedX = (Math.random() - 0.5) * 2;
     const speedY = (Math.random() - 0.5) * 2;
     particlesArray.push(new Particle(x, y, size, speedX, speedY));
   }
 }
 initParticles();
 function connect() {
   for (let a = 0; a < particlesArray.length; a++) {
     for (let b = a; b < particlesArray.length; b++) {
       const dx = particlesArray[a].x - particlesArray[b].x;
       const dy = particlesArray[a].y - particlesArray[b].y;
       const dist = dx*dx + dy*dy;
       if (dist < 9000) {
         ctx.strokeStyle = 'rgba(255,255,255,0.1)';
         ctx.lineWidth = 1;
         ctx.beginPath();
         ctx.moveTo(particlesArray[a].x, particlesArray[a].y);
         ctx.lineTo(particlesArray[b].x, particlesArray[b].y);
         ctx.stroke();
       }
     }
   }
 }
 function animate() {
   ctx.clearRect(0, 0, canvas.width, canvas.height);
   particlesArray.forEach(p => { p.update(); p.draw(); });
   connect();
   requestAnimationFrame(animate);
 }
 animate();
});
</script>
</body>
</html>
