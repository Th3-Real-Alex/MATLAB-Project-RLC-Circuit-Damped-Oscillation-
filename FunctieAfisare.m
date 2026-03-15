function FunctieAfisare(Rr, Ll, Cc)
    % facem double ca ne place 
    R = str2double(Rr.String);
    L = str2double(Ll.String);
    C = str2double(Cc.String);

    % Vector timp 
    t = linspace(0, 5, 1000);

    %    
    Rezonanta = 1 / sqrt(L * C); 
    DampRad = R / (2 * sqrt(L / C)); 
    %matematica ma depseste 
    response = exp(-DampRad * Rezonanta * t) .* sin(Rezonanta * sqrt(1 - DampRad^2) * t);

    %Plot
    cla; 
    plot(t, response, 'b-', 'LineWidth', 1.2);
    title('Damped Oscillation');
    xlabel('Time (s)');
    ylabel('Amplitude');
    grid on;
end
