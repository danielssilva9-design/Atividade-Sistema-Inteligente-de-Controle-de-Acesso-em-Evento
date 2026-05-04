Algoritmo "controle_de_acessos"
// Disciplina   : [Linguagem e Lógica de Programação]
// Professor   : Antonio Carlos Nicolodi
// Descrição   : Aqui você descreve o que o programa faz! (função)
// Autor(a)    : Nome do(a) aluno(a)
// Data atual  : 04/05/2026
Var
   opcao: inteiro
   nome: caractere
   idade: inteiro
tip: inteiro
   acompanhante: caractere

   total, inteira, meia, vip: inteiro
   negadas: inteiro

   nomesNegados: vetor[1..100] de caractere
   i, qtdNegados: inteiro


Inicio
   total <- 0
   inteira <- 0
   meia <- 0
   vip <- 0
   negadas <- 0
   qtdNegados <- 0

   repita

      escreval("===== MENU =====")
      escreval("1 - Cadastrar participante")
      escreval("2 - Exibir Relatório")
      escreval("3 - Encerrar")
      leia(opcao)
      escolha opcao

      caso 1

         escreva("Nome: ")
         leia(nome)


         repita
            escreva("Idade: ")
            leia(idade)
         ate idade > 0


         repita
            escreval("Tipo de ingresso:")
            escreval("1 - Inteira")
            escreval("2 - Meia")
            escreval("3 - VIP")
            leia(tip)
         ate tip >= 1 e tip <= 3

         total <- total + 1


         se tip = 3 entao
            vip <- vip + 1
            escreval("Entrada permitida (VIP)")

         senao

            se idade < 12 entao
               escreva("Está com acompanhante? (S/N): ")
               leia(acompanhante)

               se acompanhante = "S" entao
                  escreval("A entrada foi permitida")
                  se tip = 1 entao
                     inteira <- inteira + 1
                  senao
                     meia <- meia + 1
                  fimse
               senao
                  escreval("A entrada foi negada")
                  negadas <- negadas + 1
                  qtdNegados <- qtdNegados + 1
                  nomesNegados[qtdNegados] <- nome
               fimse

            senao

               se tip = 2 entao

                  se idade <= 21 ou idade >= 60 entao
                     escreval("A entrada foi permitida")
                     meia <- meia + 1
                  senao
                     escreval("A entrada foi negada")
                     negadas <- negadas + 1
                     qtdNegados <- qtdNegados + 1
                     nomesNegados[qtdNegados] <- nome
                  fimse

               senao

                  escreval("A entrada foi permitida")
                  inteira <- inteira + 1
               fimse

            fimse

         fimse

      caso 2

         escreval("===== RELATÓRIO =====")
         escreval("Total participantes: ", total)
         escreval("Inteira: ", inteira)
         escreval("Meia: ", meia)
         escreval("VIP: ", vip)

         se total > 0 entao
            escreval("Percentual Inteira: ", (inteira/total)*100:2, "%")
            escreval("Percentual Meia: ", (meia/total)*100:2, "%")
            escreval("Percentual VIP: ", (vip/total)*100:2, "%")
         fimse
         escreval("Entradas negadas: ", negadas)

         escreval("Nomes recusados:")
         para i de 1 ate qtdNegados faca
            escreval(nomesNegados[i])
         fimpara

      fimescolha

   ate opcao = 3

   escreval("Fim do sistema.")

Fimalgoritmo