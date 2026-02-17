# frozen_string_literal: true

class FoodPreferencesController < ApplicationController
  before_action :set_user
  before_action :set_food_preference, only: %i[edit update destroy]

  def index
    @food_preferences = @user.food_preferences.order(created_at: :desc)
  end

  def new
    @food_preference = @user.food_preferences.build
  end

  def create
    @food_preference = @user.food_preferences.build(food_preference_params)
    if @food_preference.save
      redirect_to @user, notice: "Food preference was successfully added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @food_preference.update(food_preference_params)
      redirect_to @user, notice: "Food preference was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @food_preference.destroy
    redirect_to @user, notice: "Food preference was removed."
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  end

  def set_food_preference
    @food_preference = @user.food_preferences.find(params[:id])
  end

  def food_preference_params
    params.require(:food_preference).permit(:category, :value, :notes)
  end
end
