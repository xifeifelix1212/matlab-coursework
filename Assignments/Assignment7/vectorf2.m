function vectorf2(func,t,y1val,y2val, norm)
%vectorf2  vector field for system of 2 first order ODEs
%   vectfield(func,y1val,y2val) plots the vector field for the system of 
%   two first order ODEs given by func, using the grid of y1val and 
%   y2 values given by the vectors y1val and y2val. func is either a 
%   the name of an inline function of two variables, or a string 
%   with the name of an m-file.

n1=length(y1val);
n2=length(y2val);
yp1=zeros(n2,n1);
yp2=zeros(n2,n1);
for i=1:n1
  for j=1:n2
    ypv = feval(func,t,[y1val(i);y2val(j)]);
    yp1(j,i) = ypv(1);
    yp2(j,i) = ypv(2);
  end
end
if nargin <5
    quiver(y1val,y2val,yp1,yp2,'k');
else
    len=sqrt(yp1.^2+yp2.^2);
    quiver(y1val,y2val,yp1./len,yp2./len,'k');
end


axis tight;
