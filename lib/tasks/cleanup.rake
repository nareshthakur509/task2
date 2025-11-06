namespace :urls do
    desc "Remove Expired Urls"
    task cleanup: :environment do
        Url.where('expires_at < ?', Time.now).delete_all
    end
end