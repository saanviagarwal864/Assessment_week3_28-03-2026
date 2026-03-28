### Myntra Automation using Robot Framework
#1. Launch the browser (Chrome) and navigate to Myntra https://www.myntra.com/
#2. Maximize the browser window for better visibility.
#3. Hover the mouse over the Women section in the top navigation menu.
#4. Click on the Lehenga Choli category.
#5. Once the product listing page is loaded, scroll down to the filter section.
#6. Locate and select the Blue or your fav color filter option.
#7. Store the name/text of a specific product (e.g., Madhuram Floral Embroidered Choli with Skirt).
#8. Print the captured product name in the console.
#9. Close the browser.

*** Settings ***
Documentation  Myntra Automation
Library  SeleniumLibrary
Library    XML

*** Variables ***
${url}  https://www.myntra.com/

*** Test Cases ***
Myntra Automation
     Open Browser  ${url}  chrome
     Maximize Browser Window
     Sleep    3s
     
     Mouse Over    xpath=//a[@data-group="women"]
     Sleep    2s
     
     Click Element    xpath=//a[@data-reactid="204"]
     Sleep    3s

     Page Should Contain Element    xpath=//span[text()="Lehenga Choli"]
     Sleep    3s

     Scroll Element Into View    xpath=//span[text()="Discount Range"]
     Sleep    2s

     Click Element   xpath=(//div[@class="common-checkboxIndicator"])[14]
     Sleep    2s

     ${product_name}=  Get Text  xpath=(//div[@class="product-productMetaInfo"]/descendant::h4[text()="Ready to Wear Lehenga Choli"])[1]
     Log To Console    ${product_name}

     Close Browser


