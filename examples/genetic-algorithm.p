/*---------------------------------------------------------------------
EXERCISE 1
SIMPLE GENERATIONAL GENETIC ALGORITHM
SOLUTION IN POP-11

This file is available on-line at URL:
http://www.cs.bham.ac.uk:/~rmp/sem3a4/example1.p
-----------------------------------------------------------------------
PROBLEM 1: find the number in {0,1,...,1023} whose DECIMAL
representation has the maximum number of 0-to-1 transitions.
KNOWN SOLUTION: 0101 (binary 0001100101)

PROBLEM 2: find the number in {0,1,...,1023} whose BINARY
representation has the maximum number of 0-to-1 transitions.
SOLUTION: ?? (binary ??)

PROBLEM 3: find the number in {0,1,...,1023} whose OCTAL
representation has the maximum number of 0-to-1 transitions.
SOLUTION: ?? (binary ??)
---------------------------------------------------------------------*/

;;; Global variables

vars pop_size = 100;          ;;; Number of individuals in the population
vars chrom_len = 10;          ;;; Number of bits per chromosome
vars max_generations = 10;    ;;; Number of generations
vars chromosome_base = 2;     ;;; Base in which we represent the solutions
vars fitness_base = 10;       ;;; Base in which we count the 0/1 transitions
                              ;;; CHANGE THIS TO SOLVE PROBLEMS 2 AND 3

;;; Functions implementing the GA

define generate_random_chrom() -> chrom;
    lvars x;

    initv( chrom_len ) -> chrom;
    for x to chrom_len do
        random0(chromosome_base) -> chrom(x);
    endfor;
enddefine;

define decode_chrom( chrom, base ) -> sol;
    lvars x;

    0 -> sol;
    for x to chrom_len do
        sol + chrom(x) * base ** (chrom_len - x) -> sol;
    endfor;
enddefine;

define encode_chrom( num, base ) -> vec;
    lvars x, figure;

    {%
      for x to chrom_len do
          num // (base ** (chrom_len - x)) -> (num, figure );
          figure;
      endfor;
    %} -> vec;
enddefine;

define evaluate_fitness( chrom ) -> fit;
    lvars x, sol, other_repr;

    ;;; If the problem is finding transitions in the binary representation
    ;;; of sol then chrom == other_repr and the following two procedure
    ;;; calls could be omitted.
    decode_chrom( chrom, chromosome_base ) -> sol;
    encode_chrom( sol, fitness_base ) -> other_repr;

    0 -> fit;
    for x from 2 to chrom_len do
        if other_repr(x-1) == 0 and other_repr(x) == 1 then
            fit + 1 -> fit;
        endif;
    endfor;
enddefine;

define generate_random_pop() -> pop;
    lvars x;

    initv( pop_size) -> pop;
    for x to pop_size do
        generate_random_chrom() -> pop(x);
    endfor;
enddefine;

define evaluate_population(pop, fitness);
    lvars x;

    for x to pop_size do
        evaluate_fitness(pop(x)) -> fitness(x);
    endfor;
enddefine;

define sort_pop( pop, fitness );
    lvars x, y;

    for x to pop_size-1 do
        for y from x+1 to pop_size do
            if fitness(y) > fitness(x) then
                (pop(y), pop(x)) -> (pop(x), pop(y));
                (fitness(y), fitness(x)) -> (fitness(x), fitness(y));
            endif;
        endfor;
    endfor;
enddefine;

define crossover( chrom1, chrom2 ) -> offspring;
    lvars x, crossover_site = random0(chrom_len+1);

    {%
      for x to chrom_len do
          if x <= crossover_site then
              chrom1(x);
          else
              chrom2(x);
          endif;
      endfor;
    %} -> offspring;
enddefine;

define new_generation( pop, fitness );
    lvars x, parent1, parent2;

    for x from intof(pop_size/2) to pop_size do
        random(intof(pop_size/2)-1) -> parent1;
        random(intof(pop_size/2)-1) -> parent2;
        crossover(pop(parent1),pop(parent2)) -> pop(x);
        evaluate_fitness(pop(x)) -> fitness(x);
    endfor;
    sort_pop( pop, fitness );
enddefine;

define print_report(pop,fitness, generation);

    npr('GENERATION:' >< generation);
    npr('Best chromosome:' >< (pop(1)) >< ' Fitness = ' >< (fitness(1)));
    npr('Decimal value = ' >< (decode_chrom( pop(1), chromosome_base )));
    npr('Base '>< (fitness_base) >< ' value = ' ><
        (encode_chrom( decode_chrom( pop(1), chromosome_base ), fitness_base )));
    nl(1);
enddefine;

;;; This is the main function which will run the GA

define ga();
    lvars generation;
    lvars fitness = initv( pop_size );
    lvars pop = generate_random_pop();    ;;; Random initialisation

    evaluate_population(pop,fitness);
    sort_pop( pop, fitness );
    for generation to max_generations do
        new_generation(pop,fitness);
        print_report(pop,fitness, generation);
    endfor;
enddefine;
