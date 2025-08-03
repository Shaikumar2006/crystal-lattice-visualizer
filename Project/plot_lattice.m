function plot_lattice(V, basis, name)
    n1 = 0:1; n2 = 0:1; n3 = 0:1;
    [nb,~] = size(basis); atom = 1;
    X = []; Y = []; Z = [];
    for i = n1
        for j = n2
            for k = n3
                for b = 1:nb
                    H = i*V(1,:) + j*V(2,:) + k*V(3,:) + basis(b,1)*V(1,:) + basis(b,2)*V(2,:) + basis(b,3)*V(3,:);
                    X(atom) = H(1);
                    Y(atom) = H(2);
                    Z(atom) = H(3);
                    atom = atom+1;
                end
            end
        end
    end
    clf;
    plot3(X, Y, Z, 'o', 'MarkerFaceColor', 'r', 'MarkerSize', 18); hold on;
    xlabel('X'); ylabel('Y'); zlabel('Z'); axis equal;
    title(name);
    grid on;
    hold off;
end