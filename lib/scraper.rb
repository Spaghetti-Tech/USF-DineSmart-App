# lib/scraper.rb

# require 'httparty'
# require 'nokogiri'
# require 'selenimum-webdriver'

# class Scraper
#     def self.scrape_usf_menu
#         # set up Selenium
#         options = Selenium::WebDriver::Chrome::Options.new
#         options.add_argument('--headless') # run in headless mode
#         options.add_argument('--disable-gpu') 
#         options.add_argument('--no-sandbox')

#         driver = Selenium::WebDriver.for :chrome, options: options
#         driver.navigate.to 'https://usf.campusdish.com/LocationsAndMenus/Tampa/TheHub'

#         sleep 5 # give the page time to load javascript content

#         # extract data
#         meals = [] # array of data

#         menu_items = driver.find_element(css: '.menu-item') # update with the correct CSS selector

#         menu_items.each do |item|
#             name = item.find_element(css: '.menu-item-title').text rescue nil
#             description = item.find_element(css: '.menu-item-description').text rescue nil
#             price = item.find_element(css: '.menu-item-price').text.gsub(/[^\d.]/, '').to_f rescue nil
#             calories = item.find_element(css: '.menu-item-calories').text rescue nil
#             ingredients = item.find_element(css: '.menu-item-ingredients').text rescue nil

#             # save data to database
#             Meal.create!(
#                 name: name,
#                 description: description,
#                 price: price,
#                 calories: calories,
#                 ingredients: nil,
#                 restaurant_name: "The Hub",
#                 rating: nil
#             )

#             meals << {name: name, description: description, price: price, calories:calories, ingredients: ingredients}
#         end 
        
#         # close the browser
#         driver.quit

#         puts "scraping completed! saved #{meals.size} meals to the database."
#     end
# end 


require 'httparty'
require 'json'

class Scraper
    def self.scrape_usf_menu
        
        # API endpoint (replace with actual parameters if needed)
        url = "https://usf.campusdish.com/api/menu/GetMenus?locationId=10727&storeIds=&mode=Daily&date=03/19/2025&time=&periodId=3092&fulfillmentMethod="

        # Make the GET request
        response = HTTParty.get(url)

        # Check if the request was successful
        if response.code == 200
            menu_data = JSON.parse(response.body)

            # Print the JSON response (for debugging)
            puts JSON.pretty_generate(menu_data)

            # Extract relevant menu items (adjust based on actual JSON structure)
            menu_items = menu_data["Menu"]["MenuProducts"]&.map do |item|
                {
                    name: item["MarketingName"],
                    description: item["ShortDescription"],
                    # price: item["price"], # Modify this if price info is structured differently
                    calories: item["Calories"],
                    ingredients: item["IngredientStatement"],
                    restaurant_name: "The Hub Dining Hall"

                }
            end
            # Print formatted menu items
            puts menu_items
        else
            puts "Failed to fetch menu data. Status Code: #{response.code}"
        end
    end
end