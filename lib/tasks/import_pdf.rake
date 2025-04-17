#-----------------------------------------------------------------------------------------
# script to parse the PDF file from Bento Sushi restaurant and load the data to database
# to run the scipt, do command:
# rails import:meals_from_pdf
# schema for this database is Meal
# to check database, open rails console (rails c)
# type in Meal.all
#-----------------------------------------------------------------------------------------

require 'pdf/reader'

namespace :import do
  desc "Extract meal data from Bento Sushi PDF and import into database"
  task meals_from_pdf: :environment do
    file_path = Rails.root.join("lib/assets/Bento_Sushi_2019_Nutr_Info.pdf")

    reader = PDF::Reader.new(File.open(file_path))
    category = nil

    reader.pages.each do |page|
      lines = page.text.split("\n")
      lines.each do |line|
        line.strip!
        next if line.empty?

        if line == line.upcase && !line.match(/\d/) # Detect section headers like "SUSHI"
          category = line
        elsif line.match(/\d{2,3}\s+\d+/) # line contains numbers (nutrition values)
          parts = line.split
          nutrition_fields_count = 12
          
          if parts.size >= nutrition_fields_count + 1
            name = parts[0...-nutrition_fields_count].join(" ")
            values = parts[-nutrition_fields_count..]
            # puts "Name: #{name}"
            # puts "Values: #{values.join(', ')}"
            # puts "---"
            Meal.create!(
              name: name,
              description: "No description",
              price: [6.95, 7.50, 8.99, 9.49, 10.25].sample,
              rating: 0.0,
              serving_size: values[0].to_i,
              calories: values[1].to_i,
              calories_from_fat: values[2].to_i,
              total_fat: values[3].to_f,
              saturated_fat: values[4].to_f,
              trans_fat: values[5].to_f,
              cholesterol: values[6].to_i,
              sodium: values[7].to_i,
              carbohydrates: values[8].to_i,
              fiber: values[9].to_f,
              sugars: values[10].to_f,
              protein: values[11].to_f,
              restaurant_name: "Bento Sushi"
            )
          end
        end
      end
    end

    # assign prices to items
    Meal.where(price: [nil, 0]).find_each do |meal|
      meal.update(price: [6.95, 7.50, 8.25, 8.99, 9.49, 10.25].sample)
    end
    
    puts "Assigned default prices to Bento Sushi meals with missing prices."
    
    puts "Bento Sushi menu imported successfully!"
  end
end
