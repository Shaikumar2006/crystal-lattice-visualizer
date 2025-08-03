function Crystal_lattice_visualizer()
    % Main function to visualize selected crystal system in 3D
    crystal_types = { ...
        'Cubic (Simple)', ...
        'FCC (Face Centered Cubic)', ...
        'BCC (Body Centered Cubic)', ...
        'Tetragonal', ...
        'Orthorhombic', ...
        'Hexagonal', ...
        'Monoclinic', ...
        'Triclinic'};
    
    choice = menu('Select crystal structure to visualize:', crystal_types);

    switch choice
        case 1 % Cubic (Simple)
            a = 1;
            lattice = [a 0 0; 0 a 0; 0 0 a];
            basis = [0 0 0];
            plot_lattice(lattice, basis, 'Simple Cubic');
        case 2 % FCC
            a = 1;
            lattice = [a 0 0; 0 a 0; 0 0 a];
            basis = [0 0 0; 0.5 0.5 0; 0 0.5 0.5; 0.5 0 0.5];
            plot_lattice(lattice, basis, 'Face Centered Cubic (FCC)');
        case 3 % BCC
            a = 1;
            lattice = [a 0 0; 0 a 0; 0 0 a];
            basis = [0 0 0; 0.5 0.5 0.5];
            plot_lattice(lattice, basis, 'Body Centered Cubic (BCC)');
        case 4 % Tetragonal
            a = 1; c = 1.5;
            lattice = [a 0 0; 0 a 0; 0 0 c];
            basis = [0 0 0];
            plot_lattice(lattice, basis, 'Tetragonal');
        case 5 % Orthorhombic
            a = 1; b = 1.5; c = 2;
            lattice = [a 0 0; 0 b 0; 0 0 c];
            basis = [0 0 0];
            plot_lattice(lattice, basis, 'Orthorhombic');
        case 6 % Hexagonal
            a = 1; c = 1.5;
            lattice = [a 0 0; a/2 a*sqrt(3)/2 0; 0 0 c];
            basis = [0 0 0];
            plot_lattice(lattice, basis, 'Hexagonal');
        case 7 % Monoclinic
            a = 1; b = 1.5; c = 2; beta = 110 * pi/180;
            lattice = [a 0 0; 0 b 0; c*cos(beta) 0 c*sin(beta)];
            basis = [0 0 0];
            plot_lattice(lattice, basis, 'Monoclinic');
        case 8 % Triclinic
            a = 1; b = 1.2; c = 1.5; alpha = 70*pi/180; beta = 80*pi/180; gamma = 75*pi/180;
            lattice = [a 0 0; ...
                       b*cos(gamma) b*sin(gamma) 0; ...
                       c*cos(beta) ...
                       c*(cos(alpha)-cos(beta)*cos(gamma))/sin(gamma) ...
                       c*sqrt(1 - cos(beta)^2 - ((cos(alpha)-cos(beta)*cos(gamma))/sin(gamma))^2)];
            basis = [0 0 0];
            plot_lattice(lattice, basis, 'Triclinic');
        otherwise
            disp('Selection canceled.');
    end
end


