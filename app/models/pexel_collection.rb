class PexelCollection
  include HTTParty

  def self.fetch_images(id) = new(id).fetch_images

  def initialize(id)
    @id = id
  end

  base_uri "https://api.pexels.com/v1/collections"
  headers "Authorization" => Rails.application.credentials.pexels_api_key!

  Response = Data.define(:body, :img_size) do
    def media = body["media"]
    def img_srcs = media.map { it["src"][img_size] }
  end

  def fetch_images
    response = Response.new(
      body: self.class.get("/#{@id}/"),
      img_size: "small"
    )

    response.img_srcs
  end
end
