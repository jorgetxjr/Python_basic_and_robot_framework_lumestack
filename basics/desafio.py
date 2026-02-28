# 1 função para cadastrar usuários e lista como um "banco de dados"

dbUsers=[]

def cadastrarUsuario():
    nome=input("Entre com o nome do cliente: ")
    idade =int(input("Entre com a idade do cliente: "))
    renda=float(input("Entre com a renda mensal do cliente: "))
    score=int(input("Entre com o score de crédito do cliente: "))

    cadastro={"nome":nome,"idade":idade,"renda mensal":renda,"score de credito":score}

    return cadastro

#2 verificação de elegibilidade
def elegivelCredito(cliente:dict):
    if cliente["idade"]<18:
        return False
    if cliente["renda mensal"]<=1000.00:
        return False
    if cliente["score de credito"]<300:
        return False
    
    return True

#3 Exibição do usuário
def mostrarUsuario():
    flag=False
    #for i in range(len(dbUsers)):
    #    print(f"{i+1} - {dbUsers[i]["nome"]}")
    nomeBuscado=input("Entre com o nome buscado: ")
    for i, usuario in enumerate(dbUsers):
        nameUser=usuario["nome"]
        if nomeBuscado.lower() in nameUser.lower():
            print(f"{i+1} - {usuario["nome"]}")
            flag=True
    
    if flag:
        opcao = int(input("Selecione o usuário para ver dados completos: "))
        print(dbUsers[opcao-1])
    else:
        print("Nenhum usuário encontrado.")
    
#4 exibe o número total de usuários e seus nomes
def mostrarNomes():
    for i in range(len(dbUsers)):
        print(f"{i+1} - {dbUsers[i]["nome"]}")

#extra
def menuPrincipal():
    print("1: Cadastrar usuário")
    print("2: verificar elegibilidade de crédito")
    print("3: Mostrar dado de usuário")
    print("4: listar usuários")
    print("5: sair")

def main():
    while True:
        opcao=0
        while opcao > 5 or opcao < 1:
            print()
            menuPrincipal()
            opcao=int(input("Entre com uma opção do menu: "))
            print()
            if opcao > 5 or opcao < 1:
                print("Valor inválido!")

        if opcao == 1:
            dbUsers.append(cadastrarUsuario())

        if opcao == 2:
            mostrarNomes()
            selectedUser=int(input("Selecione um usuário para ser avaliado: "))
            if elegivelCredito(dbUsers[selectedUser-1]):
                print("Elegível para crédito")
            else:
                print("Não elegível para crédito")

        if opcao == 3:
            mostrarUsuario()

        if opcao == 4:
            mostrarNomes()
            print(f"Total de cadastros: {len(dbUsers)}")

        if opcao == 5:
            print("Fim do programa!")
            break

main()