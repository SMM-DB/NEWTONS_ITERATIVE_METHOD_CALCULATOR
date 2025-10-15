disp("Welcome to Shawn Malinao's Newton Iterative Method Calculator where it finds the root of an equation with the said Method");
%Initializing symbolic variables
syms G1 G1_Added G2 G2_Added G3 G3_Added
% Coefficients and Terms
user_prompt_for_coefficient_value = "Value for the coefficient of";
Coefficient_1st = input(user_prompt_for_coefficient_value + " x^4 ");
Coefficient_2nd = input(user_prompt_for_coefficient_value + " x^3 ");
Coefficient_3rd = input(user_prompt_for_coefficient_value + " x^2 ");
Coefficient_4th = input(user_prompt_for_coefficient_value + " x ");
Coefficient_5th = input(user_prompt_for_coefficient_value + " Constant ");
% Inputting x and calculating  the Terms
user_prompt_for_x_value = "What value of x you want to start the iteration?     ";
%x = double(input(user_prompt_for_x_value));
function [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th)
%Funtion body: Creates the terms of the eq. with given coef
Term_1st = Coefficient_1st*x^4;
Term_2nd = Coefficient_2nd*x^3;
Term_3rd = Coefficient_3rd*x^2;
Term_4th = Coefficient_4th*x;
Term_5th = Coefficient_5th;
end
%[Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
% Initialize arrays
function [x_values, G1_values, G1_Added_values, Status_G1_values, G2_values, G2_Added_values, G2_Subtracted_values, Status_G2_Added_values, Status_G2_Subtracted_values, G3_values, G3_Added_values, Status_G3_values, sign_change_detector, counter, Iterations, Iterations_values, Table, Status_G1, Status_G2_Added, Status_G2_Subtracted, Status_G3, Continue_user, Continue_user_validation] = initialize_arrays()
% Initilizes arrayes and sets sign_change_detector and counter to 0
x_values = [];
G1_values = [];
G1_Added_values = [];
Status_G1_values = [];
G2_values = [];
G2_Added_values = [];
Status_G2_Added_values = [];
G2_Subtracted_values = [];
Status_G2_Subtracted_values = [];
G3_values = [];
G3_Added_values = [];
Status_G3_values = [];
sign_change_detector = 0;
counter = 0;
Iterations = 0;
Iterations_values = [];
Table = [];
Status_G1 = "";
Status_G2_Added = "";
Status_G2_Subtracted = "";
Status_G3 = "";
Continue_user = "Y";
Continue_user_validation = 0;
end
[x_values, G1_values, G1_Added_values, Status_G1_values, G2_values, G2_Added_values, G2_Subtracted_values, Status_G2_Added_values, Status_G2_Subtracted_values, G3_values, G3_Added_values, Status_G3_values, sign_change_detector, counter, Iterations, Iterations_values, Table, Status_G1, Status_G2_Added, Status_G2_Subtracted, Status_G3, Continue_user, Continue_user_validation] = initialize_arrays();

%%Create Functions (to shorten code) and to be called out later
%% 0) Initial G1_Added
function [G1, G1_Added, previous_G1_Added, x] = Initial_previous_G1_Added_maker(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, ~, ~)
% Function body: Calculates G1, G1_Added, and previous_G1_Added initially
G1 = (Term_1st + Term_2nd + Term_3rd + Term_5th) / Coefficient_4th;
G1_Added = x + G1;
previous_G1_Added = G1_Added;
end
%% 1.1) G1, G1_Added, previous_G1_Added, sign_change_detector
function [G1, G1_Added, previous_G1_Added, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, ~, ~, previous_G1_Added, ~)
% Function body: Calculates G1, G1_Added, and previous_G1_Added
G1 = (Term_1st + Term_2nd + Term_3rd + Term_5th) / Coefficient_4th;
G1_Added = x + G1;
sign_change_detector = G1_Added * previous_G1_Added;
end
%% 1.2) G2, G2_Added
function [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, ~)
%Function Body: Calculate G2 and G2_Added
G2 = sqrt(Term_1st + Term_2nd + Term_4th + Term_5th) / (-1 * Coefficient_3rd);
G2_Added = x + G2;
G2_Subtracted = x + G2;
end
%% 1.3) G3, G3_Added
function [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, ~)
%Function Body: Calculate G2 and G2_Added
G3 = (nthroot(Term_1st + Term_3rd + Term_4th + Term_5th, 3)) / (-1 * Coefficient_2nd);
G3_Added = x + G3;
end
%% 2) Updates Array and sign_checker
function [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations)
% Funtion body: updates the arrays and previous_G1_Added
x_values = [x_values; x];
G1_values = [G1_values; G1];
G1_Added_values = [G1_Added_values; double(G1_Added)];
G2_values = [G2_values; G2];
G2_Added_values = [G2_Added_values; double(G2_Added)];
G2_Subtracted_values = [G2_Subtracted_values; double(G2_Subtracted)];
G3_values = [G3_values; G3];
G3_Added_values = [G3_Added_values; double(G3_Added)];
previous_G1_Added = G1_Added;
Iterations_values = [Iterations_values; Iterations];
end
%% 3)  Sets x to proper value and resets signage checker
function [iteration_start_x, x, sign_change_detector] = prepare_while_loop(x, Displacement, ~)
% Function body: Prepares the iteration in while loops
iteration_start_x = x - Displacement;
x = iteration_start_x;
sign_change_detector = 1;
end
%% 4)  Updates Iterations and x
function [Iterations, x] = Update_Iterations(Iterations, x, y)
%Function Body: Updates No. of Iterations and x
Iterations = Iterations + 1;
x = x + y;
end
%% 5) Stauts Updater
function [Status_G, Status_G_values, x_value_formatted] = Status_Updater(Table, Conclusion_Column, Status_G, x_values)
%Function Body: Evaluates the value of x-Gn(x) of every value of x
%whether it is a root or not
Status_G_values = cell(size(Table, 1), 1);
for i = 1:size(Table, 1)
    x_value_formatted = sprintf('%.6f', x_values(i));
    if abs(Conclusion_Column(i)) <= 0.0000005
        Status_G = "  " + x_value_formatted + " is the root of the system  ";
    else
        Status_G = x_value_formatted + " is not the root of the system";
    end
    Status_G_values{i} = Status_G;
