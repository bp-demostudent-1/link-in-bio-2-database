desc "Fill the database tables with some sample data"
task({ :sample_data => :environment }) do
  puts "Creating sample data..."

  if Rails.env.development?
    puts "Deleting the previous data..."
    Item.destroy_all
  end

  puts "Creating first item..."
  item_1 = Item.new
  item_1.link_url = "https://en.wikipedia.org/wiki/Frog"
  item_1.link_description = "Wikipedia Frog Article"
  item_1.thumbnail_url = "https://upload.wikimedia.org/wikipedia/commons/4/4f/Bombina_bombina_1_%28Marek_Szczepanek%29_tight_crop.jpg"
  item_1.save

  puts "Creating second item..."
  item_2 = Item.new
    item_2.link_url = "https://rubyonrails.org/"
    item_2.link_description = "Rails Homepage"
    item_2.thumbnail_url = "https://upload.wikimedia.org/wikipedia/commons/6/62/Ruby_On_Rails_Logo.svg"
    item_2.save
  
  puts "Done!"
end
