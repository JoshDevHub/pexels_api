class StaticPagesController < ApplicationController
  def home
    if params[:collection_id]
      @images = PexelCollection.fetch(params[:collection_id])
    end
  end
end
