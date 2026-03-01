# frozen_string_literal: true

class Api::V1::ImagesController < Api::V1::BaseController
  before_action :set_entity, only: %i[index create destroy]

  def index
    images = @entity ? @entity.images : []
    render json: { data: serialize(images) }
  end

  def create
    authorize! :create, Image
    image = Image.new(image_params)
    image.entity = @entity if @entity
    if image.save
      render json: { data: serialize(image) }, status: :created
    else
      render json: { errors: image.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    authorize! :destroy, Image
    image = @entity ? @entity.images.find(params[:id]) : Image.find(params[:id])
    image.discard
    head :no_content
  end

  private

  def set_entity
    @entity = Event.find(params[:event_id]) if params[:event_id]
  end

  def image_params
    params.require(:image).permit(:image_type, :filename, :path, :disk, :size, :mime_type)
  end
end
