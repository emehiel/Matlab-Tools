function q = C2quat(C, method)

%% Basic Method from de Ruiter
%

if nargin < 2
    method = "Simple";
end

if method == "Simple"
    q = zeros(4,1);
    
    tr = trace(C);
    sqtrp1 = sqrt( tr + 1.0 );
    
    q(4, 1) = 0.5*sqtrp1; 
    q(1, 1) = (C(2, 3) - C(3, 2))/(2.0*sqtrp1);
    q(2, 1) = (C(3, 1) - C(1, 3))/(2.0*sqtrp1); 
    q(3, 1) = (C(1, 2) - C(2, 1))/(2.0*sqtrp1); 
elseif method == "Advanced"
%% Advanced Method from the Aerospace Toolbox - Stanley Method
    
     i = 1;
    dsq = zeros(1,4);
    q = zeros(4,1);
        dsq(i,4) =  0; 
        
        tr = trace(dcm(:,:,i));
    
        if (tr > 0)
            sqtrp1 = sqrt( tr + 1.0 );
            
            dsq(i,1) = 0.5*sqtrp1; 
            dsq(i,2) = (dcm(2, 3, i) - dcm(3, 2, i))/(2.0*sqtrp1);
            dsq(i,3) = (dcm(3, 1, i) - dcm(1, 3, i))/(2.0*sqtrp1); 
            dsq(i,4) = (dcm(1, 2, i) - dcm(2, 1, i))/(2.0*sqtrp1); 
        else
            d = diag(dcm(:,:,i));
            if ((d(2) > d(1)) && (d(2) > d(3)))
                % max value at dcm(2,2,i)
                sqdip1 = sqrt(d(2) - d(1) - d(3) + 1.0 );
                
                dsq(i,3) = 0.5*sqdip1; 
                
                if ( sqdip1 ~= 0 )
                    sqdip1 = 0.5/sqdip1;
                end
                
                dsq(i,1) = (dcm(3, 1, i) - dcm(1, 3, i))*sqdip1; 
                dsq(i,2) = (dcm(1, 2, i) + dcm(2, 1, i))*sqdip1; 
                dsq(i,4) = (dcm(2, 3, i) + dcm(3, 2, i))*sqdip1; 
            elseif (d(3) > d(1))
                % max value at dcm(3,3,i)
                sqdip1 = sqrt(d(3) - d(1) - d(2) + 1.0 );
                
                dsq(i,4) = 0.5*sqdip1; 
                
                if ( sqdip1 ~= 0 )
                    sqdip1 = 0.5/sqdip1;
                end
                
                dsq(i,1) = (dcm(1, 2, i) - dcm(2, 1, i))*sqdip1;
                dsq(i,2) = (dcm(3, 1, i) + dcm(1, 3, i))*sqdip1; 
                dsq(i,3) = (dcm(2, 3, i) + dcm(3, 2, i))*sqdip1; 
            else
                % max value at dcm(1,1,i)
                sqdip1 = sqrt(d(1) - d(2) - d(3) + 1.0 );
                
                dsq(i,2) = 0.5*sqdip1; 
                
                if ( sqdip1 ~= 0 )
                    sqdip1 = 0.5/sqdip1;
                end
                
                dsq(i,1) = (dcm(2, 3, i) - dcm(3, 2, i))*sqdip1; 
                dsq(i,3) = (dcm(1, 2, i) + dcm(2, 1, i))*sqdip1; 
                dsq(i,4) = (dcm(3, 1, i) + dcm(1, 3, i))*sqdip1; 
            end
        end
    
    
    q(4,1) = dsq(1,1);
    q(1:3,1) = dsq(1, 2:4)';
elseif method == "Slight Advanced"
%% Slightly Advanced from de Ruiter
    
    epsilon = zeros(3,1);
    
    eta = sqrt(trace(C)+1)/2;
    
    if abs(eta) > 0.00001
        epsilon(1) = (C(2,3)-C(3,2))/4/eta;
        epsilon(2) = (C(3,1)-C(1,3))/4/eta;
        epsilon(3) = (C(1,2)-C(2,1))/4/eta;
    else
        eta = 0;
        aeps1 = sqrt( ( C(1,1) + 1) / 2);
        aeps2 = sqrt( ( C(2,2) + 1) / 2);
        aeps3 = sqrt( ( C(3,3) + 1) / 2);
    
        if aeps1 > 0
            epsilon(1) = aeps1;
            epsilon(2) = sign(C(1,2))*aeps2;
            epsilon(3) = sign(C(1,3))*aeps3;
        elseif aeps2 > 0
            epsilon(1) = sign(C(1,2))*aeps1;
            epsilon(2) = aeps2;
            epsilon(3) = sign(C(2,3))*aeps3;
        else
            epsilon(1) = sign(C(1,3))*aeps1;
            epsilon(2) = sign(C(2,3))*aeps2;
            epsilon(3) = aeps3;
        end
    
    end
    q = [epsilon; eta];
elseif method == "More Advanced"
%% Move Advanced Method from...
    
    epsilon = zeros(3,1);
    tr = trace(C);
    
    if (tr > 0)
        S = sqrt(tr+1.0) * 2; % S=4*qw 
        eta = 0.25 * S;
        epsilon(1,1) = (C(2,3) - C(3,2)) / S;
        epsilon(2,1) = (C(3,1) - C(1,3)) / S;
        epsilon(3,1) = (C(1,2) - C(2,1)) / S;
    elseif (C(1,1) > C(2,2)) && (C(1,1) > C(3,3))
        S = sqrt(1.0 + C(1,1) - C(2,2) - C(3,3)) * 2; % S=4*qx
        eta = (C(3,2) - C(2,3)) / S;
        epsilon(1,1) = 0.25 * S;
        epsilon(2,1) = (C(1,2) + C(2,1)) / S;
        epsilon(3,1) = (C(1,3) + C(3,1)) / S;
    elseif (C(2,2) > C(3,3))
        S = sqrt(1.0 + C(2,2)- C(1,1) - C(3,3)) * 2; % S=4*qy
        eta = (C(1,3) - C(3,1)) / S;
        epsilon(1,1) = (C(1,2) + C(2,1)) / S;
        epsilon(2,1) = 0.25 * S;
        epsilon(3,1) = (C(2,3) + C(3,2)) / S;
    else
        S = sqrt(1.0 + C(3,3) - C(1,1) - C(2,2)) * 2; % S=4*qz
        eta = (C(2,1) - C(1,2)) / S;
        epsilon(1,1) = (C(1,3) + C(3,1)) / S;
        epsilon(2,1) = (C(2,3) + C(3,1)) / S;
        epsilon(3,1) = 0.25 * S;
    end
    
    q = [epsilon; eta];

end