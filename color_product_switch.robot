*** Settings ***
Documentation       login and switching the color and prodyucut using SikuliLibrary & RPA.Desktop.
Library              SikuliLibrary    mode=New
Suite Setup          Start Sikuli Process
Library              RPA.Desktop
Library              Screenshot
Suite Teardown       Stop Remote Server
Library              RPA.Images
Library              RPA.SAP




*** Variables ***
${APP_PATH}                    C:/Program Files/IDEX/TI Dispense Desktop/Bin/DispenseDesktop.exe
${IMAGE_PATH}                  ${CURDIR}${/}images
${RECIPE_PNG}                  recipe.png
${EMAIL}                       ved@webanix.in
${PASSWORD}                    26-ti-test
${POPUP}                      popup.png
${OK}                          ok.png
${COLOR_CODE}                  S_1000_N.png
${COLLECTION}                  S_NCS.png
${PRODUCT}                     Arch-U-tect_SuperTough_Matte.png    
${SWITCH_COLOR}                switch_color_name.png  
${DIFF_COLOR}                  S_0502_B50G.png
${SWITCH_PRODUCT}              switch_product.png
${DIFF_2_PRODUCT}              DuraFarb_Eggshell_Finish_Inside_Wall_Paint.png
${Profile}                     Profile.png
${LOGOUT}                      logout.png
${YES}                         yes.png
${TI_INTELLIGENCE_CLOSE}       ti_intelligence_close.png
${CUSTOM_FORMULA}              custom_formula.png
${BLUE_COLOR}                  Blue_lable.png
${RED_COLOR}                   Red_lable.png
${SELECT_CUSTOMER}             Select_Customer.png
${SELECT_COLOR}                Select_Color.png
${DROP_DOWN_PRODUCT}           dropdown_product.png
${PRODUCT_BASE}                Product_base.png
${CAN_SIZE}                            Can_size.png
${CUSTOM_FORMULA_SAVE_BUTTON}          custom_formula_save_button.png
${CUSTOM_FORMULA_sAVE_YES_BUTTON}      custom_formula_save_yes.png
${ALREADY_EXISTS}                      already_exists.png
${FORMULA_SAVED_OK}                    formula_saved_ok.png
${STANDARD_ARROW_BUTTON}               standard_arrow_button.png 
${OWN_PRODUCT_COLOR_CODE}              own_color_code_1005.png 
${OWN_PRODUCT_COLLECTION}              smallWalletz_Indoor_Furniture_High_Gloss.png
${SELECT_NEW_OWN_PRODUCT}              Arch_U_Tect_Moisture_Master_High_Gloss.png 



*** Test Cases ***
Switch Color Product Flow
    Start TIDD Application
    Load Image Paths
    Verify Images Loaded
    Perform Login Actions
    Sleep    15s
    Handling the popup
    click on the search bar and enter the color code

    Select the recipe

    click on switch color name button

    create own formula with different products/names

    select one own formula

    Click on the switch product button for own product

    Select a own different Product



*** Keywords ***
Start TIDD Application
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
    Log    Diff product image: ${SWITCH_PRODUCT}
    Log    Diff product image 2: ${DIFF_2_PRODUCT}
    Log    Profile icon image: ${Profile}
    Log    Logout image: ${LOGOUT}
    Log    Yes image: ${YES}
    
Perform Login Actions
    [Documentation]    Interact with login fields using SikuliLibrary.
    Sleep    10s
    Type Text     ${EMAIL}
    Press Keys                  tab
    Type Text     ${PASSWORD}
    Press Keys                  enter
    Sleep    3s

Handling the popup
    Log    Handling the popup if it appears...
    Sleep    20s
    SikuliLibrary.Click    image=${POPUP}
    Sleep    3s
    SikuliLibrary.Click   ${OK}
    Sleep    3s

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

click on switch color name button
    [Documentation]    Click on the switch color and product buttons.
    SikuliLibrary.Click    ${SWITCH_COLOR}
    Sleep   3s

select a different color name    
    SikuliLibrary.Click    ${DIFF_COLOR}
    Sleep   3s

Click on the switch product button
    SikuliLibrary.Click    ${SWITCH_PRODUCT}
    Sleep   3s


create own formula with different products/names
    [Documentation]    Create a custom formula with different products/names.
    SikuliLibrary.Click    ${CUSTOM_FORMULA}
    Sleep   3s

    SikuliLibrary.Click    ${BLUE_COLOR}
    Sleep   3s    
    Type Text    1.234

    SikuliLibrary.Click    ${RED_COLOR}
    Sleep   3s
    Type Text    2.345

    SikuliLibrary.Click    ${SELECT_CUSTOMER}
    Sleep   3s
    Type Text    TEST
    Sleep   2s    
    Press Keys    enter

    SikuliLibrary.Click    ${SELECT_COLOR}
    Sleep   3s    
    Type Text    2012
    Sleep   2s
    Press Keys    enter

    SikuliLibrary.Click    ${DROP_DOWN_PRODUCT}
    Sleep   3s
    Type Text    Arch-U-Tect Moisture Master High Gloss
    Sleep   3s
    Press Keys    enter

    SikuliLibrary.Click    ${PRODUCT_BASE}
    Sleep   2s
    Type Text    b 
    Sleep   2s

    SikuliLibrary.Click    ${CAN_SIZE}
    Sleep   2s
    Press Keys    enter
    Sleep   2s

    SikuliLibrary.Click    ${CUSTOM_FORMULA_SAVE_BUTTON}
    Sleep   2s

    SikuliLibrary.Click    ${ALREADY_EXISTS}
    Sleep   2s

    SikuliLibrary.Click    image=${CUSTOM_FORMULA_sAVE_YES_BUTTON}
    Sleep   2s

    SikuliLibrary.Click    ${FORMULA_SAVED_OK}
    Sleep   5s

select one own formula
    [Documentation]    Select one of the own formulas created.
    SikuliLibrary.Click    ${STANDARD_ARROW_BUTTON}
    Sleep   3s
    Type Text    own
    Sleep   2s
    Press Keys    enter
    Add Image Path    ${IMAGE_PATH}
    Sleep    2s

    SikuliLibrary.Click             ${OWN_PRODUCT_COLOR_CODE}   
    Sleep     2s
    Type Text        1005
    Sleep    2s
    Press Keys         enter

    SikuliLibrary.Click   ${OWN_PRODUCT_COLLECTION}
Click on the switch product button for own product
    SikuliLibrary.Click   ${SWITCH_PRODUCT}

Select a own different Product
    SikuliLibrary.Click   ${SELECT_NEW_OWN_PRODUCT}
    Sleep    5s

Click on the profile icon
    [Documentation]    Click on the profile icon.
    SikuliLibrary.Click    ${Profile}
    Sleep    20s

    SikuliLibrary.Click    ${LOGOUT}
    Sleep    5

    SikuliLibrary.Click    ${YES}
    Sleep    5s

    SikuliLibrary.Click    ${TI_INTELLIGENCE_CLOSE}
    Sleep    5s


    





