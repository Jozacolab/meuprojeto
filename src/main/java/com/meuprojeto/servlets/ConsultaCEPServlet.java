package com.meuprojeto.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.regex.Pattern;
import java.util.regex.Matcher;

public class ConsultaCEPServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String VIACEP_API_URL = "https://viacep.com.br/ws/";
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/consultaCEP.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String cep = request.getParameter("cep");
        
        // Remove caracteres não numéricos do CEP
        if (cep != null) {
            cep = cep.replaceAll("[^0-9]", "");
        }
        
        // Validação básica do CEP (deve ter 8 dígitos)
        if (cep == null || cep.length() != 8) {
            request.setAttribute("erro", "CEP inválido! Digite apenas números (8 dígitos).");
            request.getRequestDispatcher("/consultaCEP.jsp").forward(request, response);
            return;
        }
        
        try {
            // Faz a requisição para a API ViaCEP
            String jsonResponse = consultarCEP(cep);
            
            // Parse do JSON manualmente
            Endereco endereco = parseJsonToEndereco(jsonResponse);
            
            // Verifica se o CEP foi encontrado
            if (endereco.getErro() != null && endereco.getErro()) {
                request.setAttribute("erro", "CEP não encontrado!");
            } else {
                request.setAttribute("endereco", endereco);
            }
            
        } catch (Exception e) {
            request.setAttribute("erro", "Erro ao consultar CEP: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/consultaCEP.jsp").forward(request, response);
    }
    
    private String consultarCEP(String cep) throws IOException {
        String urlString = VIACEP_API_URL + cep + "/json/";
        URL url = new URL(urlString);
        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
        connection.setRequestMethod("GET");
        connection.setConnectTimeout(5000);
        connection.setReadTimeout(5000);
        
        int responseCode = connection.getResponseCode();
        
        BufferedReader reader;
        if (responseCode == HttpURLConnection.HTTP_OK) {
            reader = new BufferedReader(new InputStreamReader(connection.getInputStream(), "UTF-8"));
        } else {
            reader = new BufferedReader(new InputStreamReader(connection.getErrorStream(), "UTF-8"));
        }
        
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            response.append(line);
        }
        reader.close();
        connection.disconnect();
        
        return response.toString();
    }
    
    // Método para fazer parse manual do JSON retornado pela ViaCEP
    private Endereco parseJsonToEndereco(String json) {
        Endereco endereco = new Endereco();
        
        // Remove espaços e quebras de linha
        json = json.trim();
        
        // Verifica se há erro
        if (json.contains("\"erro\":true") || json.contains("\"erro\": true")) {
            endereco.setErro(true);
            return endereco;
        }
        
        // Extrai os campos do JSON usando regex
        endereco.setCep(extrairValorJson(json, "cep"));
        endereco.setLogradouro(extrairValorJson(json, "logradouro"));
        endereco.setComplemento(extrairValorJson(json, "complemento"));
        endereco.setBairro(extrairValorJson(json, "bairro"));
        endereco.setLocalidade(extrairValorJson(json, "localidade"));
        endereco.setUf(extrairValorJson(json, "uf"));
        endereco.setIbge(extrairValorJson(json, "ibge"));
        endereco.setGia(extrairValorJson(json, "gia"));
        endereco.setDdd(extrairValorJson(json, "ddd"));
        endereco.setSiafi(extrairValorJson(json, "siafi"));
        
        return endereco;
    }
    
    // Método auxiliar para extrair valores do JSON
    private String extrairValorJson(String json, String campo) {
        Pattern pattern = Pattern.compile("\"" + campo + "\"\\s*:\\s*\"([^\"]*)\"");
        Matcher matcher = pattern.matcher(json);
        if (matcher.find()) {
            String valor = matcher.group(1);
            return valor.isEmpty() ? null : valor;
        }
        return null;
    }
    
    // Classe para representar o endereço retornado pela API
    public static class Endereco {
        private String cep;
        private String logradouro;
        private String complemento;
        private String bairro;
        private String localidade;
        private String uf;
        private String ibge;
        private String gia;
        private String ddd;
        private String siafi;
        private Boolean erro;
        
        // Getters e Setters
        public String getCep() { return cep; }
        public void setCep(String cep) { this.cep = cep; }
        
        public String getLogradouro() { return logradouro; }
        public void setLogradouro(String logradouro) { this.logradouro = logradouro; }
        
        public String getComplemento() { return complemento; }
        public void setComplemento(String complemento) { this.complemento = complemento; }
        
        public String getBairro() { return bairro; }
        public void setBairro(String bairro) { this.bairro = bairro; }
        
        public String getLocalidade() { return localidade; }
        public void setLocalidade(String localidade) { this.localidade = localidade; }
        
        public String getUf() { return uf; }
        public void setUf(String uf) { this.uf = uf; }
        
        public String getIbge() { return ibge; }
        public void setIbge(String ibge) { this.ibge = ibge; }
        
        public String getGia() { return gia; }
        public void setGia(String gia) { this.gia = gia; }
        
        public String getDdd() { return ddd; }
        public void setDdd(String ddd) { this.ddd = ddd; }
        
        public String getSiafi() { return siafi; }
        public void setSiafi(String siafi) { this.siafi = siafi; }
        
        public Boolean getErro() { return erro; }
        public void setErro(Boolean erro) { this.erro = erro; }
    }
}

