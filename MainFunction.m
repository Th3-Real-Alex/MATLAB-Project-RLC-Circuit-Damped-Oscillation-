function MainFunction

    % Define the desired color
    buttonColor = [0.0824, 0.7019, 0.5529]; % RGB for #15b38d

    % Create the figure for the RLC circuit analyzer
    f = figure('Name', 'RLC Circuit Analyzer', ...
               'NumberTitle', 'off', ...
               'Position', [300, 300, 600, 400], ...
               'Color', buttonColor);  % Set background color of the figure


    % Create the menu
    mbar = uimenu(f, 'Label', 'Menu');
    uimenu(mbar, 'Label', 'Main Window', 'Callback', @openMainMenu);
    uimenu(mbar, 'Label', 'Open Documentation', 'Callback', @openDocumentation);
    uimenu(mbar, 'Label', 'Bibliography', 'Callback', @openBibliography);
    uimenu(mbar, 'Label', 'Close Program', 'Callback', @(~, ~) close(f));

    % Create UI controls for R, L, and C with the same button color
    % Resistance
    uicontrol('Style', 'text', ...
              'Position', [50, 340, 100, 20], ...
              'String', 'Resistance (R):', ...
              'BackgroundColor', buttonColor, 'ForegroundColor', 'white');  % Text color set to white
    Rr = uicontrol('Style', 'edit', ...
                   'Position', [150, 340, 100, 20], ...
                   'String', '10', ...
                   'BackgroundColor', 'white');  % Edit box background in white
    
    % Inductance
    uicontrol('Style', 'text', ...
              'Position', [50, 300, 100, 20], ...
              'String', 'Inductance (L):', ...
              'BackgroundColor', buttonColor, 'ForegroundColor', 'white');  % Text color set to white
    Ll = uicontrol('Style', 'edit', ...
                   'Position', [150, 300, 100, 20], ...
                   'String', '0.01', ...
                   'BackgroundColor', 'white');  % Edit box background in white
    
    % Capacitance
    uicontrol('Style', 'text', ...
              'Position', [50, 260, 100, 20], ...
              'String', 'Capacitance (C):', ...
              'BackgroundColor', buttonColor, 'ForegroundColor', 'white');  % Text color set to white
    Cc = uicontrol('Style', 'edit', ...
                   'Position', [150, 260, 100, 20], ...
                   'String', '0.001', ...
                   'BackgroundColor', 'white');  % Edit box background in white
    
    % Plot Response Button
    uicontrol('Style', 'pushbutton', ...
              'Position', [50, 200, 200, 30], ...
              'String', 'Plot Response', ...
              'BackgroundColor', buttonColor, ...  % Set button color
              'ForegroundColor', 'white', ...     % Text color for button
              'Callback', @(~, ~) FunctieAfisare(Rr, Ll, Cc));

    % Plot area
    axes('Position', [0.2, 0.55, 0.6, 0.4]);
    title('The plot for the RLC');
    xlabel('Time (s)');
    ylabel('Voltage (V)');
    grid on;
end

function openMainMenu(~, ~)
    try
        run('MainMenu.m');
    catch
        msgbox('MainMenu.m not found in the current path.', 'Error', 'error');
    end
end

function openDocumentation(~, ~)
    docFile='Doc.pptx';
    winopen(docFile);
end

function openBibliography(~, ~)
    bibFile = 'Bib.docx';
winopen(bibFile);
end
