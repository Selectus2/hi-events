# frozen_string_literal: true

module ShortId
  ALPHABET = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

  def self.generate(size: 12)
    SecureRandom.random_bytes(size)
               .bytes
               .map { |b| ALPHABET[b % ALPHABET.length] }
               .join
  end

  def self.order_short_id
    "O-#{generate(size: 8).upcase}"
  end

  def self.public_id
    SecureRandom.uuid
  end
end
