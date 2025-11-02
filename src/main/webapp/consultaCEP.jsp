<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<%@ page import="com.meuprojeto.servlets.ConsultaCEPServlet.Endereco" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Consulta de CEP</title>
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
 flex-direction: column;
 justify-content: center;
 align-items: center;
 min-height: 100vh;
 padding: 20px;
}
/* Formulário */
.consulta-form {
 background-color: rgba(0, 0, 0, 0.8);
 padding: 40px 30px;
 border-radius: 15px;
 color: #fff;
 width: 100%;
 max-width: 600px;
 text-align: center;
 box-shadow: 0 0 30px rgba(0, 0, 0, 0.5);
 margin-bottom: 30px;
}
.consulta-form h1 {
 margin-bottom: 20px;
 color: #4CAF50;
 font-size: 28px;
}
.consulta-form label {
 display: block;
 text-align: left;
 margin-bottom: 8px;
 font-weight: bold;
}
.consulta-form input[type="text"] {
 width: 100%;
 padding: 12px;
 margin: 10px 0 20px 0;
 border: none;
 border-radius: 8px;
 font-size: 16px;
 background-color: #fff;
 color: #333;
}
.consulta-form input[type="text"]:focus {
 outline: 2px solid #4CAF50;
}
.consulta-form input[type="submit"] {
 background-color: #4CAF50;
 color: white;
 padding: 12px 30px;
 border: none;
 border-radius: 8px;
 cursor: pointer;
 font-size: 16px;
 transition: 0.3s;
 margin-top: 10px;
}
.consulta-form input[type="submit"]:hover {
 background-color: #45a049;
 transform: scale(1.03);
}
.consulta-form a {
 color: #ccc;
 text-decoration: none;
 font-size: 14px;
 display: inline-block;
 margin-top: 15px;
}
.consulta-form a:hover {
 text-decoration: underline;
 color: #4CAF50;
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
   padding: 15px;
   margin: 15px 0;
   color: #e74c3c;
   text-align: center;
}
/* Resultado do CEP */
.resultado-container {
 background-color: rgba(0, 0, 0, 0.8);
 padding: 30px;
 border-radius: 15px;
 color: #fff;
 width: 100%;
 max-width: 600px;
 box-shadow: 0 0 30px rgba(0, 0, 0, 0.5);
}
.resultado-container h2 {
 color: #4CAF50;
 margin-bottom: 20px;
 text-align: center;
 font-size: 24px;
}
.endereco-info {
 background-color: rgba(76, 175, 80, 0.1);
 border-left: 4px solid #4CAF50;
 padding: 20px;
 border-radius: 8px;
 margin-bottom: 15px;
}
.endereco-info h3 {
 color: #4CAF50;
 margin-bottom: 15px;
 font-size: 18px;
}
.info-row {
 display: flex;
 justify-content: space-between;
 padding: 10px 0;
 border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}
.info-row:last-child {
 border-bottom: none;
}
.info-label {
 font-weight: bold;
 color: #ccc;
 width: 40%;
 text-align: left;
}
.info-value {
 color: #fff;
 width: 60%;
 text-align: right;
 word-break: break-word;
}
.info-value:empty::before {
 content: "N/A";
 color: #888;
}
.btn-nova-consulta {
 background-color: #4CAF50;
 color: white;
 padding: 12px 30px;
 border: none;
 border-radius: 8px;
 cursor: pointer;
 font-size: 16px;
 transition: 0.3s;
 margin-top: 20px;
 text-decoration: none;
 display: inline-block;
}
.btn-nova-consulta:hover {
 background-color: #45a049;
 transform: scale(1.03);
}
</style>
</head>
<body>
<canvas id="bg"></canvas>
<div class="container">
 <div class="consulta-form">
   <h1>🔍 Consulta de CEP</h1>
   
   <%-- Mostrar mensagens de erro --%>
   <%
       String erro = (String) request.getAttribute("erro");
       if (erro != null) {
   %>
       <div class="error-message">
           <%= erro %>
       </div>
   <%
       }
   %>
  
   <form method="POST" action="consultaCEP">
       <label for="cep">CEP (apenas números):</label>
       <input type="text" 
              id="cep" 
              name="cep" 
              pattern="[0-9]{8}" 
              maxlength="8" 
              placeholder="Ex: 01310100"
              required
              oninput="this.value = this.value.replace(/[^0-9]/g, '')">
       
       <input type="submit" value="Consultar CEP">
   </form>
   
   <a href="<%= request.getContextPath() %>/login">← Voltar para Login</a>
 </div>
 
 <%-- Mostrar resultado do CEP --%>
 <%
     Endereco endereco = (Endereco) request.getAttribute("endereco");
     if (endereco != null && (endereco.getErro() == null || !endereco.getErro())) {
 %>
     <div class="resultado-container">
         <h2>📍 Endereço Encontrado</h2>
         
         <div class="endereco-info">
             <h3>Informações do Endereço</h3>
             
             <div class="info-row">
                 <span class="info-label">CEP:</span>
                 <span class="info-value"><%= endereco.getCep() != null ? endereco.getCep() : "N/A" %></span>
             </div>
             
             <div class="info-row">
                 <span class="info-label">Logradouro:</span>
                 <span class="info-value"><%= endereco.getLogradouro() != null ? endereco.getLogradouro() : "N/A" %></span>
             </div>
             
             <% if (endereco.getComplemento() != null && !endereco.getComplemento().isEmpty()) { %>
             <div class="info-row">
                 <span class="info-label">Complemento:</span>
                 <span class="info-value"><%= endereco.getComplemento() %></span>
             </div>
             <% } %>
             
             <div class="info-row">
                 <span class="info-label">Bairro:</span>
                 <span class="info-value"><%= endereco.getBairro() != null ? endereco.getBairro() : "N/A" %></span>
             </div>
             
             <div class="info-row">
                 <span class="info-label">Cidade:</span>
                 <span class="info-value"><%= endereco.getLocalidade() != null ? endereco.getLocalidade() : "N/A" %></span>
             </div>
             
             <div class="info-row">
                 <span class="info-label">Estado (UF):</span>
                 <span class="info-value"><%= endereco.getUf() != null ? endereco.getUf() : "N/A" %></span>
             </div>
             
             <% if (endereco.getDdd() != null && !endereco.getDdd().isEmpty()) { %>
             <div class="info-row">
                 <span class="info-label">DDD:</span>
                 <span class="info-value"><%= endereco.getDdd() %></span>
             </div>
             <% } %>
             
             <% if (endereco.getIbge() != null && !endereco.getIbge().isEmpty()) { %>
             <div class="info-row">
                 <span class="info-label">Código IBGE:</span>
                 <span class="info-value"><%= endereco.getIbge() %></span>
             </div>
             <% } %>
             
             <% if (endereco.getSiafi() != null && !endereco.getSiafi().isEmpty()) { %>
             <div class="info-row">
                 <span class="info-label">Código SIAFI:</span>
                 <span class="info-value"><%= endereco.getSiafi() %></span>
             </div>
             <% } %>
         </div>
         
         <a href="consultaCEP" class="btn-nova-consulta">Nova Consulta</a>
     </div>
 <%
     }
 %>
</div>
<script>
// Canvas animation code (igual ao index.jsp)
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

// Auto-focus no campo CEP quando a página carregar
document.addEventListener('DOMContentLoaded', function() {
 const cepInput = document.getElementById('cep');
 if (cepInput) {
   cepInput.focus();
 }
});
</script>
</body>
</html>

