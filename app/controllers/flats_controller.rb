class FlatsController < ApplicationController
  def index
    @flats = Flat.all
  end
  def new
    @flat = Flat.new
  end
  def show
    @flat = Flat.find(params[:id])
  end
  def create
    @flat = Flat.new(flat_params)

    if @flat.save
      redirect_to @flat, notice: "Flat was successfully added."
    else
      render :new, status: :unprocessable_content
    end
  end
  def edit
    @flat = Flat.find(params[:id])
  end

  def update
    @flat = Flat.find(params[:id])
    @flat.update(article_params)
    redirect_to flat_path(@flat)
  end

  def destroy
    @flat = Flat.find(params[:id])
    @flat.destroy
    redirect_to flats_path, status: :see_other
  end

  private

  def flat_params
    params.require(:restaurant).permit(:name, :address, :description, :price_per_night, :number_of_guests, :url_image)
  end
end
