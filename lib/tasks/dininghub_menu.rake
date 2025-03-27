#-------------------------------------------------------------------------------------------
# script to fetch data from API from Dining Hub restaurant and load the data to database  
# to run the script, do command:                                                          
# rails menu:fetch_today                                                                  
# to check database, open rails console (command: rails c)                                
# type in MenuProducts.all                                                                
# schema for this database includes: Menu, MenuPeriod, MenuProducts                       
#------------------------------------------------------------------------------------------

namespace :menu do # group related tasks under the menu namespace
    desc "Fetch today's menu from CampusDish API and save to database" # description of the task
    task fetch_today: :environment do # define task fetch_today, ensuring it runs wihtin the Rails environment(so models can be used)
      require 'httparty'
      require 'json'
  
      today = Date.today.strftime("%YYYY/%mm/%dd") # get today's date
      url = "https://usf.campusdish.com/api/menu/GetMenus?locationId=10727&storeIds=&mode=Daily&date=#{today}&time=&fulfillmentMethod="
  
      response = HTTParty.get(url) # make an HTTP request to CampusDish API
  
      if response.code == 200 # check if response is successful
        data = JSON.parse(response.body) # converts the API response into a Ruby hash

        if data["Menu"].nil?
            puts " No menu data received from API."
            next
        end

        menu_data = data["Menu"] # extract the menu details
        
        #store menu information
        menu = Menu.find_or_initialize_by(menu_id: menu_data["MenuId"]) # check if a menu already exists; if not, it creates a new one.
        menu.name = menu_data["Name"] # Stores the menu name.
        menu.start_date = Time.at(menu_data["StartDate"][6..-3].to_i / 1000) # Convert the JSON timestamp (/Date(1742428800000)/) into a Ruby datetime.
        menu.end_date = Time.at(menu_data["EndDate"][6..-3].to_i / 1000)
        menu.location_id = menu_data["LocationId"]

        unless menu.save
            puts "ERROR: Menu record did not save! Errors: #{menu.errors.full_messages}"
            next # Skip the rest of the task if the menu is invalid
          end
          puts " Menu saved successfully!"
 

        if menu_data["MenuPeriods"].nil?
            puts " Warning: No MenuPeriods found."
            next
        end

        # store menu periods (All day, Lunch, Dinner)
        menu_data["MenuPeriods"]&.each do |period| # Iterates through menu periods
          menu_period = menu.menu_periods.find_or_initialize_by(period_id: period["PeriodId"].to_s) # Ensures we only store today's periods.
          menu_period.name = period["Name"]
          menu_period.start_time = period["UtcMealPeriodStartTime"] #  Saves the meal period timing.
          menu_period.end_time = period["UtcMealPeriodEndTime"]
          menu_period.is_active = period["IsActive"]
          menu_period.menu_id = menu.id # Ensure menu_id is set

          if menu_period.save
            puts " MenuPeriod saved: #{menu_period.name} (PeriodId: #{menu_period.period_id}"
          else
            puts " ERROR: MenuPeriod could not be saved!"
            puts "  Errors: #{menu_period.errors.full_messages.join(", ")}"
          end

        end

        # store menu Items (Food products)
        menu_data["MenuProducts"]&.each do |product| # Iterates through menu products

            # puts " Fetching PeriodId values from API..."
            # puts "Product: #{product["Product"]["MarketingName"]}, PeriodId: #{product["PeriodId"]}"

            # Find the correct menu period based on PeriodId
            # menu_period = MenuProduct.find_by(menu_period_id: product["PeriodId"])

            # if menu_period.nil?
            #     puts " WARNING: Skipping product '#{product["Product"]["MarketingName"]}' because menu_period is missing!"
            #     puts "  - PeriodId: #{product["PeriodId"]}"
            #     puts "  - Available menu_periods in DB: #{menu.menu_periods.pluck(:period_id, :name)}"
            #     next
            # else
            #     puts " Found MenuPeriod: ID=#{menu_period.id}, PeriodId=#{menu_period.period_id}, Name=#{menu_period.name}"
            # end

            #  Ensure Product Exists Before Using It
            product_record = MenuProduct.find_or_initialize_by(product_id: product["Product"]["ProductId"])
            menu_period = MenuPeriod.find_by(period_id: product["PeriodId"].to_s)
            # Debug missing fields
            # if product["Product"]["ProductId"].nil? || product["Product"]["MarketingName"].nil?
            #     puts " ERROR: Missing required product data!"
            #     puts "  - ProductId: #{product["Product"]["ProductId"]}"
            #     puts "  - MarketingName: #{product["Product"]["MarketingName"]}"
            #     next
            # end

            product_record.marketing_name = product["Product"]["MarketingName"]
            product_record.description = product["Product"]["ShortDescription"].presence || product["Product"]["Description"].presence || "No description available"
            product_record.image_url = product["Product"]["ImageUrl"]
            product_record.price = product["Product"]["CurrentPrice"]
            product_record.menu_id = menu.id
            product_record.menu_period_id = menu_period.period_id
            product_record.restaurant_name = "Dining Hub"
            # puts " Assigning menu_period_id: #{menu_period.id} to #{product["Product"]["MarketingName"]}"

            puts "Processing product: #{product["Product"]["MarketingName"] || "Unnamed Product"}"
            if product_record.save
                puts " Product saved: #{product_record.marketing_name} "
            else
                puts " ERROR: Product record did not save! Skipping menu item."
                puts " Errors: #{product_record.errors.full_messages.join(", ")}"
                next
            end 

            if !product_record.persisted?
                puts " ERROR: MenuProduct #{menu_product.marketing_name} did not save! Skipping menu item."
                next
            end

        
            
            # Store nutritional facts
            if product["Product"]["NutritionalTree"].present? # Checks if NutritionalTree exists before looping
                product["Product"]["NutritionalTree"].each do |nutrient|
                  next if nutrient["Name"].nil? || nutrient["Value"].nil? # Skip invalid data to prevent errors
              
                  nutrition_fact = product_record.nutrition_facts.find_or_initialize_by(name: nutrient["Name"])
                  nutrition_fact.value = nutrient["Value"].to_s # Ensure value is a string
                  nutrition_fact.unit = nutrient["Unit"] || "" # Handle cases where Unit is missing
                  nutrition_fact.save
                  
                end
            end
              
            # Store allergens 
            # if product["Product"]["Allergens"].present?
            #     product["Product"]["Allergens"].each do |allergen|
            #       menu_item.allergens.find_or_initialize_by(name: allergen["Name"])
            #     end
            # end
        end
  
        puts " Today's menu imported successfully!"
      else
        puts " Failed to fetch data. Status Code: #{response.code}"
      end
    end
  end
  