end
end
%% 6)  Make Table
function [Table, Status_G1_values] = iteration_summary_table(Iterations_values, x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, Table, Status_G1, Status_G2_Added, Status_G2_Subtracted, Status_G3)

% Function body: Summarizes the iteration in a table
Table = table(Iterations_values, x_values);

Table.('G1(x)') = G1_values;
Table.('x+G1(x)') = G1_Added_values;
Status_G1_values = cell(size(Table, 1), 1);
[Status_G1, Status_G1_values, x_value_formatted] = Status_Updater(Table, Table.('x+G1(x)'), Status_G1, x_values);
Table.('Conclusion of G1(x)') = Status_G1_values;

Table.('G2(x)') = G2_values;

Table.('x+G2(x) +') = G2_Added_values;
Status_G2_Added_values = cell(size(Table, 1), 1);
[Status_G2_Added, Status_G2_Added_values, x_value_formatted] = Status_Updater(Table, Table.('x+G2(x) +'), Status_G2_Added, x_values);
Table.('Conclusion of G2(x)+') = Status_G2_Added_values;

Table.('x+G2(x) -') = G2_Subtracted_values;
G2_Subtracted_values = cell(size(Table, 1), 1);
[Status_G2_Subtracted, Status_G2_Subtracted_values, x_value_formatted] = Status_Updater(Table, Table.('x+G2(x) -'), Status_G2_Subtracted, x_values);
Table.('Conclusion of G2(x) -') = G2_Subtracted_values;

Table.('G3(x)') = G3_values;
Table.('x+G3(x)') = G3_Added_values;
Status_G3_values = cell(size(Table, 1), 1);
[Status_G3, Status_G3_values, x_value_formatted] = Status_Updater(Table, Table.('x+G3(x)'), Status_G3, x_values);
Table.('Conclusion of G3(x)') = Status_G3_values;

Table.Properties.VariableNames = {'No. of Iterations', 'x', 'G1(x)', 'x+G1(x)', 'Conclusion of G1(x)', 'G2(x)', 'x+G2(x) +', 'Conclusion of G2(x)+', 'x+G2(x) -', 'Conclusion of G2(x) -', 'G3(x)', 'x+G3(x)', 'Conclusion of G3(x)'};

Table.x = num2str(Table.x, '%.6f');
Table.('G1(x)') = num2str(Table.('G1(x)'), '%.6f');
Table.('x+G1(x)') = num2str(Table.('x+G1(x)'), '%.6f');
Table.('G2(x)') = num2str(Table.('G2(x)'), '%.6f');
Table.('x+G2(x) +') = num2str(Table.('x+G2(x) +'), '%.6f');
Table.('x+G2(x) -') = num2str(Table.('x+G2(x) -'), '%.6f');
Table.('G3(x)') = num2str(Table.('G3(x)'), '%.6f');
Table.('x+G3(x)') = num2str(Table.('x+G3(x)'), '%.6f');
disp(Table);
end
%% 7) Loop Back
function [Continue_user, counter, sign_change_detector, x] = Loop_Back (user_prompt_for_x_value)
Continue_user = "";
counter = 0;
sign_change_detector = 0;
x = double(input(user_prompt_for_x_value));
end
%%  8) To Loop Back?
function [Continue_user, Continue_user_validation] = User_prompt_Loop_back (Continue_user)
if Continue_user == "Y"
    Continue_user = "Y";
    Continue_user_validation = 1;
elseif Continue_user == "N"
    Continue_user = "N";
    Continue_user_validation = 1;
    return
else
    Continue_user = input("Would you like to Continue? Y/N", 's');
    Continue_user_validation = 0;
end
end

