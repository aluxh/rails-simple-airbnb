class FlatsController < ApplicationController
  before_action :set_flat, only: [:show, :edit, :update, :destroy]

  # Show all flats:
  # GET /flats
  def index
    if params[:query]
      @flats = Flat.where("name LIKE '%#{params[:query]}%'")
      @search_result = "You searched for #{params[:query]}. We found #{@flats.count} flat#{@flats.count > 1 ? "s" : "" } out of our #{Flat.all.count} on our website"
    else
      @flats = Flat.all
    end
  end

  # Create new flats:
  # GET /flats/new
  def new
    @flat = Flat.new
  end

  # POST /flats
  def create
    @flat = Flat.new(flat_params)
    if @flat.save
      redirect_to flat_path(@flat)
    else
      render :new, status: :unprocessable_content
    end
  end

  # Show individual flat
  # GET /flats/:id
  def show
  end

  # Edit individual flat
  # GET /flats/:id/edit
  def edit
  end

  # PATCH /flats
  def update
    @flat.update(flat_params)
    redirect_to flat_path(@flat), status: :see_other
  end

  # DELETE flat
  def destroy
    @flat.destroy
    redirect_to root_path, status: :see_other
  end

  private

  def set_flat
    @flat = Flat.find(params[:id])
  end

  def flat_params
    params.require(:flat).permit(:name, :address, :description, :price_per_night, :number_of_guests, :img_url)
  end
end
