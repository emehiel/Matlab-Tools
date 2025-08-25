function x=norm_colss(A)
%NORM_COLS Norm of columns of a matrix.
%
% x=norm_cols(A)
%
% Returns a row vector containing the norm
% of each column for a matrix input.
%
%  Eric Mehiel
%  10/12/2019

if min(size(A))==1
  x=norm(A);
else
  x=sqrt(sum(A.*A,1));
end