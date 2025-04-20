class PexelCollection
  def self.fetch(...) = new(...).fetch

  def initialize(id)
    @id = id
  end

  KEY = Rails.application.credentials.pexels_api_key!

  def fetch
    Pexels::Client.new(KEY)
      .collections[@id]
      .media
      .map { it.src["medium"] }
  end
end
