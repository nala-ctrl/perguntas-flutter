enum Competency {
  variables('Variáveis e tipos', 'escolha tipos para os campos de um cadastro'),
  operators(
    'Operadores e expressões',
    'avalie expressões alterando os parênteses',
  ),
  conditions(
    'Condicionais',
    'teste decisões com valores abaixo, acima e exatamente no limite',
  ),
  loops('Repetições', 'acompanhe o contador e o acumulador a cada iteração'),
  functions(
    'Funções e escopo',
    'compare parâmetros, variáveis locais e valores retornados',
  ),
  structures(
    'Estruturas de dados básicas',
    'simule inserções e remoções em listas, filas e pilhas',
  ),
  algorithms(
    'Algoritmos e resolução de problemas',
    'decomponha um problema em passos e teste entradas pequenas',
  ),
  debugging(
    'Interpretação de código e Debug',
    'registre os valores das variáveis até a primeira divergência',
  );

  const Competency(this.label, this.practice);
  final String label;
  final String practice;
}
