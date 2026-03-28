### Vogue.in automation using python selenium

# 1. Navigate to https://www.vogue.in/
# 2. Click on Shopping category
# 3. Scroll to Olive Crest (Wings) product and click on it
# 4. New tab opens switch to the new window
# 5. Fetch me the {name:price}

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.common.action_chains import ActionChains
from time import sleep

driver = webdriver.Chrome()
driver.get("https://www.vogue.in/")
driver.maximize_window()
sleep(3)

shopping=driver.find_element(By.XPATH,'//a[text()="Shopping"]')
shopping.click()
sleep(3)


actions = ActionChains(driver)
element1=driver.find_element(By.XPATH,'//p[@id="upc_69845cc157840edfb23334e7"]')
actions.scroll_to_element(element1)
sleep(3)

product_image=driver.find_element(By.XPATH,'//img[@src="https://assets.vogue.in/photos/69845cdec76ad31b30f024dd/3:4/w_748%2Cc_limit/Screenshot%25202026-02-05%2520at%25202.33.18%25E2%2580%25AFPM.png"]')
product_image.click()
sleep(5)

driver.switch_to.window(driver.window_handles[-1])

product_name=driver.find_element(By.XPATH,'//h1[@class="product-title title mb-0 h2"]')
product_price=driver.find_element(By.XPATH,'//span[@class="money buckscc-money"]')
print(f'{product_name.text} : {product_price.text}')
sleep(3)

driver.quit()


