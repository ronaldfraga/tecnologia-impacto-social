# Tecnologia para o Impacto Social: 3 soluções em Java (POO)

Trabalho prático de **Programação Orientada a Objetos** (FAESA, Análise e Desenvolvimento de Sistemas).
São três protótipos de software com impacto social, ligados aos **Objetivos de Desenvolvimento Sustentável (ODS) da ONU** e ambientados em Vitória-ES.

| Solução | ODS | O que resolve |
|---|---|---|
| 🍽️ **Prato Cheio** (`prato-cheio/`) | ODS 2 (Fome Zero), apoio ao ODS 12 | Liga restaurantes que têm comida sobrando a ONGs que alimentam pessoas, com voluntários fazendo a retirada |
| ♻️ **EcoPonto** (`eco-ponto/`) | ODS 12 (Consumo Responsável), apoio aos ODS 11 e 3 | Mostra ao cidadão o ponto de coleta de lixo eletrônico mais próximo e dá pontos que viram recompensas |
| 🦥 **FaunaViva** (`fauna-viva/`) | ODS 15 (Vida Terrestre), apoio ao ODS 14 | Registra resgate, tratamento e soltura de animais silvestres, guardando o histórico completo de cada animal |

## Como executar

É preciso ter o **JDK 11 ou mais novo** (`java -version` para conferir).

**Linux / macOS / Git Bash**
```bash
./executar.sh prato-cheio          # menu interativo
./executar.sh prato-cheio --demo   # demonstração automática
./executar.sh eco-ponto --demo
./executar.sh fauna-viva --demo
```

**Windows (Prompt de Comando)**
```bat
executar.bat prato-cheio
executar.bat eco-ponto --demo
```

**Sem script (qualquer sistema)**
```bash
cd prato-cheio
javac -encoding UTF-8 -d out src/br/faesa/pratocheio/*.java
java -cp out br.faesa.pratocheio.Main
```

Também dá para abrir a pasta de cada solução no IntelliJ, Eclipse ou VS Code e rodar a classe `Main`.

Todos os menus têm uma opção **"Demonstração automática"**, que mostra o fluxo completo e as regras de negócio em funcionamento.

## Estrutura

```
├── prato-cheio/src/br/faesa/pratocheio/   (13 classes)
├── eco-ponto/src/br/faesa/ecoponto/       (13 classes)
├── fauna-viva/src/br/faesa/faunaviva/     (13 classes)
├── docs/diagramas/                        diagramas de classes UML (.png e fonte Mermaid .mmd)
├── executar.sh / executar.bat
└── README.md
```

## Conceitos de POO aplicados

| Conceito | Prato Cheio | EcoPonto | FaunaViva |
|---|---|---|---|
| **Herança** | `Usuario` → `Restaurante`, `Ong`, `Voluntario`; `Alimento` → `RefeicaoPronta`, `AlimentoPerecivel`, `AlimentoNaoPerecivel` | `ItemEletronico` → `Celular`, `Computador`, `Bateria`, `Eletrodomestico` | `Animal` → `Ave`, `Mamifero`, `Reptil`; `Pessoa` → `Veterinario`, `Resgatista` |
| **Polimorfismo** | `prazoSeguroHoras()` muda por tipo de alimento e define a urgência da retirada; `exibirPerfil()` | `pontosPorKg()`, `bonus()` e `instrucoesDescarte()` mudam por item; `calcularPontos()` junta tudo | `avaliarAptidaoSoltura()`: a ave precisa voar, o mamífero precisa comer sozinho e o réptil precisa ter reflexos normais |
| **Encapsulamento** | Atributos `private`; o status da doação só avança por `reservar()` → `iniciarRetirada()` → `confirmarEntrega()`; a capacidade da ONG é validada | O saldo de pontos é privado e só é creditado pelo sistema (método de pacote); o resgate valida o saldo; o CPF aparece mascarado | O status só muda pelos métodos, na ordem certa; o peso é validado; o histórico é exposto como lista somente leitura |
| **Composição** | `Doacao` ◆ `Alimento`; `Usuario` ◆ `Endereco` | `Descarte` ◆ `ItemEletronico`; `PontoColeta` ◆ `Localizacao` | `Animal` ◆ `Resgate`, `Tratamento`, `Soltura` |
| **Agregação** | `PlataformaPratoCheio` ◇ `Usuario`, `Doacao` | `SistemaEcoPonto` ◇ `PontoColeta`, `Cidadao` | `CentroReabilitacao` ◇ `Animal`, `Pessoa` |
| **Associação** | `Doacao` → `Ong`, `Voluntario` | `Descarte` → `PontoColeta` | `Tratamento` → `Veterinario` |

## Diagramas

- [Prato Cheio](docs/diagramas/prato-cheio.png)
- [EcoPonto](docs/diagramas/eco-ponto.png)
- [FaunaViva](docs/diagramas/fauna-viva.png)

## Observações

- Os dados são guardados em memória (listas). Por ser um protótipo, nada é salvo quando o programa fecha.
- Nomes de estabelecimentos, pessoas e pontos de coleta são fictícios.
- O código foi gerado com apoio de IA ("vibe coding"), como o enunciado permite, e foi revisado e testado pelo autor.

**Autor:** Ronald Fraga da Silva (matrícula 26110488), Tecnologia em Análise e Desenvolvimento de Sistemas, FAESA
