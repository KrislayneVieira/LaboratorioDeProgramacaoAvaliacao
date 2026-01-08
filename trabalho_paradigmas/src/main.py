class Cliente:
    def __init__(self, nome, idade, renda, score):
        self.nome = nome
        self.idade = idade
        self.renda = renda
        self.score = score

class Proposta:
    def __init__(self, cliente, valor_solicitado):
        self.cliente = cliente
        self.valor_solicitado = valor_solicitado

class ResultadoAnalise:
    def __init__(self, status, mensagem, limite_aprovado, taxa_juros):
        self.status = status
        self.mensagem = mensagem
        self.limite_aprovado = limite_aprovado
        self.taxa_juros = taxa_juros

    def __str__(self):
        return f"[{self.status}] {self.mensagem} | Limite: R$ {self.limite_aprovado:.2f} | Juros: {self.taxa_juros*100}%"

class AnaliseRisco:
    def analisar(self, proposta):
        cli = proposta.cliente
        
        # 1. Validação de Idade
        if cli.idade < 18:
            return ResultadoAnalise("REPROVADO", "Cliente menor de idade", 0, 0)
        
        # 2. Definição de Regras baseadas no Score
        limite_calculado = 0
        taxa_juros = 0.0
        
        if cli.score < 500:
            return ResultadoAnalise("REPROVADO", "Score insuficiente", 0, 0)
        elif 500 <= cli.score < 700:
            limite_calculado = cli.renda * 2
            taxa_juros = 0.15
        else: # Score >= 700
            limite_calculado = cli.renda * 5
            taxa_juros = 0.10
            
        # 3. Validação do Montante Solicitado vs Limite
        if proposta.valor_solicitado > limite_calculado:
            return ResultadoAnalise("REPROVADO", "Valor excede limite pre-aprovado", limite_calculado, taxa_juros)
        
        return ResultadoAnalise("APROVADO", "Credito concedido", limite_calculado, taxa_juros)

if __name__ == "__main__":
    clientes_teste = [
        (Cliente("Joao Silva", 25, 5000, 750), 15000),   # Deve Aprovar
        (Cliente("Pedro Menor", 17, 2000, 800), 1000),   # Reprova Idade
        (Cliente("Carlos Excesso", 35, 3000, 650), 50000) # Reprova Limite
    ]
    
    analisador = AnaliseRisco()
    print("--- RESULTADO PYTHON (OO) ---")
    for cliente, valor in clientes_teste:
        proposta = Proposta(cliente, valor)
        resultado = analisador.analisar(proposta)
        print(f"Cliente: {cliente.nome} -> {resultado}")