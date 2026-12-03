;;; Smartdrink.p
;;; The intelligent drinks machine, with an attitude.
;;; Started: 27 11 97
;;; Finished:

;;; This just clears a section of the output screen.

npr('');
npr('');
npr('');
npr('');
npr('');

;;; This initializes all of the global variables I use in the program.

vars name = [];
vars cola1 = 0;
vars orange1 = 0;
vars tea = 0;
vars coffee = 0;
vars choc = 0;
vars sugar = 0;
vars milk = 0;
vars money = 0;

;;; This loads all of the data on the amount of each drink remaining in the machine.

datafile('milk') -> milk;
datafile('cola1') -> cola1;
datafile('orange1') -> orange1;
datafile('tea') -> tea;
datafile('coffee') -> coffee;
datafile('choc') -> choc;
datafile('sugar') -> sugar;
datafile('money') -> money;

;;; This takes the name of the user and stores it for later use.

define name_user();

npr('Welcome to SMARTDRINK, the drinks machine with attitude.');
npr('Written by Chris Thomas');
npr('');
npr('Hello, what is your given name?');
readline() -> name;
    if name = [administrator] then
        admin();
    else
        drink_yn();
    endif;

enddefine;

;;; This asks the user if they actually want a drink.

define drink_yn();

lvars temp1 = [];
[^^name would you like a drink ?] ==>
readline() -> temp1;
    if temp1 = [no] then
        npr('Then why the hell are you talking to me');
        npr('Have a nice day');
        readline() -> temp1;
        if temp1 matches [==] then
            npr('end');
        endif;
    elseif temp1 = [yes] or
           temp1 = [y] then
        select();
    else
        npr('That was a yes or no question');
        drink_yn();
    endif;

enddefine;

;;; This subprocedure finds out what drink the user wants.

define select();

vars choice = [];
[What drink would you like ^^name ?] ==>
readline() -> choice;
    define drink();

    vars temp1 = [];
    vars drink = [];
    vars descrip1 = [];
    vars descrip2 = [];
    '' -> descrip1;
    '' -> descrip2;

        ;;; This subprocedure is for if the user wants tea or coffee.

        define tea_coffee();

            if choice matches [== black ==] then
                'black' -> descrip1;
            elseif choice matches [== milk ==]
                or choice matches [== milky ==] then
                if milk =< 0 then
                    npr('I\'m sorry but I have no milk left, please choice');
                    select();
                endif;
                'milky' -> descrip1;
                milk-1 -> milk;
            else
                npr('Would you like it black or with milk');
                readline() -> temp1;
                if temp1 = [milk] then
                    if milk =< 0 then
                        npr('I\'m sorry but I have no milk left, please');
                        select();
                    endif;
                    'milky' -> descrip1;
                    milk-1 -> milk;
                elseif temp1 = [black] then
                    'black' -> descrip1;
                else
                    [What does *^^temp1* mean ?] ==>
                    npr('I didn\'t understand your answer so you\'re having');
                    'black' -> descrip1;
                endif;
            endif;

            if choice matches [== sparkling ==] or
               choice matches [== fizzy ==] then
                [Theres no way that I am serving you sparkling ^drink] ==>
                readline();
                select();
            endif;

            if choice matches [== sugar ==] then
                if sugar =< 0 then
                    npr('I\'m sorry but I have no sugar left, please choose');
                    select();
                endif;
                'with sugar' -> descrip2;
                sugar-1 -> sugar;
            elseif choice matches [== two ==] then
                if sugar =< 1 then
                    npr('I\'m sorry but I have no sugar left, please choose');
                    select();
                endif;
                'with two sugars' -> descrip2;
                sugar-2 -> sugar;
            elseif choice matches [== three ==] then
                npr('Your too greedy, NO');
                readline();
                npr('');
            else
                npr('How many sugars would you like ?');
                readline() -> temp1;
                if temp1 = [one] or
                   temp1 = [1] then
                    if sugar =< 0 then
                        npr('I\'m sorry but I have no sugar left, please choose');
                        select();
                    endif;
                    'with sugar' -> descrip2;
                    sugar-1 -> sugar;
                elseif temp1 = [two] or
                       temp1 = [2] then
                    if sugar =< 1 then
                        npr('I\'m sorry but I have no sugar left, please');
                        select();
                    endif;
                    'with two sugars' -> descrip2;
                    sugar-2 -> sugar;
                elseif temp1 = [three] or
                       temp1 = [3] or
                       temp1 = [four] or
                       temp1 = [4] then
                    npr('You are too greedy, NO');
                    readline();
                    npr('');
                else
                    'with no sugar' -> descrip2;
                endif;
            endif;

            if choice matches [== extra ==] then
                npr('Did you mean extra sugar or milk');
                readline() -> temp1;
                if temp1 matches [== sugar ==] then
                    if sugar =< 1 then
                        npr('I\'m sorry but I have no sugar left, please');
                        select();
                    endif;
                    'with two sugars' -> descrip2;
                    sugar-2 -> sugar;
                elseif temp1 matches [== milk ==] then
                    if milk =< 1 then
                        npr('I\'m sorry but I have no milk left, please');
                        select();
                    endif;
                    'extra milky' -> descrip1;
                    milk-2 -> milk;
                else
                    npr('GENERAL INTELLIGENCE FAILURE: You can not read');
                endif;
            endif;

        enddefine;

        ;;; This subprocedure is for if the user has selected orange.

        define orange();

            if choice matches [== sparkling ==] or
               choice matches [== fizzy ==] then
                'sparkling' -> descrip1;
            elseif choice matches [== still ==] or
                   choice matches [== flat ==] then
                'still' -> descrip1;
            else
                npr('Do you want still or sparkling orange drink ?');
                readline() -> temp1;
                if temp1 = [still] then
                    'still' -> descrip1;
                elseif temp1 = [sparkling] then
                    'sparkling' -> descrip1;
                else
                    npr('TOTAL BRAIN FAILURE: You obviously can\'t read');
                endif;
            endif;


        enddefine;

        ;;; This is for if the user has selected cola.

        define cola();
            if choice matches [== diet ==] then
                'diet' -> descrip1;
            elseif choice matches [== sugar ==] or
                   choice matches [== non-diet ==] then
                '' -> descrip1;
                if sugar =< 0 then
                    npr('I\'m sorry but I have no normal cola left, please');
                    select();
                endif;
                sugar-1 -> sugar;
            else
                [^^name, would you like normal or diet cola] ==>
                readline() -> temp1;
                if temp1 = [normal] then
                    '' -> descrip1;
                    sugar-1 -> sugar;
                elseif temp1 = [diet] then
                    'diet' -> descrip1;
                else
                    [Why ^^name, why do you not answer correctly?] ==>
                    cola();
                endif;
            endif;
        enddefine;

    if choice matches [== coffee ==] then
        'coffee' -> drink;
        if coffee =< 0 then
            npr('I\'m sorry but I have no coffee left, please choice again');
            select();
        endif;
        coffee-1 -> coffee;
        tea_coffee();
    elseif choice matches [== tea ==] then
        'tea' -> drink;
        if tea =< 0 then
            npr('I\'m sorry but I have no tea left, please choose again');
            select();
        endif;
        tea_coffee();
        tea-1 -> tea;
    elseif choice matches [== chocolate ==] then
        'hot chocolate' -> drink;
        if choc =< 0 then
            npr('I\'m sorry but I have no Hot Chocolate left, please choose');
            select();
        endif;
        choc-1 -> choc;
    elseif choice matches [== orange ==] then
        'orange drink' -> drink;
        if orange1 =< 0 then
            npr('I\'m sorry but I have no orange left, please choose again');
            select();
        endif;
        orange1-1 -> orange1;
        orange();
    elseif choice matches [== cola ==] or
           choice matches [== coke ==] then
        'cola' -> drink;
        if cola1 =< 0 then
            npr('I\'m sorry but I have no Cola left, please choose again');
            select();
        endif;
        cola1-1 -> cola1;
        cola();
    else
        npr('I don\'t have that drink, please ask me for another');
        select();
    endif;

    [Here is your ^descrip1 ^drink ^descrip2] ==>
    [Thank you, and have a nice day] ==>
    save();
    readline();
    npr('end');

    enddefine;

    drink();

