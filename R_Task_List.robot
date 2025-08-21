*** Settings ***
Documentation    Test suite for TI Desktop Application login using SikuliLibrary & RPA.Desktop.
Library          SikuliLibrary    mode=New
Suite Setup      Start Sikuli Process
Library          RPA.Desktop
Library          Screenshot
Suite Teardown   Stop Remote Server
Library          RPA.Images


*** Variables ***
${APP_PATH}                C:/Program Files/IDEX/TI Dispense Desktop/Bin/DispenseDesktop.exe
${IMAGE_PATH}              ${CURDIR}${/}images
${RECIPE_PNG}              recipe.png
${EMAIL}                   ved@webanix.in
${PASSWORD}                26-ti-test
${POPUP}                   popup.png
${OK}                      ok.png
${COLOR_CODE}              S_1000_N.png
${COLLECTION}              S_NCS.png
${PRODUCT}                 Arch-U-tect_SuperTough_Matte.png    
${SWITCH_COLOR}            switch_color_name.png  
${DIFF_COLOR}              S_0502_B50G.png
${DIFF_1_PRODUCT}          switch_product.png
${DIFF_2_PRODUCT}          DuraFarb_Eggshell_Finish_Inside_Wall_Paint.png
${Profile}                 profile.png
${CAN_SIZE}                can_size.png
${DISPENSE_CAN}            dispense.png
${Close_dispense}          close.png
${FILE_NAME}          test12345


*** Test Cases ***
Switch Color Product Flow
    Launch Application
    Load Image Paths
    Verify Images Loaded
    Perform Login Actions
    Sleep    5s
    Handling the popup
    click on the search bar and enter the color code
    Select the recipe
    select the can size
    click on the dispense button
    save the file
    Click on the close dispense button



*** Keywords ***
Launch Application
    [Documentation]    Launch the TI Dispense Desktop application and perform login.
    RPA.Desktop.Open Application    ${APP_PATH}
    Sleep    3s
    Load Image Paths
    Verify Images Loaded
    


Load Image Paths
    [Documentation]    Load Sikuli images for interaction.
    Log    Loading image path: ${IMAGE_PATH}
    Add Image Path    ${IMAGE_PATH}
    Sleep    1s

Verify Images Loaded
    [Documentation]    Verify that Sikuli can find the loaded images.
    Log    Verifying that images are loaded correctly...
    Log    Email field image: ${EMAIL}
    Log    Password field image: ${PASSWORD}
    Log    recipe image: ${RECIPE_PNG}
    Log    Color code image: ${color_code}
    Log    Collection image: ${Collection}
    Log    Product image: ${Product}
    Log    Switch color button image: ${SWITCH_COLOR}
    Log    Diff color image: ${DIFF_COLOR}
    Log    Diff product image: ${DIFF_1_PRODUCT}
    Log    Diff product image 2: ${DIFF_2_PRODUCT}
    Log    Profile icon image: ${Profile}
    Log    Can size image: ${CAN_SIZE}
    Log    Dispense can image: ${DISPENSE_CAN}
    Log    Close dispense image: ${Close_dispense}


Perform Login Actions
    [Documentation]    Interact with login fields using SikuliLibrary.
    Sleep    5s
    Type Text     ${EMAIL}
    Press Keys                  tab
    Type Text     ${PASSWORD}
    Press Keys                  enter
    Sleep    5s


Handling the popup
    Log    Handling the popup if it appears...
    Sleep    20s
    SikuliLibrary.Click    image=${POPUP}
    Sleep    5s
    SikuliLibrary.Click   ${OK}
    Sleep    5s


click on the search bar and enter the color code
    Add Image Path    ${IMAGE_PATH}
    Sleep    2s
    SikuliLibrary.Click             ${RECIPE_PNG}   
    Sleep     2s
    Type Text        1000
    Sleep    2s

    Press Keys         enter

Select the recipe
    Sleep    2s
    SikuliLibrary.Click    ${COLOR_CODE}
    Sleep   2s    
    SikuliLibrary.Click    ${COLLECTION}
    Sleep    2s    
    SikuliLibrary.Click    ${PRODUCT}
    Sleep   2s

select the can size
    SikuliLibrary.Click    image=${CAN_SIZE}
    Sleep   2s


click on the dispense button
    [Documentation]    Click on the dispense can button.
    SikuliLibrary.Click    ${DISPENSE_CAN}
    Sleep   5s

save the file
    [Documentation]    Save the file after dispensing.
    Type Text    ${FILE_NAME} 
    Press Keys                  tab
    Sleep    1s
    Press Keys    enter
    Press Keys                  tab
        Press Keys    enter



click on the close dispense button
    [Documentation]    Click on the close dispense button.
    SikuliLibrary.Click    ${Close_dispense}
    Sleep   5s
















    







