function MainMenu
    fig = uifigure('Name', 'Main Menu', 'WindowState', 'maximized');
    fig.Resize = 'off'; 
    screenSize = get(groot, 'ScreenSize');
    centerX = screenSize(3) / 2;

    buttonColor = [0.0824, 0.7019, 0.5529]; % #15b38d color

    bgPanel = uipanel(fig, ...
        'Position', [0, 0, screenSize(3), screenSize(4)], ...
        'BackgroundColor', [0.1333, 0.9020, 0.7137]); % RGB for green

    Meniu(fig);

    uilabel(bgPanel, ...
        'Text', 'Welcome to the RLC program', ...
        'FontSize', 24, ...
        'FontWeight', 'bold', ...
        'HorizontalAlignment', 'center', ...
        'Position', [centerX - 200, screenSize(4) - 100, 400, 40]);

    offsetFromBottom = 500; 
    buttonWidth = 250;
    buttonHeight = 60;
    buttonSpacing = 20;

    startY = offsetFromBottom + 2 * (buttonHeight + buttonSpacing);
    positions = [
        centerX - buttonWidth / 2, startY, buttonWidth, buttonHeight; % RLC Circuit button
        centerX - buttonWidth / 2, startY - (buttonHeight + buttonSpacing), buttonWidth, buttonHeight; % Documentation button
        centerX - buttonWidth / 2, startY - 2 * (buttonHeight + buttonSpacing), buttonWidth, buttonHeight; % Bibliography button
        centerX - buttonWidth / 2, startY - 3 * (buttonHeight + buttonSpacing), buttonWidth, buttonHeight; % Open Image button
    ];

    uibutton(bgPanel, ...
        'Text', 'RLC Circuit', ...
        'FontSize', 16, ...
        'FontWeight', 'bold', ...
        'Position', positions(1, :), ...
        'BackgroundColor', buttonColor, ... % Set background color
        'ButtonPushedFcn', @(btn, event) openMainFunction());

    uibutton(bgPanel, ...
        'Text', 'Documentation', ...
        'FontSize', 16, ...
        'FontWeight', 'bold', ...
        'Position', positions(2, :), ...
        'BackgroundColor', buttonColor, ... % Set background color
        'ButtonPushedFcn', @(btn, event) openDocumentation());

    uibutton(bgPanel, ...
        'Text', 'Bibliography', ...
        'FontSize', 16, ...
        'FontWeight', 'bold', ...
        'Position', positions(3, :), ...
        'BackgroundColor', buttonColor, ... % Set background color
        'ButtonPushedFcn', @(btn, event) openBibliography());

    uibutton(bgPanel, ...
        'Text', 'Open Image', ...
        'FontSize', 16, ...
        'FontWeight', 'bold', ...
        'Position', positions(4, :), ... % Adjusted position for the new button
        'BackgroundColor', buttonColor, ...
        'ButtonPushedFcn', @(btn, event) openImage());

  
    uibutton(bgPanel, ...
        'Text', 'Close', ...
        'FontSize', 14, ...
        'FontWeight', 'bold', ...
        'Position', [screenSize(3) - 120, 20, 100, 40], ...
        'BackgroundColor', buttonColor, ... % Set background color
        'ButtonPushedFcn', @(btn, event) closeApp());

   
    Music(bgPanel);
end

function Meniu(fig)
    menu = uimenu(fig, 'Text', 'Menu');
    uimenu(menu, ...
        'Text', 'Open Documentation', ...
        'MenuSelectedFcn', @(src, event) openDocumentation());
    uimenu(menu, ...
        'Text', 'Open Bibliography', ...
        'MenuSelectedFcn', @(src, event) openBibliography());
    uimenu(menu, ...
        'Text', 'Close Program', ...
        'MenuSelectedFcn', @(src, event) closeApp());
end

function openMainFunction()
    if exist('MainFunction.m', 'file') == 2
        run('MainFunction.m');  
    
    end
end

function openDocumentation()
    docFile='Doc.pptx';
    winopen(docFile);
end

function openBibliography()
   bibFile = 'Bib.docx';
winopen(bibFile);
end

function closeApp()
    close;
end

function Music(bgPanel)
    musicData.isPlaying = false;
    musicData.volume = 1.0; % Full volume
    musicData.player = [];
    musicData.audioData = [];
    musicData.fs = 44100;
    bgPanel.UserData = musicData;

    startButton = uibutton(bgPanel, ...
        'Text', 'Start Music', ...
        'FontSize', 14, ...
        'FontWeight', 'bold', ...
        'Position', [20, 20, 120, 40], ...
        'BackgroundColor', [0.0824, 0.7019, 0.5529], ...
        'ButtonPushedFcn', @(btn, event) toggleMusicControls(bgPanel, btn));

    slider = uislider(bgPanel, ...
        'Limits', [0, 1], ...
        'Value', 1.0, ...
        'Position', [150, 35, 150, 3], ...
        'Visible', 'off', ...
        'ValueChangedFcn', @(sld, event) adjustVolume(bgPanel, sld));

    stopButton = uibutton(bgPanel, ...
        'Text', 'Stop', ...
        'FontSize', 14, ...
        'Position', [310, 20, 80, 40], ...
        'Visible', 'off', ...
        'BackgroundColor', [0.0824, 0.7019, 0.5529], ...
        'ButtonPushedFcn', @(btn, event) stopMusic(bgPanel));

    bgPanel.UserData.controls = struct('startButton', startButton, ...
                                       'slider', slider, ...
                                       'stopButton', stopButton);
end

function toggleMusicControls(bgPanel, btn)
    controls = bgPanel.UserData.controls;
    if strcmp(controls.slider.Visible, 'off')
        controls.slider.Visible = 'on';
        controls.stopButton.Visible = 'on';
        startMusic(bgPanel);
    else
        controls.slider.Visible = 'off';
        controls.stopButton.Visible = 'off';
        stopMusic(bgPanel);
    end
end

function startMusic(bgPanel)
    [y, fs] = audioread('music.mp3'); % Replace with your music file
    musicData = bgPanel.UserData;
    musicData.audioData = y;
    musicData.fs = fs;
    musicData.player = audioplayer(y * musicData.volume, fs);
    play(musicData.player);
    bgPanel.UserData = musicData;
end

function stopMusic(bgPanel)
    musicData = bgPanel.UserData;
    if ~isempty(musicData.player)
        stop(musicData.player);
    end
end

function adjustVolume(bgPanel, slider)
    musicData = bgPanel.UserData;
    musicData.volume = slider.Value;
    if ~isempty(musicData.player)
        stop(musicData.player);
        y = musicData.audioData * musicData.volume;
        musicData.player = audioplayer(y, musicData.fs);
        play(musicData.player);
    end
    bgPanel.UserData = musicData;
end

function openImage()
    
    fig = figure('Name', 'RLC Circuit Image', ...
                 'NumberTitle', 'off', ...
                 'Position', [500, 300, 600, 400]);  

   
    imgPath = 'rlc.png';  
    imshow(imgPath);  
end