enddefine;

;;; This allows the administrator to change the amount of drink
;;; in the machine.

define admin();
lvars key;

    ;;; This actually carries out the filling up procedure.

    define fill_up();
    lvars temp1 = [];

    npr('Would you like to do to the machine');
    readline() -> temp1;
        if temp1 matches [== refill ==] or
           temp1 matches [== drink ==] then
            npr('What would you like to refill?');
            readline() -> temp1;
            if temp1 matches [== sugar ==] then
                50 -> sugar;
            elseif temp1 matches [== coffee ==] then
                50 -> coffee;
            elseif temp1 matches [== tea ==] then
                50 -> tea;
            elseif temp1 matches [== orange ==] then
                50 -> orange1;
            elseif temp1 matches [== cola ==] then
                50 -> cola1;
            elseif temp1 matches [== chocolate ==] then
                50 -> choc;
            elseif temp1 matches [== milk ==] then
                50 -> milk;
            endif;
        endif;

    enddefine;

npr('Please enter Password');
readline() -> key;
    if key = [101] then
        npr('Password Verified');
        fill_up();
        save();
    else
        npr('INTRUDER ALERT - Your Password has been rejected');
        npr('Heres something to cheer you up');
        name_user();
    endif;

enddefine;

define save();

    milk -> datafile('milk');
    orange1 -> datafile('orange1');
    cola1 -> datafile('cola1');
    choc -> datafile('choc');
    sugar -> datafile('sugar');
    tea -> datafile('tea');
    coffee -> datafile('coffee');

    [milk is ^milk] ==>
    [orange is ^orange1] ==>
    [cola is ^cola1] ==>
    [choc is ^choc] ==>
    [sugar is ^sugar] ==>
    [tea is ^tea] ==>
    [coffee is ^coffee] ==>

enddefine;

;;; This starts the whole program running.

name_user();
