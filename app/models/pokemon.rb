class Pokemon < ApplicationRecord
  has_one_attached :photo
  validates :name, presence: true
  validates :element_type, presence: true
  validates :name, uniqueness: { case_sensitive: false }
  has_many :pokeballs
  has_many :trainers, through: :pokeballs
end
