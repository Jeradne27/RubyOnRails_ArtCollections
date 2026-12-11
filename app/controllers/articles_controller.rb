class ArticlesController < ApplicationController
  before_action :load_choices, only: [:index, :create]

  def index
    @adding = params[:painting] == "new"

    if @adding
      @painting = Painting.new
    else
      @painting = @paintings.find_by(id: params[:painting])
      @painting ||= @paintings.first

      if @painting
        @collections = @painting.collections.includes(:paintings)

        image_path = "/paintings/#{@painting.title.parameterize}.jpg"

        if Rails.root.join("public#{image_path}").file?
          @image_path = image_path
        end
      end
    end
  end

  def create 
    @adding = true
    @painting = Painting.new(painting_params)

    collection = 
      if params[:new_collection_name].present?
        Collection.new(name: params[:new_collection_name].strip)
      else
        Collection.find_by(id: params[:collection_id])
      end

    unless collection
      @painting.errors.add(
        :base, "Choose a collection or enter a new collection name."
      )
      return render :index, status: :unprocessable_entity
    end

    Painting.transaction do
      @painting.save!
      collection.save!

      CollectionMembership.create!(
        painting: @painting,
        collection: collection
      )
    end

    redirect_to root_path(painting: @painting.id), notice: "Painting added."
  
  rescue ActiveRecord::RecordInvalid => error
    unless error.record == @painting
      @painting.errors.add(
        :base, error.record.errors.full_messages.to_sentence
      )
    end

    render :index, status: :unprocessable_entity
  end

  private

  def load_choices
    @paintings = Painting.order(:title)
    @all_collections = Collection.order(:name)
  end

  def painting_params
    params.require(:painting).permit(
      :title,
      :artist,
      :year_created,
      :location_created,
      :medium,
      :last_known_collection
    )
  end
end




# class ArticlesController < ApplicationController
#   def index
#     galleries = {
#       "Oldenzeel Gallery" => OldenzeelGallery.all,
#       "Le Louvre" => LeLouvreGallery.all,
#       "MET" => MetGallery.all
#     }

#     galleries = galleries.transform_values do |records|
#       records.select { |painting| painting.artTitle.present? }
#     end

#     @paintings = galleries.values.flatten
#                       .sort_by(&:artTitle)
#                       .index_by{ |painting| painting_key(painting) }

#     @selected_key = params[:painting].presence
#     @selected_key = @paintings.keys.first unless @paintings.key?(@selected_key)
#     @painting = @paintings[@selected_key]
#     @related_galleries = {}

#     return unless @painting

#     galleries.each do |name, paintings|
#       matching, others = paintings.partition do |painting|
#         painting_key(painting) == @selected_key
#       end

#       @related_galleries[name] = others unless matching.empty?
#     end

#     image_path = "/paintings/#{@painting.artTitle.parameterize}.jpg"
#     @image_path = image_path if Rails.root.join("public#{image_path}").file?
#   end

#   private

#   def painting_key(painting)
#     [painting.artTitle, painting.artist].map { |value| value.to_s.strip.downcase }.to_json
#   end
# end