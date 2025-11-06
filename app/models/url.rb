class Url < ApplicationRecord
    validates :original_url, presence: true, format: {with: URI::regexp}
    validates :short_code, presence: true, uniqueness: true

    before_create :set_defaults

    private

    def set_defaults
        self.short_code ||= SecureRandom.alphanumeric(6)
        self.click_count ||= 0
    end
end