%Newton's Iterative Method
while Continue_user == "Y"
    [Continue_user, counter, sign_change_detector, x] = Loop_Back (user_prompt_for_x_value);
    [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
    %% Initial_sign_change_detector
    [G1, G1_Added, previous_G1_Added, x] = Initial_previous_G1_Added_maker(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1, G1_Added);
    %% Whole Number
    while sign_change_detector >= 0
        [Iterations, x] = Update_Iterations(Iterations, x, 0);
        [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
        [G1, G1_Added, ~, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1_Added, G1, previous_G1_Added, G1_Added_values);
        [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, G2);
        [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, G3);
        [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations);
        x = x + 1;
        counter = counter + 1;
        if counter >= 50
            [Table, Status_G1_values] = iteration_summary_table(Iterations_values, x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, Table, Status_G1, Status_G2_Added, Status_G2_Subtracted, Status_G3);
            disp("You reached the maximum amount of Iterations. The inputted x is either far from the root or there is no root following the input x")
            return
        end
    end
    %% Tenths Place 1dd
    [~, x, sign_change_detector] = prepare_while_loop(x, 2);
    while sign_change_detector >= 0
        [Iterations, x] = Update_Iterations(Iterations, x, 0.1);
        [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
        [G1, G1_Added, ~, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1_Added, G1, previous_G1_Added, G1_Added_values);
        [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, G2);
        [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, G3);
        [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations);
    end
    %% Hundreths Place 2dd
    [~, x, sign_change_detector] = prepare_while_loop(x, 0.1);
    while sign_change_detector >= 0
        [Iterations, x] = Update_Iterations(Iterations, x, 0.01);
        [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
        [G1, G1_Added, ~, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1_Added, G1, previous_G1_Added, G1_Added_values);
        [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, G2);
        [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, G3);
        [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations);
    end
    %% Thousandths Place 3dd
    [~, x, sign_change_detector] = prepare_while_loop(x, 0.01);
    while sign_change_detector >= 0
        [Iterations, x] = Update_Iterations(Iterations, x, 0.001);
        [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
        [G1, G1_Added, ~, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1_Added, G1, previous_G1_Added, G1_Added_values);
        [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, G2);
        [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, G3);
        [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations);
    end
    %% Ten-Thousandths Place 4dd
    [~, x, sign_change_detector] = prepare_while_loop(x, 0.001);
    while sign_change_detector >= 0
        [Iterations, x] = Update_Iterations(Iterations, x, 0.0001);
        [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
        [G1, G1_Added, ~, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1_Added, G1, previous_G1_Added, G1_Added_values);
        [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, G2);
        [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, G3);
        [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations);
    end
    %% Hundred-Thousandths Place 5dd
    [~, x, sign_change_detector] = prepare_while_loop(x, 0.0001);
    while sign_change_detector >= 0
        [Iterations, x] = Update_Iterations(Iterations, x, 0.00001);
        [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
        [G1, G1_Added, ~, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1_Added, G1, previous_G1_Added, G1_Added_values);
        [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, G2);
        [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, G3);
        [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations);
    end
    %% Millionths Place 6ddS
    [iteration_start_x, x, sign_change_detector] = prepare_while_loop(x, 0.00001);
    while sign_change_detector >= 0
        [Iterations, x] = Update_Iterations(Iterations, x, 0.000001);
        [Term_1st, Term_2nd, Term_3rd, Term_4th, Term_5th] = CoefTerm(x, Coefficient_1st, Coefficient_2nd, Coefficient_3rd, Coefficient_4th, Coefficient_5th);
        [G1, G1_Added, ~, sign_change_detector] = Calculate_G1(x, Term_1st, Term_2nd, Term_3rd, Coefficient_4th, Term_5th, G1_Added, G1, previous_G1_Added, G1_Added_values);
        [G2, G2_Added, G2_Subtracted] = Calculate_G2_Positive(x, Term_1st, Term_2nd, Coefficient_3rd, Term_4th, Term_5th, G2);
        [G3, G3_Added] = Calculate_G3(x, Term_1st, Coefficient_2nd, Term_3rd, Term_4th, Term_5th, G3);
        [x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, previous_G1_Added, Iterations_values] = update_loop(x_values, x, G1_values, G1, G1_Added_values, G1_Added, G2_values, G2, G2_Added_values, G2_Added, G2_Subtracted_values, G2_Subtracted, G3, G3_values, G3_Added_values, G3_Added, Iterations_values, Iterations);
    end

    %Creating Table
    [Table, Status_G1_values] = iteration_summary_table(Iterations_values, x_values, G1_values, G1_Added_values, G2_values, G2_Added_values, G2_Subtracted_values, G3_values, G3_Added_values, Table, Status_G1, Status_G2_Added, Status_G2_Subtracted, Status_G3);
    disp("Made by: Shawn Michael M. Malinao BSME 2")

    Continue_user = input("Would you like to Continue? Y/N", 's');
    while Continue_user_validation == 0
        [Continue_user, Continue_user_validation] = User_prompt_Loop_back (Continue_user);
    end
end
