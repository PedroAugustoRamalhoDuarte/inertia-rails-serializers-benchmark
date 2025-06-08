class ComentsController < ApplicationController
  before_action :set_coment, only: %i[ show edit update destroy ]

  inertia_share flash: -> { flash.to_hash }

  # GET /coments
  def index
    @coments = Coment.all
    render inertia: 'Coment/Index', props: {
      coments: @coments.map do |coment|
        serialize_coment(coment)
      end
    }
  end

  # GET /coments/1
  def show
    render inertia: 'Coment/Show', props: {
      coment: serialize_coment(@coment)
    }
  end

  # GET /coments/new
  def new
    @coment = Coment.new
    render inertia: 'Coment/New', props: {
      coment: serialize_coment(@coment)
    }
  end

  # GET /coments/1/edit
  def edit
    render inertia: 'Coment/Edit', props: {
      coment: serialize_coment(@coment)
    }
  end

  # POST /coments
  def create
    @coment = Coment.new(coment_params)

    if @coment.save
      redirect_to @coment, notice: "Coment was successfully created."
    else
      redirect_to new_coment_url, inertia: { errors: @coment.errors }
    end
  end

  # PATCH/PUT /coments/1
  def update
    if @coment.update(coment_params)
      redirect_to @coment, notice: "Coment was successfully updated."
    else
      redirect_to edit_coment_url(@coment), inertia: { errors: @coment.errors }
    end
  end

  # DELETE /coments/1
  def destroy
    @coment.destroy!
    redirect_to coments_url, notice: "Coment was successfully destroyed."
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_coment
      @coment = Coment.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def coment_params
      params.require(:coment).permit(:name, :body, :post_id)
    end

    def serialize_coment(coment)
      coment.as_json(only: [
        :id, :name, :body, :post_id
      ])
    end
end
