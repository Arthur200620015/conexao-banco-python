import psycopg2


def conectar_banco():
    return psycopg2.connect(
        dbname="aula",
        user="postgres",
        password="postgres",
        host="localhost",
        port="5432"
    )


def criar_tabela():
    conexao = conectar_banco()
    cursor = conexao.cursor()

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS clientes (
            codigo SERIAL PRIMARY KEY,
            nome VARCHAR(100) NOT NULL,
            sobrenome VARCHAR(100),
            nascimento DATE,
            genero VARCHAR(20),
            endereco VARCHAR(150),
            numero VARCHAR(20),
            numerotelefone VARCHAR(20),
            email VARCHAR(100)
        );
    """)

    conexao.commit()
    cursor.close()
    conexao.close()


def inserir_cliente(nome, sobrenome, nascimento, genero, endereco, numero, numerotelefone, email):
    conexao = conectar_banco()
    cursor = conexao.cursor()

    cursor.execute("""
        INSERT INTO clientes 
        (nome, sobrenome, nascimento, genero, endereco, numero, numerotelefone, email)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """, (nome, sobrenome, nascimento, genero, endereco, numero, numerotelefone, email))

    conexao.commit()
    cursor.close()
    conexao.close()


def ler_clientes():
    conexao = conectar_banco()
    cursor = conexao.cursor()

    cursor.execute("""
        SELECT codigo, nome, sobrenome, nascimento, genero, endereco, numero, numerotelefone, email 
        FROM clientes
    """)

    clientes = []

    for row in cursor.fetchall():
        cliente = {
            "Codigo": row[0],
            "Nome": row[1],
            "Sobrenome": row[2],
            "Nascimento": row[3],
            "Genero": row[4],
            "Endereco": row[5],
            "Numero": row[6],
            "NumeroTelefone": row[7],
            "Email": row[8]
        }
        clientes.append(cliente)

    cursor.close()
    conexao.close()

    return clientes