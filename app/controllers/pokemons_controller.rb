class PokemonsController < ApplicationController
  before_action :set_pokemon, only: [:show]
  def index
    @pokemons = Pokemon.all
  end

  def show
  end

  private

  def pokemon_params
    params.require(:pokemon).permit(:name, :element_type, :photo)
  end

  def set_pokemon
    @pokemon = Pokemon.find(params[:id])
  end
end
