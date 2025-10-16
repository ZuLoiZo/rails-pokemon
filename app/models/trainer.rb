class Trainer < ApplicationRecord
  has_one_attached :photo
  validates :name, presence: true
  validates :age, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :name, uniqueness: { case_sensitive: false }
  has_many :pokeballs
  has_many :pokemons, through: :pokeballs
end
