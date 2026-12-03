;;; Stock the SMARTDRINK machine with 50 of everything.
;;; Run this once before smartdrink.p, from the same directory.

50 -> datafile('milk');
50 -> datafile('sugar');
50 -> datafile('tea');
50 -> datafile('coffee');
50 -> datafile('choc');
50 -> datafile('cola1');
50 -> datafile('orange1');
npr('SMARTDRINK is stocked');
