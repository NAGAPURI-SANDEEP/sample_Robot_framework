*** Settings ***
Documentation    Test suite for TI Desktop Application login using SikuliLibrary & RPA.Desktop.
Library          SikuliLibrary    mode=New
Suite Setup    Start Sikuli Process
Library          RPA.Desktop
Library          Screenshot
Suite Teardown    Stop Remote Server
Library    RPA.Images

*** Variables ***
${APP_PATH}                C:/Program Files/IDEX/TI Dispense Desktop/Bin/DispenseDesktop.exe
${IMAGE_PATH}              ${CURDIR}${/}images
${IMG_EMAIL_FIELD}         email_field.png
${IMG_PASSWORD_FIELD}      password_field.png
${IMG_SIGNIN_BUTTON}       signin_button.png
${Profile}             profile.png
${minimize}            minimize.png
${History}                history.png
${custom}         custom.png
${POPUP}                   popup_1.png
${OK}                      ok.png
${EMAIL}                   ved@webanix.in
${PASSWORD}                26-ti-test
${TIMEOUT}                 20s

*** Test Cases ***
Launch App And Login
    [Documentation]    Open the TI Dispense Desktop application and perform login.
    Launch Application
    Load Image Paths
    Verify Images Loaded
    Perform Login Actions
    Sleep    5s
    Handling the popup
    Click On The Minimize Icon

    # Handle The Popup
    Sleep    20s 


*** Keywords ***
Launch Application
    [Documentation]    Launch the TI Dispense Desktop application.
    RPA.Desktop.Open Application    ${APP_PATH}
    Sleep    5s

Load Image Paths
    [Documentation]    Load Sikuli images for interaction.
    Log    Loading image path: ${IMAGE_PATH}
    Add Image Path    ${IMAGE_PATH}
    Sleep    3s

Verify Images Loaded
    [Documentation]    Verify that Sikuli can find the loaded images.
    Log    Verifying that images are loaded correctly...
    Log    Email field image: ${IMG_EMAIL_FIELD}
    Log    Password field image: ${IMG_PASSWORD_FIELD}
    Log    Signin button image: ${IMG_SIGNIN_BUTTON}
    Log    Minimize icon image: ${minimize}
    Log    Custom icon image: ${custom}
    Log    Popup image: ${POPUP}    
    Log    OK button image: ${OK}
    log    Profile icon image: ${Profile}

Perform Login Actions
    [Documentation]    Interact with login fields using SikuliLibrary.
    Sleep    5s
    Type Text     ${EMAIL}
    Press Keys                  tab
    Type Text     ${PASSWORD}
    Press Keys                  enter
    Sleep    20s

Handling the popup
    Log    Handling the popup if it appears...
    Sleep    20s
    SikuliLibrary.Click    image=${POPUP}
    Sleep    5s
    SikuliLibrary.Click   ${OK}
    Sleep    5s

# Click On The Custom Image
#     [Documentation]    Click on the custom icon after login.
#     SikuliLibrary.Click    ${custom}
#     Sleep    20s

Click On The Minimize Icon
    [Documentation]    Click on the minimize icon after login.
    SikuliLibrary.Click    ${minimize}
    Sleep    20s

# Click on the profile icon
#     [Documentation]    Click on the profile icon.
#     SikuliLibrary.Click    ${Profile}
#     Sleep    20s












