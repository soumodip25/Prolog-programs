
% =====================================
% KARAN FAMILY TREE
% =====================================

% Gender facts

male(rabindranath_karan).
male(poreshu_ghosh).
male(satya_karan).
male(bipad_karan).
male(torun_mandal).
male(subendhu_karan).
male(soumodip_karan).
male(suhit_karan).
male(vambal_ghosh).
male(subhasis_mandal).
male(raju_mandal).

female(belarani_karan).
female(ganga_ghosh).
female(yamuna_mandal).
female(malina_karan).
female(nupur_karan).
female(rumpa_pan).
female(sampa_bhuniya).

% Marriage relationships

husband(rabindranath_karan, belarani_karan).
husband(poreshu_ghosh, ganga_ghosh).
husband(satya_karan, malina_karan).
husband(bipad_karan, nupur_karan).
husband(torun_mandal, yamuna_mandal).

% Parent relationships

% Grandparents' children

parent(rabindranath_karan, ganga_ghosh).
parent(belarani_karan, ganga_ghosh).

parent(rabindranath_karan, satya_karan).
parent(belarani_karan, satya_karan).

parent(rabindranath_karan, bipad_karan).
parent(belarani_karan, bipad_karan).

parent(rabindranath_karan, yamuna_mandal).
parent(belarani_karan, yamuna_mandal).

% Ganga's children

parent(ganga_ghosh, vambal_ghosh).
parent(ganga_ghosh, sampa_bhuniya).
parent(poreshu_ghosh, vambal_ghosh).
parent(poreshu_ghosh, sampa_bhuniya).

% Satya's children

parent(satya_karan, subendhu_karan).
parent(satya_karan, rumpa_pan).
parent(malina_karan, subendhu_karan).
parent(malina_karan, rumpa_pan).

% Bipad's children

parent(bipad_karan, soumodip_karan).
parent(bipad_karan, suhit_karan).
parent(nupur_karan, soumodip_karan).
parent(nupur_karan, suhit_karan).

% Yamuna's children

parent(yamuna_mandal, subhasis_mandal).
parent(yamuna_mandal, raju_mandal).
parent(torun_mandal, subhasis_mandal).
parent(torun_mandal, raju_mandal).

% =====================================
% FAMILY RELATIONSHIP RULES
% =====================================

father(X,Y) :-
    male(X),
    parent(X,Y).

mother(X,Y) :-
    female(X),
    parent(X,Y).

child(X,Y) :-
    parent(Y,X).

son(X,Y) :-
    male(X),
    parent(Y,X).

daughter(X,Y) :-
    female(X),
    parent(Y,X).

grandparent(X,Y) :-
    parent(X,Z),
    parent(Z,Y).

grandfather(X,Y) :-
    male(X),
    grandparent(X,Y).

grandmother(X,Y) :-
    female(X),
    grandparent(X,Y).

sibling(X,Y) :-
    parent(Z,X),
    parent(Z,Y),
    X \= Y.

brother(X,Y) :-
    male(X),
    sibling(X,Y).

sister(X,Y) :-
    female(X),
    sibling(X,Y).

spouse(X,Y) :-
    husband(X,Y).

spouse(X,Y) :-
    husband(Y,X).

% =====================================
% END OF FAMILY TREE
% =====================================
