# Transformada Wavelet Discreta de Haar (DWT/IDWT) com Computação Aproximada.

Este projeto implementa a Transformada Wavelet Discreta de Haar (DHWT - Discrete Haar Wavelet Transform) e sua inversa (IDHWT) em VHDL. O principal foco desta arquitetura é a exploração de Computação Aproximada (Approximate Computing) através de somadores truncados, visando redução de área e consumo de energia em FPGAs/ASICs, avaliando o trade-off entre custo de hardware e qualidade do sinal reconstruído.

## Arquitetura e Estrutura do Projeto

O cálculo da Wavelet de Haar baseia-se em médias e diferenças de sinais (filtros passa-baixa e passa-alta). Para otimizar isso em hardware, o projeto utiliza aritmética customizada e deslocamento de bits em vez de divisões reais.

## Componentes Matemáticos:

Somador_Nbits (Customizado com Truncamento): Um somador em nível de portas lógicas (XOR/MUX). Ele recebe o parâmetro K, que define quantos bits menos significativos (LSBs) serão truncados (aterrados em '0'). A soma real ocorre apenas do bit K ao N.

Subtrator_Nbits: Subtrator em complemento de 2 em nível de portas, mantendo a precisão total.

Ferramentas Padrão (Ferramenta_Somador_Nbits / Ferramenta_Subtrator_Nbits): Módulos que utilizam os operadores aritméticos nativos do VHDL (+ e -), usados para cálculos exatos na reconstrução (IDWT) ou como padrão-ouro para comparação de síntese.

## Módulos Principais (Core):

DWT_m2: Recebe 4 amostras de entrada (X1 a X4) e calcula os coeficientes da Transformada de Haar: Aproximação (LL) e Detalhes (LH, HL, HH). A divisão por 2 (inerente à Wavelet de Haar) é implementada nativamente através de um deslocamento de bits na fiação (N+1 DOWNTO 1).

IDWT_m2: Módulo de Transformada Inversa. Recebe os coeficientes e reconstrói as 4 amostras de sinal originais (X1 a X4).

## Avaliação de Truncamento Paralelo (DHWT_IDHWT_trunc):

O arquivo top-level DHWT_IDHWT_trunc é uma estrutura de teste e avaliação (testbed). Ele instacia oito conjuntos completos de DWT e IDWT simultaneamente, aplicando a mesma entrada.

Cada conjunto utiliza um valor progressivo de truncamento (K = 1 até K = 8).

Objetivo: Permitir que o projetista extraia os sinais de saída (iLL1 a iLL8) em simulação (via Testbench) e meça o Erro Quadrático Médio (MSE) ou PSNR do sinal processado, avaliando qual nível de truncamento K oferece o melhor balanço entre qualidade e economia de recursos de hardware.

## Detalhes de Implementação:

Aritmética: O design não utiliza blocos DSP complexos. As operações são baseadas em portas lógicas e os deslocamentos de divisão são feitos por rearranjo de fios virtuais no VHDL, garantindo processamento rápido e de baixa latência.

Generics: 
N: Define a largura de banda do sinal de entrada (o padrão do Top-Level é 8 bits, comum em processamento de pixels de imagem).

K: Define o grau de aproximação do somador no estágio DWT. Quanto maior o K, menor a área ocupada, porém maior o erro de reconstrução.


