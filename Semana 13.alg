algoritmo "MensageiroDoPipelineLocal"

// --- Nosso "Canal" de Alertas ---
procedimento enviarAlerta(status, texto: literal)
inicio
   escreval("")

   se (status = "sucesso") entao
      escreval("--- ALERTA DE SUCESSO ---")
      escreval("Mensagem: ", texto)
      escreval("-------------------------")
   senao
      escreval("--- ALERTA DE ERRO ---")
      escreval("Mensagem: ", texto)
      escreval("----------------------")
   fimse

   escreval("")
fimprocedimento

// --- Função que Simula o Build ---
funcao executarBuild : logico
var
   resultado : inteiro
inicio
   resultado <- randi(2)

   se (resultado = 1) entao
      retorne verdadeiro
   senao
      retorne falso
   fimse
fimfuncao

// --- Programa Principal ---
var
   buildSucesso : logico

inicio
   buildSucesso <- executarBuild()

   se (buildSucesso) entao
      enviarAlerta("sucesso", "O build da versao 1.2.0 foi concluido.")
   senao
      enviarAlerta("erro", "O build falhou no commit a3b1c9.")
   fimse

fimalgoritmo