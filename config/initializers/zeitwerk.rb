Rails.autoloaders.each do |autoloader|
  autoloader.inflector.inflect(
    "cfr_suggestion" => "CFRSuggestion",
    "fr_mailer" => "FRMailer",
    "rss_url_builder" => "RSSUrlBuilder"
  )
end

# fully commented out; defines no constant
Rails.autoloaders.main.ignore(Rails.root.join("app/controllers/errors_controller.rb"))
