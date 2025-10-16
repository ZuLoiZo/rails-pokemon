class Pokeball < ApplicationRecord
  belongs_to :pokemon
  belongs_to :trainer
  validates :location, presence: true
  validates :caught_on, presence: true
  validates :pokemon_id, uniqueness: { scope: :trainer_id, message: "This trainer already has this Pokemon!" }
end
