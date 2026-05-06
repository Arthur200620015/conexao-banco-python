from banco import criar_tabela, inserir_cliente, ler_clientes


criar_tabela()

inserir_cliente(
    "Arthur",
    "Svidzinski",
    "2004-01-01",
    "Masculino",
    "Rua Exemplo",
    "123",
    "42988332352",
    "arthursvidzinskibr@gmail.com"
)

clientes = ler_clientes()

for cliente in clientes:
    print(cliente)