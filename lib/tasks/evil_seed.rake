namespace :evil_seed do
  desc "Create anonymized partial database dump to tmp/dump.sql"
  task dump: :environment do
    require "evil_seed"
    EvilSeed.configure do |config|
      # config.root("User", "id < ?", 1000) do |root|
      #   root.limit(100)
      #   root.anonymize("email") { |email| Digest::MD5.hexdigest(email) + "@example.com" }
      # end
    end
    EvilSeed.dump("tmp/dump.sql")
    puts "Dump written to tmp/dump.sql"
  end
end
