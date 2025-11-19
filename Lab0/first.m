% First Lab 
% 23BIT064, Darshan P, Information Security Lab 1
% clc, clearvars, close all, input, single, length, char, mod, display,
% transpose, reshape, fprintf, find, floor, writing function in matlab

% 1) clc = Clear all text from the Command Window before running a command.

% 2) clearvars = clearvars removes all variables from the currently active workspace.
        % a = 1;
        % b = 2;
        % c = 3;
        % clearvars a c
        % whos
        % disp(c)

% 3) close all = The command close all in MATLAB is used to close all open figure windows. 
    % This command is particularly useful for clearing the workspace of visual outputs before generating 
    % new plots.
     %close all

% 4) input = x = input(prompt) displays the text in prompt and waits for the 
        % user to input a value and press the Return key. The user can enter expressions, 
        % like pi/4 or rand(3), and can use variables in the workspace.
         
            % prompt = "What is the original value? ";
            % x = input(prompt)
            % y = x*10

% 5) single = Gives detail of values, Single-precision variables in MATLAB® are stored as 4-byte (32-bit) 
      % floating-point values of data type (class) single

        % z = single(10)    
        % whos z 
 
% 6) length = Shows the length of size

        % v = 10:30
        % L = length(v)

        % Ascii
       
         % c = 'A';
         % single(c)
         % 
         % char(69)

  
  % String and Character and ASCII value
          %s1 = "Darshan"
          %single(s1)
        
          %s2 = 'Prajapati'
          %whos s2
          %single(s2)

% 6) char = as described above s2 is charater '' in such brackets and ""
% this is string

% 7) m = mod(x,y) returns the modulus after division of x by y, where x is the dividend and y is the divisor. This function is often called the modulo operation, which can be expressed as m = x - floor(x./y).*y.
    
     % new = mod(10,3)


% Question) Take input as character and shows ASCII value, use DOUBLE
        % prompt = 'Enter characters: ';
        % x = input(prompt, 's');      % 's' tells MATLAB to treat input as string (char array)
        % ascii_values = double(x);    % Convert characters to ASCII codes
        % disp(ascii_values);          % Display the ASCII values
        % whos x                       % Show details of x

% 8) display =  display(X) is called for the object X when the semicolon is not used
    % to terminate a statement.       

% 9) transpose is an alternate way to execute A.' and enables operator overloading for classes.

        % A = magic(4)
        % B = A.'

% 10) reshape = B = reshape(A,sz1,...,szN) reshapes A into a sz1-by-...-by-szN array where sz1,...,szN 
        % indicates the size of each dimension. You can specify a single dimension size of [] to have the 
        % dimension size automatically calculated, such that the number of elements in B matches the number 
        % of elements in A. For example, if A is a 10-by-10 matrix, then reshape(A,2,2,[]) reshapes the 100 
        % elements of A into a 2-by-2-by-25 array.        

            % A = 1:10;
            % B = reshape(A,[5,2])

% 11) fprintf = Print multiple numeric values and literal text to the screen.

        % a = [1.02 3.04 5.06];
        % fprintf('%d\n',round(a));

% 12) find = k = find(X) returns a vector containing the linear indices of each nonzero element in array X.

    % If X is a vector, then find returns a vector with the same orientation as X.
    % If X is a multidimensional array, then find returns a column vector of the linear indices of the result.        

        % X = [1 0 2; 0 1 1; 0 0 4]
        % k = find(X)

% 13) floor = rounds each element of X to the nearest integer less than or equal to that element.
        
        % X = [-1.9  -0.2  3.4;  5.6  7.0  2.4+3.6i];
        % Y = floor(X)

% 14) Writing function in matlab explore by own        