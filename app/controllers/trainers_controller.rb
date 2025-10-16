class TrainersController < ApplicationController
  before_action :set_trainer, only: [:show]
  def index
    @trainers = Trainer.all
  end

  def show
    set_trainer
  end

  private

  def set_trainer
    @trainer = Trainer.find(params[:id])
  end
end
