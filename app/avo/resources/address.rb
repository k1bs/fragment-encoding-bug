class Avo::Resources::Address < Avo::BaseResource
  # self.includes = []
  # self.attachments = []
  self.search = {
    query: -> { query.ransack(id_eq: q, line_one_cont: q, line_two_cont: q, city_cont: q, state_cont: q, zip_cont: q, m: "or").result(distinct: false) },
    item: -> do
      {
        title: [record.line_one, record.line_two, record.city, record.state, record.zip].compact.join(", ")
      }
    end
  }

  def fields
    field :id, as: :id
    field :line_one, as: :text
    field :line_two, as: :text
    field :city, as: :text
    field :state, as: :text
    field :zip, as: :text

  end
end
