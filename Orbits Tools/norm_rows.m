function x=norm_rows(A)
%NORM_ROWS Norm of rows of a matrix.
%
% x=norm_rows(A)
%
% Returns a column vector containing the norm
% of each row for a matrix input.
%
%  Eric Mehiel
%  10/12/2019

if min(size(A))==1
  x=norm(A);
else
  x=sqrt(sum(A.*A,2));
end